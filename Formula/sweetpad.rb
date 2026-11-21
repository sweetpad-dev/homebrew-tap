class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.28"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.28/sweetpad-cli-0.1.28-macos-universal.tar.gz"
  sha256 "0efac7cbf1c2d240249b9ba0219c70db9bbe6c82cc5a38c449be3d4e06c2978a"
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
