# Written by the release workflow of https://github.com/napwake/napwake
# with its hack/brewformula, for each release: change that, not this.
class KubectlNapwake < Formula
  desc "Find idle Kubernetes workloads, and pause and wake them with Napwake"
  homepage "https://github.com/napwake/napwake"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/napwake/napwake/releases/download/v0.2.1/kubectl-napwake-darwin-arm64.tar.gz"
      sha256 "806ad248312738b4d640b5fe63eea4bc49f935f2b9f58402c3c8ec26c01caef1"
    end
    on_intel do
      url "https://github.com/napwake/napwake/releases/download/v0.2.1/kubectl-napwake-darwin-amd64.tar.gz"
      sha256 "47c9f8f460522577060ef10b3513253e70a4d61302c2d6abda52a9140e8e0766"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/napwake/napwake/releases/download/v0.2.1/kubectl-napwake-linux-arm64.tar.gz"
      sha256 "8fe6794040674b99a0c7a9f45898b62517719333ec635117b10467d0b33b575f"
    end
    on_intel do
      url "https://github.com/napwake/napwake/releases/download/v0.2.1/kubectl-napwake-linux-amd64.tar.gz"
      sha256 "3445f089e4353a7d54a2dec0a1344d8d3b12173bfbe1b76f3c5942bc6799594a"
    end
  end

  def install
    bin.install Dir["kubectl-napwake-*"].first => "kubectl-napwake"
  end

  test do
    assert_match "kubectl-napwake v#{version}", shell_output("#{bin}/kubectl-napwake version")
  end
end
