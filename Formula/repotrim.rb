class Repotrim < Formula
  desc "Trim repository context for LLMs and AI coding harnesses"
  homepage "https://github.com/kylenguyen-cs30/repotrim"
  url "https://github.com/kylenguyen-cs30/repotrim/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "9de1e209f206733828518067e13f54b748fab15779964347f230b75ac532b69b"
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
