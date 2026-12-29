# Made by the release workflow of moxyd, changes here are overwritten.
class Moxyd < Formula
  desc "Media proxy in front of S3 or a folder"
  homepage "https://github.com/tehnarenok/moxyd"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.2/moxyd-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "b7783a4919693af0cee99c1dde977d55f2c83bd261fa70e4481dfdcd9e5ee3f0"
    end
    on_intel do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.2/moxyd-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "b50f61399c3652858433b64fd33c228b5d2c3cbebfed850c725791d51fb8cf5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.2/moxyd-0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1b57384b65b50dbf682f82f096a8215af44c2db539a7cae07146508420a4258"
    end
    on_intel do
      url "https://github.com/tehnarenok/moxyd/releases/download/v0.1.2/moxyd-0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c675583f774d7c00f35ee87a0af8887909987b32a2b67722ec31f16799298824"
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
