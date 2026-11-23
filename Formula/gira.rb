class Gira < Formula
  desc "Jira-style ticket workflow for GitHub issues and pull requests"
  homepage "https://github.com/StatPan/gira"
  version "4.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/StatPan/gira/releases/download/v4.0.0/gira_v4.0.0_darwin_arm64.tar.gz"
      sha256 "580e30f9234ecb08212e49e8dbc07d59eb8e96695c994ce8e1d6548cd7cb031b"
    else
      url "https://github.com/StatPan/gira/releases/download/v4.0.0/gira_v4.0.0_darwin_amd64.tar.gz"
      sha256 "6f01743a55f0a40109f7c3f9e5bd1d68e91b72210f5829a3aa14c2899abca0ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/StatPan/gira/releases/download/v4.0.0/gira_v4.0.0_linux_arm64.tar.gz"
      sha256 "976b692f0c176d11b2050e2ac458d06e19aaa99c433346bd3a8ce50ea27acc7c"
    else
      url "https://github.com/StatPan/gira/releases/download/v4.0.0/gira_v4.0.0_linux_amd64.tar.gz"
      sha256 "5ffa9b85e55e8aada63c1701c3afbc0e8140a1cb81a098c7611cf6ae22719889"
    end
  end

  def install
    bin.install Dir["gira_*/gira"].first => "gira"
  end

  test do
    assert_match "v4.0.0", shell_output("#{bin}/gira version")
  end
end
