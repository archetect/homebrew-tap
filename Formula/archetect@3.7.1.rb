class ArchetectAT3_7_1 < Formula
  desc "Archetect"
  homepage "https://github.com/archetect/archetect"
  version "3.7.1"

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/archetect/archetect/releases/download/v3.7.1/archetect-v3.7.1-linux-x86_64.tar.gz"
      sha256 "14df010a77759847707be433f95165bd462b881baeaaa0051af282c618f8319b"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/archetect/archetect/releases/download/v3.7.1/archetect-v3.7.1-linux-arm64.tar.gz"
      sha256 "ad2f1722531039299bfd1f0bd27f26a023630c549f89ef92acad9f5a789b92eb"
    end
  end

  on_macos do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/archetect/archetect/releases/download/v3.7.1/archetect-v3.7.1-macos-arm64.tar.gz"
      sha256 "4f1e536ef2a3c82c485e585d413c2ae19867b416f402a04521f46c6b5d9155c7"
    end
  end

  def install
    bin.install "archetect"
  end

  test do
    system "#{bin}/archetect --version"
  end

end
