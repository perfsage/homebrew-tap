class Signalpilot < Formula
  desc "Kubernetes root cause analysis for any time window, joined to your load test"
  homepage "https://perfsage.com/signalpilot/"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/perfsage/signalpilot/releases/download/v1.1.0/signalpilot_darwin_arm64.tar.gz"
      sha256 "862fd2833700359e2e6a031a7c90bb354dfb10aaf2c3baf5a77598621b8db4ea"
    end
    on_intel do
      url "https://github.com/perfsage/signalpilot/releases/download/v1.1.0/signalpilot_darwin_amd64.tar.gz"
      sha256 "747291d962e5570f269386a60c09a191df64553219cd55877c8803dadd9f8c3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/perfsage/signalpilot/releases/download/v1.1.0/signalpilot_linux_arm64.tar.gz"
      sha256 "68a165b0f24b3f308c7f2cc17fa11d982a097709b1c411ed84d78171f1fe77f0"
    end
    on_intel do
      url "https://github.com/perfsage/signalpilot/releases/download/v1.1.0/signalpilot_linux_amd64.tar.gz"
      sha256 "255f3e9d60e849e4221c1426376b548dce1cc0bb0455a129a8639ea7a6cef057"
    end
  end

  def install
    bin.install "signalpilot"
    bin.install_symlink "signalpilot" => "kubectl-signalpilot"
  end

  test do
    assert_match "Kubernetes", shell_output("#{bin}/signalpilot --help")
  end
end
