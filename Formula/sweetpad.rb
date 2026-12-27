class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.39"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.39/sweetpad-cli-0.1.39-macos-universal.tar.gz"
  sha256 "a5fa92570bf5122b5b9c05ec72aa2c224cbb1c45973c054d5cc1a10713122f57"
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
