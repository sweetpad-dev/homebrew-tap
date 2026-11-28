class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.31"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.31/sweetpad-cli-0.1.31-macos-universal.tar.gz"
  sha256 "18bcda66e6c7a960528e64a1fb6b0b305fdb1197028b66bcfc67ae3d1af68127"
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
