# Made by the release workflow of moxyd, changes here are overwritten.
class Moxyd < Formula
  desc "Media proxy in front of S3 or a folder"
  homepage "https://github.com/tehnarenok/moxyd"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.1/moxyd-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "d4ef0b4a9ba03c389050346cbe89127ea5fad9fb4786a28284755a24592268f3"
    end
    on_intel do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.1/moxyd-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "7d2d2f3dfae8dc25e13c600afc5d1e003535640f8de5247562e3d90e58f3149a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.1/moxyd-0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb37ea0998b94df26490cdf58b5e22c685857ecc63684c32f265fe4460590307"
    end
    on_intel do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.1/moxyd-0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ca1fe3ecf51b65a2762ded4be3899e9576d4993351b7ad5b4f7999c507848e3"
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
