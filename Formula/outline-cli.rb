class OutlineCli < Formula
  desc "Agent-friendly CLI for Outline document CRUD"
  homepage "https://github.com/pirabyte/outline-cli"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.3/outline-darwin-arm64.tar.gz"
      sha256 "8fcd31f5aa2b864993c899e27ff1aa79b8cc6e911aa37e6e7a445dcb2b314f96"
    end
    on_intel do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.3/outline-darwin-x64.tar.gz"
      sha256 "ddf0e60c97da27cfa3666a633d9ad25e5500e98bdc31f79a0fc6d4bba09518cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.3/outline-linux-arm64.tar.gz"
      sha256 "267634e72fa28dc949ffec06a3346a741fa4b026daecd1d4cc01abc0497bd8d1"
    end
    on_intel do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.3/outline-linux-x64.tar.gz"
      sha256 "e20f7ff3c9f254301a3e0d4e0f2dfdbec3d3546b65310e2707be8d6762d49858"
    end
  end

  def install
    bin.install "outline"
  end

  test do
    output = shell_output("#{bin}/outline --help", 2)
    assert_match "Outline CLI", output
  end
end
