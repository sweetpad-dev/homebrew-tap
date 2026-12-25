class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.37"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.37/sweetpad-cli-0.1.37-macos-universal.tar.gz"
  sha256 "31ee044f2002bebd08d848e7438b3286cad90e43854530e6db68d1aa2bc69d1d"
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
