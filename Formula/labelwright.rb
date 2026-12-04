class Labelwright < Formula
  desc "Zero-dependency ZPL to PNG renderer for the command line"
  homepage "https://labelwright.xyz/"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yigitbozyaka/labelwright/releases/download/v1.0.0/labelwright-1.0.0-osx-arm64.tar.gz"
      sha256 "e2d317f363ef8367f0596c54d68e76716b95bd0863f1694b1c9e21f28021b9e5"
    end
    on_intel do
      url "https://github.com/yigitbozyaka/labelwright/releases/download/v1.0.0/labelwright-1.0.0-osx-x64.tar.gz"
      sha256 "af3efea7269dda69a74bb295b30e9d8a9fe6d4b68abf2c2e3f92dff9c6e6ccd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yigitbozyaka/labelwright/releases/download/v1.0.0/labelwright-1.0.0-linux-arm64.tar.gz"
      sha256 "d4c14d51254af7077a41b3e6e99fb290ee2b7aac3ec85a2989f0b324ec1a6192"
    end
    on_intel do
      url "https://github.com/yigitbozyaka/labelwright/releases/download/v1.0.0/labelwright-1.0.0-linux-x64.tar.gz"
      sha256 "456189318fc28c4f363ca362d2a04a3bd800bfa62d1398c496cc8ec909546f32"
    end
  end

  def install
    bin.install "labelwright"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/labelwright --version")
  end
end
