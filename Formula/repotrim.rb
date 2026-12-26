class Repotrim < Formula
  desc "Trim repository context for LLMs and AI coding harnesses"
  homepage "https://github.com/kylenguyen-cs30/repotrim"
  url "https://github.com/kylenguyen-cs30/repotrim/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3cbd20ff414ffd4a6fb20860db285e6351adf13dcbcda96c0ddb02e6a5eff934"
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
