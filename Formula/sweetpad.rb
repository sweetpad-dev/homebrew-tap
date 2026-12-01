class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.33"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.33/sweetpad-cli-0.1.33-macos-universal.tar.gz"
  sha256 "bf3fd0890ba33c4d24daebfb6c5febebb3f9b16f357c7bbc5890c5e692757cc2"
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
