class Rootplex < Formula
  desc "Open-source workspace server and terminal multiplexer"
  homepage "https://github.com/kitknox/rootplex"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.4/rootplex_0.1.4_darwin_arm64.tar.gz"
      sha256 "455a8eec7437ce1f51be121e7fd969220d519f52b0565c26f382821d93296ffd"
    end
    on_intel do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.4/rootplex_0.1.4_darwin_amd64.tar.gz"
      sha256 "56909e52dfa964e625e9640ccab842a5df70d107fd52db19971b19c60ee3fc19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.4/rootplex_0.1.4_linux_arm64.tar.gz"
      sha256 "114987d603cb431741f6a7a358c20d080d849d80a01c07bfa80a60f51f004a43"
    end
    on_intel do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.4/rootplex_0.1.4_linux_amd64.tar.gz"
      sha256 "8e2396fe7a32b4f42113e882f96b8f700e3f48c637c55814d708d2e212053937"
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
