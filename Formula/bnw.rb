class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.16/bnw-0.11.16-universal-apple-darwin.tar.gz"
  sha256 "14d598b4a02ce6bd524e0053b9c2ff445ac4e06599089bbf68b234c0bcc4a78b"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.16/bnw-0.11.16-x86_64-unknown-linux-musl.tar.gz"
      sha256 "10fbe9021b4ec51c1e1a6da6cd9b0be84518fe39b2f0156031c580e8bdd5d394"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.16/bnw-0.11.16-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c2d4cc77c04dcab25864a659211040e143c57d7f2432c4ed7bd9ff6fe1389a4e"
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
