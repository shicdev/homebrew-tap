class Skillctl < Formula
  desc "State-machine-driven Agent Skills symlink manager"
  homepage "https://github.com/shicdev/skillctl"
  url "https://github.com/shicdev/skillctl.git", tag: "v0.1.0", using: :git
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "skillctl", shell_output("#{bin}/skillctl --help")
  end
end
