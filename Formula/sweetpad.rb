class Sweetpad < Formula
  desc "Build, run, and explore Xcode projects from the terminal"
  homepage "https://github.com/sweetpad-dev/sweetpad"
  version "0.1.30"
  url "https://github.com/sweetpad-dev/sweetpad/releases/download/cli-v0.1.30/sweetpad-cli-0.1.30-macos-universal.tar.gz"
  sha256 "0ce490d9a2c26f90a31c75e819d72df50094fa29d77fae47ffbef08c6fddc342"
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
