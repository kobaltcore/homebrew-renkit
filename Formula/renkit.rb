class Renkit < Formula
  desc "A collection of tools to help you organise and use Ren'Py instances from the command line."
  homepage "https://github.com/kobaltcore/renkit"
  version "6.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.0.0/renkit-aarch64-apple-darwin.tar.xz"
      sha256 "beb236c0dd9d6f5fed33289a60e4bba4a35ff475752d4725bd8d6b586ace5884"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.0.0/renkit-x86_64-apple-darwin.tar.xz"
      sha256 "4d85d1b54a8ba7da69c102f0d776ed5d48c40fd18a878f682d33bd27a988bc7a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.0.0/renkit-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1d4a9d32de26505f628d4fdf4ac1a7d6226e8463aca165d7f3424bcdae011e02"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.0.0/renkit-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fc1fa04b4d1a97588402c9cfca21bf90b7cd85c95ad63a60d1c5b16269e6d57c"
    end
  end
  depends_on "openjdk@21"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
    bin.install "renconstruct", "renotize", "renutil" if OS.mac? && Hardware::CPU.arm?
    bin.install "renconstruct", "renotize", "renutil" if OS.mac? && Hardware::CPU.intel?
    bin.install "renconstruct", "renotize", "renutil" if OS.linux? && Hardware::CPU.arm?
    bin.install "renconstruct", "renotize", "renutil" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
