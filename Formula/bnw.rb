class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.8/bnw-0.11.8-universal-apple-darwin.tar.gz"
  sha256 "8a0665e7e5a77ab27a2b99c49f666fec68ff4559217b62d170ea1a70873c4e1f"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.8/bnw-0.11.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c13ed95a8f8dbfb7e3ad050b9fcadddfba4373b0f10da02d4f0277eada27d4fe"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.8/bnw-0.11.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "844f90bdf9b7e263ffc6da85bce6d4ff9371b5b647ae6957f7fc080139c75fd4"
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
