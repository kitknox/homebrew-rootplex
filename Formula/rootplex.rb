class Rootplex < Formula
  desc "Open-source workspace server and terminal multiplexer"
  homepage "https://github.com/kitknox/rootplex"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.2/rootplex_0.1.2_darwin_arm64.tar.gz"
      sha256 "8dbefb8e7dcd36ca0d3e26348ee930362eb8c674d1a4c36ea029cd892a73d4eb"
    end
    on_intel do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.2/rootplex_0.1.2_darwin_amd64.tar.gz"
      sha256 "463d1080a15281f1fee21b9a4b2fb59ba39c4960c299b6a3c328ca7acba03bbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.2/rootplex_0.1.2_linux_arm64.tar.gz"
      sha256 "676cb27de58fee0370651958d598111f3f15264e620b4208f125fe34759473a3"
    end
    on_intel do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.2/rootplex_0.1.2_linux_amd64.tar.gz"
      sha256 "672728d4953b23250feb98618da6ede2167a5e93bca86a349691e288e61db85e"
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
