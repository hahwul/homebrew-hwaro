# typed: strict
# frozen_string_literal: true

# This file is rendered by hwaro's release pipeline (.github/workflows/publish-homebrew.yml).
# DO NOT EDIT by hand.
class Hwaro < Formula
  desc "Lightweight and fast static site generator (SSG) written in Crystal"
  homepage "https://github.com/hahwul/hwaro"
  version "1.1.0"
  license "MIT"

  on_macos do
    # macOS release archives are self-contained: scripts/package-macos.sh bundles
    # every Homebrew-linked dylib (OpenSSL and its deps) next to the binary and
    # rewrites load paths to @executable_path/lib, so no brew dependency is needed.
    on_arm do
      url "https://github.com/hahwul/hwaro/releases/download/v1.1.0/hwaro-v1.1.0-osx-arm64.tar.gz"
      sha256 "c56a037b3de5b5aace9593716de0ba216fbb4d44f2a454a6bc2a0950804a9713"
    end
    on_intel do
      url "https://github.com/hahwul/hwaro/releases/download/v1.1.0/hwaro-v1.1.0-osx-x86_64.tar.gz"
      sha256 "05b17914d6766e51613b2207a11e9661ccf708277d0e507c62f77e50f700b89f"
    end
  end

  on_linux do
    # Linux release binaries are statically linked (musl), so they are self-contained.
    on_arm do
      url "https://github.com/hahwul/hwaro/releases/download/v1.1.0/hwaro-v1.1.0-linux-arm64"
      sha256 "8b0fde66b594d359522bfd804a98c3c9873100ab8d7fcd77283a25dd45c98c3e"
    end
    on_intel do
      url "https://github.com/hahwul/hwaro/releases/download/v1.1.0/hwaro-v1.1.0-linux-x86_64"
      sha256 "4a593356a8e39059a0d7231fe5acb20a52ce906629fb3f5b9a729f387921d4db"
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
