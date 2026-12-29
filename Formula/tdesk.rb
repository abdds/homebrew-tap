class Tdesk < Formula
  desc "Manage tickets, AI coding agents and code reviews from the terminal"
  homepage "https://github.com/abdds/homebrew-tap"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.2.0/tdesk_darwin_arm64.tar.gz"
      sha256 "5dca8d61c015842ceecde52c3263e03fdf136a26eb428e0e6a5f09b2f1c00b74"
    end
    on_intel do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.2.0/tdesk_darwin_amd64.tar.gz"
      sha256 "fc5e85ba5343cbfcf2a9aa5bcc7bd67950d9f9ae2cf4484ba658d397aca9ce98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.2.0/tdesk_linux_arm64.tar.gz"
      sha256 "ae569be3c93824cc7d49095f3df20a5db1f1be9f95abfc7198c6da2babc9c1a9"
    end
    on_intel do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.2.0/tdesk_linux_amd64.tar.gz"
      sha256 "f659765561b3929ebc04b90fdd0521e178240bfcb758e61c6a2d3b98d8820ba9"
    end
  end

  def install
    bin.install "tdesk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tdesk --version")
  end
end
