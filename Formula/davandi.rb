class Davandi < Formula
  desc "Local social media scheduler and MCP server for Mac"
  homepage "https://ashishkaloge.github.io/davandi/"
  version "0.9.0"
  license "AGPL-3.0-only"

  on_arm do
    url "https://github.com/ashishkaloge/davandi/releases/download/v#{version}/davandi-#{version}-macos-arm64.tar.gz"
    sha256 "4f242497c9575e140d9f538e25f586482098e6a3ecbbec2de76eedb19fdfba51"
  end

  on_intel do
    url "https://github.com/ashishkaloge/davandi/releases/download/v#{version}/davandi-#{version}-macos-x86_64.tar.gz"
    sha256 "726f8f5d73964380b20de4eaaf81155def6837a650cb7bd7b88d71c02ac19e77"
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
