class Avc < Formula
  desc "Agent View Controller — visual layer for CLI coding agents"
  homepage "https://github.com/study8677/Agent_View_Controller-AVC"
  url "https://github.com/study8677/Agent_View_Controller-AVC/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "c48fc7a9f21521ff515c27b2a89a4f3d8cd19f08a8d4b752d9633e8486f66ebf"
  license "Apache-2.0"
  head "https://github.com/study8677/Agent_View_Controller-AVC.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build",
           "-ldflags", "-s -w -X main.version=#{version}",
           "-o", "avc",
           "."
    bin.install "avc"

    # Ship the skill file so users can wire it up to their AI agents.
    # Homebrew formulas don't touch ~/.claude or ~/.codex directly;
    # we surface the path via the caveats block below.
    (share/"avc").install "skills/avc/SKILL.md"
  end

  def caveats
    <<~EOS
      To make AVC discoverable by your AI coding agents, copy the skill file
      into each agent's skills directory:

        mkdir -p ~/.claude/skills/avc && cp #{share}/avc/SKILL.md ~/.claude/skills/avc/  # Claude Code
        mkdir -p ~/.codex/skills/avc  && cp #{share}/avc/SKILL.md ~/.codex/skills/avc/   # Codex CLI
        mkdir -p ~/.gemini/skills/avc && cp #{share}/avc/SKILL.md ~/.gemini/skills/avc/  # Gemini CLI

      The agent then auto-detects when to pipe plans through `avc`.
      Try it now:

        echo '{"view":"plan","title":"Hello AVC","data":{"steps":[{"id":1,"label":"It works!","status":"pending"}]}}' | avc --no-threshold
    EOS
  end

  test do
    # --version is the cheapest verification that the binary built correctly.
    assert_match version.to_s, shell_output("#{bin}/avc --version")

    # Pass-through path: small JSON with explicit token_count under the default
    # threshold (3000) should exit 0 and echo the input back verbatim.
    input = '{"view":"plan","title":"smoke","token_count":50,"data":{"steps":[]}}'
    output = pipe_output("#{bin}/avc", input, 0)
    assert_match "smoke", output
    assert_match '"token_count":50', output

    # Skill file should be discoverable in share/.
    assert_predicate share/"avc/SKILL.md", :exist?
  end
end
