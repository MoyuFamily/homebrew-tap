class Airelay < Formula
  desc "Personal multi-relay AI API gateway CLI for Claude Code, Codex & Gemini Native"
  homepage "https://github.com/MoyuFamily/ai-relay"
  url "https://registry.npmjs.org/@moyutech/airelay/-/airelay-3.5.1.tgz"
  sha256 "dc6027811ac5e42b92f2a911500357b10465f44a3ed96e6e8e933c07a9552873"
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
    assert_match "3.5.1", shell_output("#{bin}/airelay --version")
  end
end
