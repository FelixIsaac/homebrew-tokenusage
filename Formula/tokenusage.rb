class Tokenusage < Formula
  desc "Fast Rust CLI/TUI/GUI token usage tracker for Codex, Claude Code, Gemini CLI, OpenCode, and Antigravity usage."
  homepage "https://tokenusage.org"
  version "1.14.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/FelixIsaac/tokenusage/releases/download/v1.14.0/tokenusage-aarch64-apple-darwin.tar.xz"
      sha256 "2789e8ae1525d198df44454ee6cd8d2af5120486333acc6dc73e27d94711df18"
    end
    if Hardware::CPU.intel?
      url "https://github.com/FelixIsaac/tokenusage/releases/download/v1.14.0/tokenusage-x86_64-apple-darwin.tar.xz"
      sha256 "86bc514e57eb4a2005db7b5ba5761cfdc43028ac27f2dc73af9495cd888bedca"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/FelixIsaac/tokenusage/releases/download/v1.14.0/tokenusage-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a9b02f2e5a20dc708f250b48750e440c867ab0f119ca9ded5be2166e476faa12"
    end
    if Hardware::CPU.intel?
      url "https://github.com/FelixIsaac/tokenusage/releases/download/v1.14.0/tokenusage-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "37dadbf482e0bf015fa8bbb27f1a43b6c02f8d2ff5513b7d02d56e09872c07f8"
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
