class Renkit < Formula
  desc "A collection of tools to help you organise and use Ren'Py instances from the command line."
  homepage "https://github.com/kobaltcore/renkit"
  version "6.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.1.0/renkit-aarch64-apple-darwin.tar.xz"
      sha256 "55a15137756a459f12cad5c9f4c5a05b275388c92911861f5b0197490d52fbfd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.1.0/renkit-x86_64-apple-darwin.tar.xz"
      sha256 "be9e8c1a1d2e7893b25b0204edb4525b01dc0e2a34d44bfc208b3c5731ee1c2b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.1.0/renkit-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "08d93c6e6cc571f81d33e95e8df3031fbf6b39f7db546c0afe3c460f6997711f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kobaltcore/renkit/releases/download/v6.1.0/renkit-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "09bcfc465c85ccd985e298dd4a943df1ddde895b68ee39ad2b7b7dda4c67c6b5"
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
