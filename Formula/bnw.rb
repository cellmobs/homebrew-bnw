class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.25/bnw-0.11.25-universal-apple-darwin.tar.gz"
  sha256 "c87ab0649a97f5aeb4476831a966c6b1b228c5e22306bc68b1111f9fdc65d6d7"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.25/bnw-0.11.25-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b51949331f08808ab4e80f23b7529bef470627e2aac5b87b6341ccd4e1637d17"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.25/bnw-0.11.25-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8be2c8e5982066b32a119932a933f85f9f1afee175e291dfc1eaa7884c94ac58"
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
