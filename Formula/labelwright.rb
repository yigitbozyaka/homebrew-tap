class Labelwright < Formula
  desc "Zero-dependency ZPL to PNG renderer for the command line"
  homepage "https://labelwright.xyz/"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yigitbozyaka/labelwright/releases/download/v1.0.1/labelwright-1.0.1-osx-arm64.tar.gz"
      sha256 "2fceb41b3ec3c68f694dfc3ddbda5ab6404c395719f3c1810ee15dbb90dadd91"
    end
    on_intel do
      url "https://github.com/yigitbozyaka/labelwright/releases/download/v1.0.1/labelwright-1.0.1-osx-x64.tar.gz"
      sha256 "76093906c5e2da58f6f6a7164e2c32a73b311fa2221bbd8703054e61a9344796"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yigitbozyaka/labelwright/releases/download/v1.0.1/labelwright-1.0.1-linux-arm64.tar.gz"
      sha256 "542c136e133a3e0f18fdb6174929b738feb481bbf8d2d590fe1b9d9c4bdc32c8"
    end
    on_intel do
      url "https://github.com/yigitbozyaka/labelwright/releases/download/v1.0.1/labelwright-1.0.1-linux-x64.tar.gz"
      sha256 "cc22cd30565ada99bfa56aecde3ee8b9b8044fc5bafec431d0931cadf99fc48a"
    end
  end

  def install
    bin.install "labelwright"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/labelwright --version")
  end
end
