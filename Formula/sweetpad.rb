class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.23"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.23/sweetpad-cli-0.1.23-macos-universal.tar.gz"
  sha256 "f3d7fe6d93f0b3fc1ce4ea1cc5e0ad881757630f6fcb7deb8b3210438e44daf2"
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
