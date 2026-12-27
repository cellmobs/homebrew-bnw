class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.18/bnw-0.11.18-universal-apple-darwin.tar.gz"
  sha256 "a81ac78dceea1409c65b45534994151c5c82f3cbffad468dd74df635118f47fc"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.18/bnw-0.11.18-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9bf63221b26727a42f39051998d17d75e76213bdfb77a9bdc29ffaf444cfd390"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.18/bnw-0.11.18-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f75c35b2bed913f1f247dc232cf1f5be5a3a20a089fbb6bdebffb1d55a67801e"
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
