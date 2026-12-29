class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.21/bnw-0.11.21-universal-apple-darwin.tar.gz"
  sha256 "73f559b70679fdb7a04d360aebbc0f491182df50a171f29525d4581a10082a44"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.21/bnw-0.11.21-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4ba83af249ab8794cd62ed218fdabbd75950470c9188d4ea12b8efc186e8cc42"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.21/bnw-0.11.21-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5c44ef5c31be20795b36495e0ff18924d19f2fd68b8f5f037c7ab3c6536de448"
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
