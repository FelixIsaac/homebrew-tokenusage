class Tokenusage < Formula
  desc "Fast Rust CLI/TUI/GUI token usage tracker for Codex, Claude Code, Gemini CLI, OpenCode, and Antigravity usage."
  homepage "https://tokenusage.org"
  version "1.13.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/FelixIsaac/tokenusage/releases/download/v1.13.0/tokenusage-aarch64-apple-darwin.tar.xz"
      sha256 "744281a00b7dd63ddfe64bc68ef2664947224ada210858adb44f7595e95a883d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/FelixIsaac/tokenusage/releases/download/v1.13.0/tokenusage-x86_64-apple-darwin.tar.xz"
      sha256 "f74773337f076ee350fcb770259771033fe82a29564eaa167cd0a3224d9ad03e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/FelixIsaac/tokenusage/releases/download/v1.13.0/tokenusage-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bd6a9dd1b7c88a67de16bf1f9ac4540d25bf9220b49e707fe58bc9ff224cce36"
    end
    if Hardware::CPU.intel?
      url "https://github.com/FelixIsaac/tokenusage/releases/download/v1.13.0/tokenusage-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "228286807dc39009b6940e1b436648777944c5d6d46a67a87f74a7900225f4fd"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "tu"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "tu"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "tu"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "tu"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
