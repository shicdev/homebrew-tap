class ExportReminders < Formula
  desc "Fast macOS CLI to export completed Reminders for a given date to clipboard"
  homepage "https://github.com/shicdev/export-reminders"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/shicdev/export-reminders/releases/download/v0.1.0/export-reminders-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "99f707c2616ce5c6bf27b4b716c924e242367f9331185db21b0b063357a8c59b"
    end
  end

  def install
    bin.install "export-reminders"
  end

  test do
    assert_match "export-reminders", shell_output("#{bin}/export-reminders --help")
  end
end
