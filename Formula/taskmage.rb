class Taskmage < Formula
  desc "Moderne TUI-Aufgabenverwaltung mit nativer Markdown-Persistenz"
  homepage "https://github.com/thaberkern/TaskMage"
  version "0.5.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/thaberkern/TaskMage/releases/download/v0.5.0/taskmage-aarch64-apple-darwin.tar.gz"
    sha256 "<SHA256_VON_AARCH64_AUS_RELEASE>"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/thaberkern/TaskMage/releases/download/v0.5.0/taskmage-x86_64-apple-darwin.tar.gz"
    sha256 "<SHA256_VON_X86_64_AUS_RELEASE>"
  end

  def install
    bin.install "taskmage"
  end

  test do
    assert_match "taskmage 0.5.0", shell_output("#{bin}/taskmage --version")
  end
end
