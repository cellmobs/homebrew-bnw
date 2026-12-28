class Bnw < Formula
  desc "Local-first peer-to-peer network for people, agents, and AI capabilities"
  homepage "https://github.com/cellmobs/bnw-releases"
  # The universal macOS build; Linux replaces it with its own below.
  url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.19/bnw-0.11.19-universal-apple-darwin.tar.gz"
  sha256 "39a18fe9d6a87e40c9711d54004c99788401ce700440eb6516aeeb8a4c7234af"
  license any_of: ["MIT", "Apache-2.0"]

  on_linux do
    on_intel do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.19/bnw-0.11.19-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b92953b0a00494ddc1a25319f11a1c20e0b8e09fed051d9895dd40718da8d277"
    end
    on_arm do
      url "https://github.com/cellmobs/bnw-releases/releases/download/v0.11.19/bnw-0.11.19-aarch64-unknown-linux-musl.tar.gz"
      sha256 "36ee2133a8039a7ad12382568843db4557aa889d61e4c22d5c41c06d977513b0"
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
