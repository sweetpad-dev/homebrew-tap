class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.27"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.27/sweetpad-cli-0.1.27-macos-universal.tar.gz"
  sha256 "8f1a54aede6657503ceacbb67b5c48ee9b0f1124917792e1a7d3715e8140ad75"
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
