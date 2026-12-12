# typed: strict
# frozen_string_literal: true

# This file is rendered by hwaro's release pipeline (.github/workflows/publish-homebrew.yml).
# DO NOT EDIT by hand.
class Hwaro < Formula
  desc "Lightweight and fast static site generator (SSG) written in Crystal"
  homepage "https://github.com/hahwul/hwaro"
  version "1.2.1"
  license "MIT"

  on_macos do
    # macOS release archives are self-contained: scripts/package-macos.sh bundles
    # every Homebrew-linked dylib (OpenSSL and its deps) next to the binary and
    # rewrites load paths to @executable_path/lib, so no brew dependency is needed.
    on_arm do
      url "https://github.com/hahwul/hwaro/releases/download/v1.2.1/hwaro-v1.2.1-osx-arm64.tar.gz"
      sha256 "48fb46afdbbdbae302af20f3da7d53da58f3a8de1da605b6911ce95b9613ead2"
    end
    on_intel do
      url "https://github.com/hahwul/hwaro/releases/download/v1.2.1/hwaro-v1.2.1-osx-x86_64.tar.gz"
      sha256 "7ccc865647e3f88e57d8972e7c8a5de86f593865115dd937bed56ad98bd013a7"
    end
  end

  on_linux do
    # Linux release binaries are statically linked (musl), so they are self-contained.
    on_arm do
      url "https://github.com/hahwul/hwaro/releases/download/v1.2.1/hwaro-v1.2.1-linux-arm64"
      sha256 "be0fcc1c8ff696ea2264f0e68ad6af2c4baa7721376149315736e4fb6e2eef8f"
    end
    on_intel do
      url "https://github.com/hahwul/hwaro/releases/download/v1.2.1/hwaro-v1.2.1-linux-x86_64"
      sha256 "2b8300df91bbf0ab3329690d071f22791b4c32cf5bb83da915c92013a8d419ae"
    end
  end

  def install
    if OS.mac?
      # The macOS tarball extracts to `hwaro` + `lib/*.dylib`. Keep them together
      # in libexec (the binary resolves dylibs via @executable_path/lib) and expose
      # the CLI through a symlink; execve canonicalizes the symlink so
      # @executable_path still points at libexec.
      libexec.install "hwaro", "lib"
      bin.install_symlink libexec/"hwaro"
    else
      bin.install Dir["hwaro-v#{version}-linux-*"].first => "hwaro"
    end
  end

  test do
    system "#{bin}/hwaro", "version"
  end
end
