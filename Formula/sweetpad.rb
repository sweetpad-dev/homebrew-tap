class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.34"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.34/sweetpad-cli-0.1.34-macos-universal.tar.gz"
  sha256 "f3b1d7760f46c37b2980c03882442e7ddcca42564aa635fb079999de331011d8"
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
