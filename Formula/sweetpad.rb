class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.38"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.38/sweetpad-cli-0.1.38-macos-universal.tar.gz"
  sha256 "b4033ad2cafa60ccb5b3ba9696403d6f2d106713ffb57f1678759d54452340e9"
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
