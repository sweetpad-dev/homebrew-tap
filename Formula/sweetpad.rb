class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.36"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.36/sweetpad-cli-0.1.36-macos-universal.tar.gz"
  sha256 "9b07a06a13639ec1367d7f58c2ad1a5abfd04d0630bf673dc2d13535a58ba5c8"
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
