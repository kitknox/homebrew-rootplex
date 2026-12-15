class Rootplex < Formula
  desc "Open-source workspace server and terminal multiplexer"
  homepage "https://github.com/kitknox/rootplex"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.1/rootplex_0.1.1_darwin_arm64.tar.gz"
      sha256 "a804ffe03e6deb975440fc1300e74123d4d4eb159be32cde085dc6c6c6a43b4d"
    end
    on_intel do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.1/rootplex_0.1.1_darwin_amd64.tar.gz"
      sha256 "2f88052481c02158426d60f00211594c5a9894935aec02e9fde8ae41bde86494"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.1/rootplex_0.1.1_linux_arm64.tar.gz"
      sha256 "3104eaad037d343af130b677d08092214c71a9e911e3805ec296ee4001c6ccd7"
    end
    on_intel do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.1/rootplex_0.1.1_linux_amd64.tar.gz"
      sha256 "adbe24654885ff325f67d742fa4e06c7b894d44413c6e55088f961eeea84b0fe"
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
