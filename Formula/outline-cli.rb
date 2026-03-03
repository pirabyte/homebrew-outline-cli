class OutlineCli < Formula
  desc "Agent-friendly CLI for Outline document CRUD"
  homepage "https://github.com/pirabyte/outline-cli"
  version "0.1.4"

  on_macos do
    on_arm do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.4/outline-darwin-arm64.tar.gz"
      sha256 "d40799730083611eedd59f7a0eaac65cc0e329e0c52d1049f854106fd6db1f72"
    end
    on_intel do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.4/outline-darwin-x64.tar.gz"
      sha256 "498349f54647342716478b242dedf5b36b0ff9b3008c150f27a6b12e0f189d98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.4/outline-linux-arm64.tar.gz"
      sha256 "cdbfd413df7842969b0ae3aa0b2e3d7b1c738e8eb10398cfdd19f18242017220"
    end
    on_intel do
      url "https://github.com/pirabyte/outline-cli/releases/download/v0.1.4/outline-linux-x64.tar.gz"
      sha256 "75311cf6510047f28912f04fbf2330485beebf4290691881f632c921c078cda2"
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
