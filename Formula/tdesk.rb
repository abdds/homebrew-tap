class Tdesk < Formula
  desc "Manage tickets, AI coding agents and code reviews from the terminal"
  homepage "https://github.com/abdds/homebrew-tap"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.1.0/tdesk_darwin_arm64.tar.gz"
      sha256 "70bdb314fd553bc3bd2226ff534ddfd1475b8cc97ba091a78896616a0f084aad"
    end
    on_intel do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.1.0/tdesk_darwin_amd64.tar.gz"
      sha256 "d170e2f87d91a603701c420b182f5642ce05bafe1f391c89588660c47921cf42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.1.0/tdesk_linux_arm64.tar.gz"
      sha256 "07d844b7eab0eebb393f24d55288d390f06a7c2d9c5df1a6c94b50a9ae97c91f"
    end
    on_intel do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.1.0/tdesk_linux_amd64.tar.gz"
      sha256 "1037f3a8b2f89c87d825f52857752a9eeacc113cd7abc36cc3bcdaabebcf656d"
    end
  end

  def install
    bin.install "tdesk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tdesk --version")
  end
end
