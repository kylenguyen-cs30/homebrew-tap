class Repotrim < Formula
  desc "Trim repository context for LLMs and AI coding harnesses"
  homepage "https://github.com/kylenguyen-cs30/repotrim"
  url "https://github.com/kylenguyen-cs30/repotrim/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "25b95206b1593cfc120fbe5750a6f668ea7817fd0f084ffed4863f3fb6633c5f"
  license "MIT"
  head "https://github.com/kylenguyen-cs30/repotrim.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repotrim --version")
  end
end
