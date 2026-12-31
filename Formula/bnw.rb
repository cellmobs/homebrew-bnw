class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.23/bnw-0.11.23-universal-apple-darwin.tar.gz"
  sha256 "c6406387338bf99cdbf917aa4efdad817a3c2aeffba01fe55cf0b74225f34008"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.23/bnw-0.11.23-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0856d85b721b40a25c719357a4277955af760281351231753082e67cc0768ddd"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.23/bnw-0.11.23-aarch64-unknown-linux-musl.tar.gz"
      sha256 "61cf699f1a1d9c71084ec809718f72edca703c03798cc57d1f6860022a4b6b32"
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
