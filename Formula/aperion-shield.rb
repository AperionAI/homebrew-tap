class AperionShield < Formula
  desc "Local MCP guardrail for AI coding agents (Cursor, Claude Code, ...)"
  homepage "https://github.com/AperionAI/shield"
  version "1.27.4"
  license "Elastic-2.0"

  on_macos do
    on_arm do
      url "https://github.com/AperionAI/shield/releases/download/shield-v1.27.4/aperion-shield-shield-v1.27.4-aarch64-apple-darwin.tar.gz"
      sha256 "240c062d0de14bc7ef1b297e54be0f0e0aea1475950542c3960a31d59690405b"
    end
    on_intel do
      url "https://github.com/AperionAI/shield/releases/download/shield-v1.27.4/aperion-shield-shield-v1.27.4-x86_64-apple-darwin.tar.gz"
      sha256 "4b612e83f430a9404e50b392ef9411e57050657fce696c77a37f43c7ba4c62e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AperionAI/shield/releases/download/shield-v1.27.4/aperion-shield-shield-v1.27.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "89d70b0a82b5779a0495d6a9a0d9f4e0eb4833b2896c543b0b394ed1bf0dc2fe"
    end
    on_intel do
      url "https://github.com/AperionAI/shield/releases/download/shield-v1.27.4/aperion-shield-shield-v1.27.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5185386ab6de7fe901672e2ff4183d6e430f87a3133e3cec0e226ede0b378173"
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
