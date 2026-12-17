class ExportReminders < Formula
  desc "Fast macOS CLI to export completed Reminders for a given date to clipboard"
  homepage "https://github.com/shicdev/export-reminders"
  url "https://github.com/shicdev/export-reminders.git", tag: "v0.1.0", using: :git

  depends_on :macos

  def install
    system "swiftc", "-O",
           "-framework", "EventKit",
           "-framework", "AppKit",
           "-Xlinker", "-sectcreate",
           "-Xlinker", "__TEXT",
           "-Xlinker", "__info_plist",
           "-Xlinker", "src/Info.plist",
           "src/main.swift", "-o", "export-reminders"
    system "codesign", "--force", "--sign", "-", "export-reminders"
    bin.install "export-reminders"
  end

  test do
    assert_match "export-reminders", shell_output("#{bin}/export-reminders --help")
  end
end
