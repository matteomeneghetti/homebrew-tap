class Windlock < Formula
  desc "Reproducible Zephyr RTOS builds from one lockfile"
  homepage "https://github.com/matteomeneghetti/windlock"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/matteomeneghetti/windlock/releases/download/v0.1.0/windlock-v0.1.0-darwin-arm64.tar.gz"
      sha256 "cc01019a0ead0fb564c83b42f44698adc915a473937a01a0d2ad1e5cb280c7a5"
    else
      url "https://github.com/matteomeneghetti/windlock/releases/download/v0.1.0/windlock-v0.1.0-darwin-amd64.tar.gz"
      sha256 "458160b2a4c115ff76740e8d1830808ba5dade7960670f1dc03cef456e9d38e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/matteomeneghetti/windlock/releases/download/v0.1.0/windlock-v0.1.0-linux-arm64.tar.gz"
      sha256 "3683caa4a189fdda7a16b435fd735b833c9ae27829f5d167cf7bbf4d280bf8fd"
    else
      url "https://github.com/matteomeneghetti/windlock/releases/download/v0.1.0/windlock-v0.1.0-linux-amd64.tar.gz"
      sha256 "de5d9d1fc7e292f0535d59c667f85fe072725ff44390dd1135480acbf543ce7f"
    end
  end

  def install
    bin.install "windlock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/windlock --version")
  end
end
