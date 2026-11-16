class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.26"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.26/sweetpad-cli-0.1.26-macos-universal.tar.gz"
  sha256 "9361b209aa9f11ea9e2c87a7afe841511fec2643950d4ad20e7a7f785c78b855"
  license "MIT"

  depends_on :macos

  def install
    bin.install "sweetpad"
    # The name editors start the debug adapter by when they can't pass it
    # arguments ('sweetpad dap init --editor zed').
    bin.install_symlink "sweetpad" => "sweetpad-dap"
  end

  test do
    assert_match "sweetpad #{version}", shell_output("#{bin}/sweetpad --version")
  end
end
