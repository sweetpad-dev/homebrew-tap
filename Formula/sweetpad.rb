class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.25"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.25/sweetpad-cli-0.1.25-macos-universal.tar.gz"
  sha256 "a98abe43198167fb156d1340cfee57ede183878bdc46c389fdb936a318314a34"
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
