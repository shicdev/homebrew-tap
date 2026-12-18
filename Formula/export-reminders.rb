class ExportReminders < Formula
  desc "Fast macOS CLI to export completed Reminders for a given date to stdout"
  homepage "https://github.com/shicdev/export-reminders"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/shicdev/export-reminders/releases/download/v0.2.0/export-reminders-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "904b59ee614f5c5aeea5376444c7bf042e15136bdc132a16e6d5d74df3479f0f"
    end
  end

  def install
    bin.install "export-reminders"
  end

  test do
    assert_match "export-reminders", shell_output("#{bin}/export-reminders --help")
  end
end
