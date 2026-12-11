class Airelay < Formula
  desc "Personal multi-relay AI API gateway CLI for Claude Code, Codex & Gemini Native"
  homepage "https://github.com/MoyuFamily/ai-relay"
  url "https://registry.npmjs.org/@moyutech/airelay/-/airelay-3.4.0.tgz"
  sha256 "a668668b90caaf93d0cec34ba9a5be0ce0c26ae6a2002a8026b9ac2a71386b89"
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
    assert_match "3.4.0", shell_output("#{bin}/airelay --version")
  end
end
