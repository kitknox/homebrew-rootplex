class Rootplex < Formula
  desc "Open-source workspace server and terminal multiplexer"
  homepage "https://github.com/kitknox/rootplex"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.3/rootplex_0.1.3_darwin_arm64.tar.gz"
      sha256 "2b80762a0508267d496bd557a347b76e5439b5755c30356e3d83137455246e74"
    end
    on_intel do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.3/rootplex_0.1.3_darwin_amd64.tar.gz"
      sha256 "c60a91083908bb96ce2c442a5a832cecbb0a09f6c63fb2e824a320c8bed9efad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.3/rootplex_0.1.3_linux_arm64.tar.gz"
      sha256 "a9ed4e99ee529d6b8fe25a124d47b1ed0f14114934b0267ef2f459e1a84a7e86"
    end
    on_intel do
      url "https://github.com/kitknox/rootplex/releases/download/v0.1.3/rootplex_0.1.3_linux_amd64.tar.gz"
      sha256 "bc369b220cbea82d8f034b2ba04adc093deae4178ab4dfb9767db37aeb99203c"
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
