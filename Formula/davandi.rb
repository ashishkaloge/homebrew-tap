class Davandi < Formula
  desc "Local social media scheduler and MCP server for Mac"
  homepage "https://ashishkaloge.github.io/davandi/"
  version "0.10.0"
  license "AGPL-3.0-only"

  on_arm do
    url "https://github.com/ashishkaloge/davandi/releases/download/v#{version}/davandi-#{version}-macos-arm64.tar.gz"
    sha256 "edcdec6100e2efa93e34aee8055a71c9aad3afabc189a1b56c215b48d0d24d68"
  end

  on_intel do
    url "https://github.com/ashishkaloge/davandi/releases/download/v#{version}/davandi-#{version}-macos-x86_64.tar.gz"
    sha256 "d9bbb7fd3859a24353e5db58c47742c09d1fe78b089a0fe52907ea8f5abf4c3f"
  end

  depends_on :macos

  def install
    bin.install "davandi"
    doc.install "NOTICES.txt", "THIRD_PARTY.md"
  end

  test do
    assert_equal "davandi #{version}", shell_output("#{bin}/davandi --version").strip
    assert_path_exists doc/"NOTICES.txt"
  end
end
