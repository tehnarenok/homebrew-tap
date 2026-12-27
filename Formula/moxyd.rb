# Made by the release workflow of moxyd, changes here are overwritten.
class Moxyd < Formula
  desc "Media proxy in front of S3 or a folder"
  homepage "https://github.com/tehnarenok/moxyd"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.0/moxyd-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "69623d26011794f64d530bd968f1e5105c3c9a36bd9c054f9530ae2ad9583395"
    end
    on_intel do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.0/moxyd-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "239507fd1ca4da07eb9fe2392aed5ddf44bc80abba2af4705eca874924521f67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.0/moxyd-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e066300dcc6b4a69380db87ce5c3e7e1eb2a3fe5153312a246ecf85a63ae8ecd"
    end
    on_intel do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.0/moxyd-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f91cedd731cead30a1afa2c56d6d871cd20f56b99559f1e07c16487a5af14499"
    end
  end

  def install
    bin.install "moxyd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moxyd --version")
    refute_empty shell_output("#{bin}/moxyd key generate").strip
  end
end
