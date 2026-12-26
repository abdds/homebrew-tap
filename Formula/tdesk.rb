class Tdesk < Formula
  desc "Manage tickets, AI coding agents and code reviews from the terminal"
  homepage "https://github.com/abdds/homebrew-tap"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.1.1/tdesk_darwin_arm64.tar.gz"
      sha256 "d5c27e3cd13b121546ea0248ea2aabfdb69edfe22e64951db383002e35b2726b"
    end
    on_intel do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.1.1/tdesk_darwin_amd64.tar.gz"
      sha256 "4b2dceafd9145eb8ee441f7fbb753fd6df48e957ba83d0f8b62d54f2c386bffa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.1.1/tdesk_linux_arm64.tar.gz"
      sha256 "74eaf9b01faa6f167a655258543e1df740940a8975849bf6055edf7a54f40a44"
    end
    on_intel do
      url "https://github.com/abdds/homebrew-tap/releases/download/v0.1.1/tdesk_linux_amd64.tar.gz"
      sha256 "204b112090cd4f199fa7eee3936d0eefbbde77c3e176d7c54b62230799e13472"
    end
  end

  def install
    bin.install "tdesk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tdesk --version")
  end
end
