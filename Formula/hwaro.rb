# typed: strict
# frozen_string_literal: true

# This file is rendered by hwaro's release pipeline (.github/workflows/publish-homebrew.yml).
# DO NOT EDIT by hand.
class Hwaro < Formula
  desc "Lightweight and fast static site generator (SSG) written in Crystal"
  homepage "https://github.com/hahwul/hwaro"
  version "1.2.0"
  license "MIT"

  on_macos do
    # macOS release archives are self-contained: scripts/package-macos.sh bundles
    # every Homebrew-linked dylib (OpenSSL and its deps) next to the binary and
    # rewrites load paths to @executable_path/lib, so no brew dependency is needed.
    on_arm do
      url "https://github.com/hahwul/hwaro/releases/download/v1.2.0/hwaro-v1.2.0-osx-arm64.tar.gz"
      sha256 "f919b1b311873e3096684e3806d8390576f39da461fd3dde030769ddbdc4990a"
    end
    on_intel do
      url "https://github.com/hahwul/hwaro/releases/download/v1.2.0/hwaro-v1.2.0-osx-x86_64.tar.gz"
      sha256 "80e773ff8b1c5f0eeb34e3fa4cc7821d9ea21d83293b53ca97c1e950afde2bfc"
    end
  end

  on_linux do
    # Linux release binaries are statically linked (musl), so they are self-contained.
    on_arm do
      url "https://github.com/hahwul/hwaro/releases/download/v1.2.0/hwaro-v1.2.0-linux-arm64"
      sha256 "dd33a4bfb0bf43676c0781082d3a152b53a307c179e6c49c4dd8166b40092f5e"
    end
    on_intel do
      url "https://github.com/hahwul/hwaro/releases/download/v1.2.0/hwaro-v1.2.0-linux-x86_64"
      sha256 "23315b64b45d9ce9aa48e469f15c6e2efc9e30d438cdcc0cfdd7382878273fec"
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
