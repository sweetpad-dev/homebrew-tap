class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.24"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.24/sweetpad-cli-0.1.24-macos-universal.tar.gz"
  sha256 "30699db1f88df197d2ad501772187f5f8545d6409184b8bd9ce2ee260206488c"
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
