class Bragi < Formula
  desc "Local-first editorial CMS and decision ledger for human-agent co-writing"
  homepage "https://github.com/Fiction000/bragi"
  url "https://github.com/Fiction000/bragi/releases/download/v0.2.4/bragi-cms-0.2.4.tgz"
  sha256 "781851f94953453bfa3897b31127c95d5d2ea3ae7c2f0589b6c97e6f6ac00e41"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match "bragi #{version}", shell_output("#{bin}/bragi --version")
    assert_match "bragi doctor", shell_output("#{bin}/bragi --help")
  end
end
