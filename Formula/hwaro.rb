# typed: strict
# frozen_string_literal: true

# This file is rendered by hwaro's release pipeline (.github/workflows/publish-homebrew.yml).
# DO NOT EDIT by hand.
class Hwaro < Formula
  desc "Lightweight and fast static site generator (SSG) written in Crystal"
  homepage "https://github.com/hahwul/hwaro"
  version "1.0.0"
  license "MIT"

  on_macos do
    # macOS release archives are self-contained: scripts/package-macos.sh bundles
    # every Homebrew-linked dylib (OpenSSL and its deps) next to the binary and
    # rewrites load paths to @executable_path/lib, so no brew dependency is needed.
    on_arm do
      url "https://github.com/hahwul/hwaro/releases/download/v1.0.0/hwaro-v1.0.0-osx-arm64.tar.gz"
      sha256 "0dccb1a42500635a99f92bd3dc194a3a5bcdbf267986f6cb295f32997a3c219d"
    end
    on_intel do
      url "https://github.com/hahwul/hwaro/releases/download/v1.0.0/hwaro-v1.0.0-osx-x86_64.tar.gz"
      sha256 "44c2884c9db81241503de56916de88ca0ffe491eed6994005dfedc46d05afee7"
    end
  end

  on_linux do
    # Linux release binaries are statically linked (musl), so they are self-contained.
    on_arm do
      url "https://github.com/hahwul/hwaro/releases/download/v1.0.0/hwaro-v1.0.0-linux-arm64"
      sha256 "62fd8d8e0a85979bae6386f9aeb72c0ea404e2f24eb6e450fe579c38fffed0e1"
    end
    on_intel do
      url "https://github.com/hahwul/hwaro/releases/download/v1.0.0/hwaro-v1.0.0-linux-x86_64"
      sha256 "899b399f76268d1a942e40e18f64b6a74da482c77e7010bd293d9dd15d78abf6"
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
