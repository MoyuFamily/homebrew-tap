class Airelay < Formula
  desc "Personal multi-relay AI API gateway CLI for Claude Code, Codex & Gemini Native"
  homepage "https://github.com/MoyuFamily/ai-relay"
  url "https://registry.npmjs.org/@moyutech/airelay/-/airelay-3.4.1.tgz"
  sha256 "877e869b8e62f41d5689288cc2f6fcb653800833b744f7c13d0a9633980ca57a"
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
    assert_match "3.4.1", shell_output("#{bin}/airelay --version")
  end
end
