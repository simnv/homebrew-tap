class Sect < Formula
  desc "Cisco-style `section` filter for text, JSON, YAML, TOML and XML"
  homepage "https://github.com/simnv/sect"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/simnv/sect/releases/download/v0.1.0/sect-cli-aarch64-apple-darwin.tar.xz"
      sha256 "033028da65457fab4ad0c0820021615806495eb0e71bf013272043154ebd7c40"
    end
    if Hardware::CPU.intel?
      url "https://github.com/simnv/sect/releases/download/v0.1.0/sect-cli-x86_64-apple-darwin.tar.xz"
      sha256 "a0a0ec6a59a08e59eda603ea9bc92c41743cb11cf8a6bde3727a2c67d665c6a5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/simnv/sect/releases/download/v0.1.0/sect-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "6e59507c0357476bb4e2bb28da68bf46bc03a47f97f6e75eccef1ad7034fa806"
    end
    if Hardware::CPU.intel?
      url "https://github.com/simnv/sect/releases/download/v0.1.0/sect-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "53889012a8a03f9a0fea774c32f17006ea722fe808aa565b42ba36ad0d156b1a"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "sect", "section"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sect", "section"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sect", "section"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sect", "section"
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
