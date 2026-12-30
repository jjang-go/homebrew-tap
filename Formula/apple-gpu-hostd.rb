class AppleGpuHostd < Formula
  desc "macOS Metal GPU host daemon for Kubernetes DRA without an extra VM"
  homepage "https://github.com/jjang-go/apple-gpu-k8s-driver"
  url "https://github.com/jjang-go/apple-gpu-k8s-driver/releases/download/v0.1.0/apple-gpu-hostd_0.1.0_darwin_arm64.tar.gz"
  sha256 "e89b6355187516ecda225c7e995fa5bfdb9adc54da965c38a47e817d53546933"
  license "Apache-2.0"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "apple-gpu-hostd"
  end

  def caveats
    <<~EOS
      To install the LaunchAgent and deploy the Kubernetes DRA driver in one command:
        apple-gpu-hostd setup --dry-run
        apple-gpu-hostd setup
    EOS
  end

  test do
    assert_match "com.apple-gpu-k8s-driver.hostd", shell_output("#{bin}/apple-gpu-hostd install --dry-run")
  end
end
