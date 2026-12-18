class Airelay < Formula
  desc "Personal multi-relay AI API gateway CLI for Claude Code, Codex & Gemini Native"
  homepage "https://github.com/MoyuFamily/ai-relay"
  url "https://registry.npmjs.org/@moyutech/airelay/-/airelay-3.5.0.tgz"
  sha256 "7ebec4aaa9d3c3e950a432652d11bb5a6e2d8007bab6eb803b4c22e8e83c2957"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"airelay").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/airelay.mjs" "$@"
    EOS
    chmod 0755, bin/"airelay"
  end

  test do
    assert_match "3.5.0", shell_output("#{bin}/airelay --version")
  end
end
