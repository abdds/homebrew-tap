class Tdesk < Formula
  desc "Manage tickets, AI coding agents and code reviews from the terminal"
  homepage "https://github.com/abdds/homebrew-tap"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.3.0/tdesk_darwin_arm64.tar.gz"
      sha256 "91b877d259065509a7ec0341f88813865b6a461d078b5a9e67faa3753c8f3fae"
    end
    on_intel do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.3.0/tdesk_darwin_amd64.tar.gz"
      sha256 "d4bfe49bd935864a80e7ba7cd0f3dbe296e7259c2087f1abb4ed28a5acddfe6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.3.0/tdesk_linux_arm64.tar.gz"
      sha256 "c3eb01512fba80028a6f8a895fa4425fc5aef3bd507611ae29918a6012418107"
    end
    on_intel do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.3.0/tdesk_linux_amd64.tar.gz"
      sha256 "5badc13f9c9e5ab3d2397a7f950c3e97bcf66415e78557b948aa947cde8dc5c7"
    end
  end

  def install
    bin.install "tdesk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tdesk --version")
  end
end
