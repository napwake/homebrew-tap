# Written by the release workflow of https://github.com/napwake/napwake
# with its hack/brewformula, for each release: change that, not this.
class KubectlNapwake < Formula
  desc "Find idle Kubernetes workloads, and pause and wake them with Napwake"
  homepage "https://github.com/napwake/napwake"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/napwake/napwake/releases/download/v0.2.2/kubectl-napwake-darwin-arm64.tar.gz"
      sha256 "d8a8e93d11052fd70308f45bb96d5bb1dd275e9fef49e165c13f051105ca2036"
    end
    on_intel do
      url "https://github.com/napwake/napwake/releases/download/v0.2.2/kubectl-napwake-darwin-amd64.tar.gz"
      sha256 "856e49e3769a5d307029cd40fe90663c6b8242b13df8884fcc43839d165edfc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/napwake/napwake/releases/download/v0.2.2/kubectl-napwake-linux-arm64.tar.gz"
      sha256 "f8dedd81c9ce3d10b543410c441fc0b9c134440f479417d13b73c78c87a2961f"
    end
    on_intel do
      url "https://github.com/napwake/napwake/releases/download/v0.2.2/kubectl-napwake-linux-amd64.tar.gz"
      sha256 "14a63f5e6ae5aa86c99e9736ec99b7e00bfa2e087966890baa4d40ad0903d1f4"
    end
  end

  def install
    bin.install Dir["kubectl-napwake-*"].first => "kubectl-napwake"
  end

  test do
    assert_match "kubectl-napwake v#{version}", shell_output("#{bin}/kubectl-napwake version")
  end
end
