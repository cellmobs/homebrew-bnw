class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.11/bnw-0.11.11-universal-apple-darwin.tar.gz"
  sha256 "54ec4fad7bef5b6eb2199eb93e44f4a8e62831d18ea1d06b51d3296fdf9bb195"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.11/bnw-0.11.11-x86_64-unknown-linux-musl.tar.gz"
      sha256 "44cd4f8698467031e0ce37bb77ddebf9b555f53ab127711f12fda4084abbdf02"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.11/bnw-0.11.11-aarch64-unknown-linux-musl.tar.gz"
      sha256 "593c10f1032c7a32d096f8910685de9ca1cbb506854f2503d0ec2af92f8ad27f"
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
