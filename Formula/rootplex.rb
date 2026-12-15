class Rootplex < Formula
  desc "Open-source workspace server and terminal multiplexer"
  homepage "https://github.com/kitknox/rootplex"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.0/rootplex_0.1.0_darwin_arm64.tar.gz"
      sha256 "863c19bf23e5f4ff63761cb8ade5592a8883bb60c2303c5560cc78aafc59cec8"
    end
    on_intel do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.0/rootplex_0.1.0_darwin_amd64.tar.gz"
      sha256 "1ed7911cfccff643c08f6c68d8834a46a4971bbafbca2c2c0f2aafa23c146523"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.0/rootplex_0.1.0_linux_arm64.tar.gz"
      sha256 "3b830c459508618b88ea21ad5181a8e790e7fdd681586187b30ba202e91734d8"
    end
    on_intel do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.0/rootplex_0.1.0_linux_amd64.tar.gz"
      sha256 "acd74767178708dcf4f167f2cf33bc9b4f6f4960294d72809885f5c924f14ab1"
    end
  end

  def install
    bin.install "rootplex"
    bash_completion.install "completions/rootplex.bash" => "rootplex"
    zsh_completion.install "completions/_rootplex"
    fish_completion.install "completions/rootplex.fish"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.txt"
  end

  def caveats
    <<~EOS
      To start rootplex automatically as a per-user login service:
        rootplex server install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rootplex version")
  end
end
