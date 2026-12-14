class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.15/bnw-0.11.15-universal-apple-darwin.tar.gz"
  sha256 "c7b5bc4c3b084eec78a329600042426d1e5596c86ce41eb397b729eb114d0f34"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.15/bnw-0.11.15-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0f1f50468f058d6f7b13bccb2f97af2a22bd3fb38553617f3099820d8f1c7005"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.15/bnw-0.11.15-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d4b3234d1b04def2e592541d3f675214c9cabe552fac09e25ad9cbe8f31efb92"
    end
  end

  def install
    bin.install "bnw"
  end

  # `brew services start bnw` runs the node for the default data directory (~/.bnw).
  # `bnw service install` does the same without Homebrew; use one or the other.
  service do
    run [opt_bin/"bnw", "node", "start"]
    keep_alive crashed: true
    environment_variables RUST_LOG: "info"
    log_path var/"log/bnw.log"
    error_log_path var/"log/bnw.log"
  end

  def caveats
    <<~EOS
      Get started with:
        bnw setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bnw --version")
  end
end
