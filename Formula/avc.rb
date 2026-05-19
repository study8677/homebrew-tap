class Avc < Formula
  desc "Agent View Controller — visual layer for CLI coding agents"
  homepage "https://github.com/study8677/Agent_View_Controller-AVC"
  license "Apache-2.0"
  version "0.4.0"

  # Pre-built binaries from goreleaser. No Go required at install time —
  # the formula just downloads the right tarball for the local arch and
  # drops the binary in $HOMEBREW_PREFIX/bin. ~3MB tarball, ~3MB unpacked.
  on_macos do
    on_arm do
      url "https://github.com/study8677/Agent_View_Controller-AVC/releases/download/v0.4.0/avc_0.4.0_darwin_arm64.tar.gz"
      sha256 "e95fc2cff8a36da0475ffc5bd2862e73028f9e30886ac5d83dbe1fd4a92f156d"
    end
    on_intel do
      url "https://github.com/study8677/Agent_View_Controller-AVC/releases/download/v0.4.0/avc_0.4.0_darwin_amd64.tar.gz"
      sha256 "756ac0dec8bbf583dbd838182952b726a92b0a9b279bc8ac68be2969267eec88"
    end
  end

  # `brew install --HEAD study8677/tap/avc` still builds from source for
  # contributors testing pre-release changes.
  head "https://github.com/study8677/Agent_View_Controller-AVC.git", branch: "main" do
    depends_on "go" => :build
  end

  def install
    if build.head?
      system "go", "build",
             "-ldflags", "-s -w -X main.version=#{version}",
             "-o", "avc",
             "."
    end
    bin.install "avc"
    (share/"avc").install "skills/avc/SKILL.md"
  end

  def caveats
    <<~EOS
      To register AVC with your AI coding agents (Claude Code, Codex CLI,
      Gemini CLI, GitHub Copilot), run:

        avc install-skill

      That copies the bundled SKILL.md into each detected agent's skills
      directory. The agent then auto-detects when to pipe plans / graphs
      through `avc`.

      Try the plan view:
        echo '{"view":"plan","title":"Hello AVC","data":{"steps":[{"id":1,"label":"It works!","status":"pending"}]}}' | avc --no-threshold

      Or the graph view:
        echo '{"view":"graph","title":"Hello","data":{"nodes":[{"id":"a","label":"A","type":"service"},{"id":"b","label":"B","type":"database"}],"edges":[{"from":"a","to":"b","label":"SQL"}]}}' | avc --no-threshold
    EOS
  end

  test do
    # --version proves the binary is for the right release.
    assert_match version.to_s, shell_output("#{bin}/avc --version")

    # Pass-through path: small JSON with explicit token_count under the
    # default threshold (3000) should exit 0 and echo the input back.
    # --quiet suppresses the informational stderr so the assertion only
    # has to match what's on stdout.
    input = '{"view":"plan","title":"smoke","token_count":50,"data":{"steps":[]}}'
    output = pipe_output("#{bin}/avc --quiet", input, 0)
    assert_match "smoke", output
    assert_match '"token_count":50', output

    # Graph view is recognized by the binary even when the popup is not
    # exercised (CI has no display). Pass-through proves the view name is
    # accepted by the parser.
    graph_input = '{"view":"graph","title":"smoke","token_count":50,"data":{"nodes":[],"edges":[]}}'
    graph_out = pipe_output("#{bin}/avc --quiet", graph_input, 0)
    assert_match "graph", graph_out

    # Skill file should be discoverable in share/ so `avc install-skill`
    # and the caveats hints both have something to copy.
    assert_predicate share/"avc/SKILL.md", :exist?
  end
end
