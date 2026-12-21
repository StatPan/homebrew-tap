class Gira < Formula
  desc "Jira-style ticket workflow for GitHub issues and pull requests"
  homepage "https://github.com/StatPan/gira"
  version "4.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/StatPan/gira/releases/download/v4.1.0/gira_v4.1.0_darwin_arm64.tar.gz"
      sha256 "3037a79477bbbba8150b2f2f93a4fefa411fd04232e31011981be348fbdc101f"
    else
      url "https://github.com/StatPan/gira/releases/download/v4.1.0/gira_v4.1.0_darwin_amd64.tar.gz"
      sha256 "d7de9d8e30f5ee8f074ef31322b874d828f7d84d7e935332ea73531ba8ea1b2d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/StatPan/gira/releases/download/v4.1.0/gira_v4.1.0_linux_arm64.tar.gz"
      sha256 "7c49d2ab44ac84053d02022d50f608929104d37f57b5d0b4b2894e581d64eb42"
    else
      url "https://github.com/StatPan/gira/releases/download/v4.1.0/gira_v4.1.0_linux_amd64.tar.gz"
      sha256 "64721bacc1049ce9684e5d39167ff62719c93d8e8fba4c040f9c4508e350c204"
    end
  end

  def install
    bin.install Dir["gira_*/gira"].first => "gira"
  end

  test do
    assert_match "v4.1.0", shell_output("#{bin}/gira version")
  end
end
