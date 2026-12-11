class Renkit < Formula
  desc "A collection of tools to help you organise and use Ren'Py instances from the command line."
  homepage "https://github.com/kobaltcore/renkit"
  version "6.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.2.0/renkit-aarch64-apple-darwin.tar.xz"
      sha256 "efb5a36366ed67c8f3c615a6c4d170ef17c301884700b0af0680724156b6c6a4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.2.0/renkit-x86_64-apple-darwin.tar.xz"
      sha256 "abadf33cc4e00babd99f0719621e10c0196710e26209ba20d1f549e0d92fba90"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.2.0/renkit-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5802c93aeb879897020e3057f0979b2b31257ae05e754e6ae2256826eb3b0210"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.2.0/renkit-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c61630493fc85817683eb0648e990b093d077376ed3007f7c5382d9b74283593"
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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "renconstruct", "renotize", "renutil"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "renconstruct", "renotize", "renutil"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "renconstruct", "renotize", "renutil"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "renconstruct", "renotize", "renutil"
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
