class OutlineCli < Formula
  desc "Agent-friendly CLI for Outline document CRUD"
  homepage "https://github.com/pirabyte/outline-cli"
  version "0.1.5"

  on_macos do
    on_arm do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.5/outline-darwin-arm64.tar.gz"
      sha256 "9ea338002ce1481c43e3d00b234ad278a96f3f29990efc891e9c1d43f22fc196"
    end
    on_intel do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.5/outline-darwin-x64.tar.gz"
      sha256 "fda47ec5e7542e063c64c74ce380e032b2ee210961459799ddc4bd7893297d36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.5/outline-linux-arm64.tar.gz"
      sha256 "db7fe064dd459b9a81efcbc12c6bb172b4861e39f08e02ba8e4e369f01e9f876"
    end
    on_intel do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.5/outline-linux-x64.tar.gz"
      sha256 "98a551707080d0c56bc7ce9343d589f90402e3a488c25af74c9b96ddb6dd5f8f"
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
