class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.35"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.35/sweetpad-cli-0.1.35-macos-universal.tar.gz"
  sha256 "2953a5440e9ef5689480783ed89954b491de9504e2d340297289b8429ce47b79"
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
