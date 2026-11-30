class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.32"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.32/sweetpad-cli-0.1.32-macos-universal.tar.gz"
  sha256 "7e14d77ea2e06ba578b5ad34119c3f0ad05c8e7b0ac672fdadecd236634303f9"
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
