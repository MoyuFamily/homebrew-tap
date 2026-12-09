class Airelay < Formula
  desc "Personal multi-relay AI API gateway CLI for Claude Code, Codex & Gemini Native"
  homepage "https://github.com/MoyuFamily/ai-relay"
  url "https://registry.npmjs.org/@moyutech/airelay/-/airelay-3.3.2.tgz"
  sha256 "a99a139e85d4beee32b278fa880838462c4ea2a96bfb9adee51b8e2f5bf23e6c"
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
    assert_match "3.3.2", shell_output("#{bin}/airelay --version")
  end
end

