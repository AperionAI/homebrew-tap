class AperionShield < Formula
  desc "Local MCP guardrail for AI coding agents (Cursor, Claude Code, ...)"
  homepage "https://github.com/AperionAI/shield"
  version "1.27.5"
  license "Elastic-2.0"

  on_macos do
    on_arm do
      url "https://github.com/AperionAI/shield/releases/download/shield-v1.27.5/aperion-shield-shield-v1.27.5-aarch64-apple-darwin.tar.gz"
      sha256 "8b6b33282a99988a343a81c9463a930cc1ab8d2b9875a782134f48733b4ad75c"
    end
    on_intel do
      url "https://github.com/AperionAI/shield/releases/download/shield-v1.27.5/aperion-shield-shield-v1.27.5-x86_64-apple-darwin.tar.gz"
      sha256 "c562a8c653b1cdb5a208169b7fa64553076ea9547131e2b3a32f20cb815604a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AperionAI/shield/releases/download/shield-v1.27.5/aperion-shield-shield-v1.27.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1cc039556a1b17979c9a88040c20d1bf5ba8b1d4a840a2609473dc3efd44e494"
    end
    on_intel do
      url "https://github.com/AperionAI/shield/releases/download/shield-v1.27.5/aperion-shield-shield-v1.27.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c27ffe15ad22bb1f90619bf8e550aaa5e444c04b0932ef437cdc8696b00a3783"
    end
  end

  def install
    bin.install "aperion-shield"
    (etc/"aperion-shield").install "shield.example.yaml" if File.exist?("shield.example.yaml")
    doc.install "README.md" if File.exist?("README.md")
    doc.install "LICENSE" if File.exist?("LICENSE")
  end

  test do
    assert_match "Aperion Shield", shell_output("#{bin}/aperion-shield --help 2>&1")
    assert_match version.to_s, shell_output("#{bin}/aperion-shield --version 2>&1")
    pipe_output("#{bin}/aperion-shield --check", "", 0)
  end
end
