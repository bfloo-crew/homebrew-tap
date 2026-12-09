class Bfloo < Formula
  desc "Reviews database migrations on a throwaway PostgreSQL"
  homepage "https://github.com/bfloo-crew/bfloo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bfloo-crew/bfloo/releases/download/v0.1.1/bfloo-darwin-arm64.tar.gz"
      sha256 "0ebac701cfc2417b297a388920f1b7eb9392c327b9d0fdb2fa0683a28a9b3202"
    end
    on_intel do
      url "https://github.com/bfloo-crew/bfloo/releases/download/v0.1.1/bfloo-darwin-x64.tar.gz"
      sha256 "9ac53e60192be8c003238f543924a1c784279488a15b7fa16f5926dc5f9f2a26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bfloo-crew/bfloo/releases/download/v0.1.1/bfloo-linux-arm64.tar.gz"
      sha256 "f2470be796cbc4e1ac159ec25d3b801f6ab4444ee25783365c3ee4515d8273a7"
    end
    on_intel do
      url "https://github.com/bfloo-crew/bfloo/releases/download/v0.1.1/bfloo-linux-x64.tar.gz"
      sha256 "0bb157e6804720c8ef7c51dc12f01cd392cf5dead54299fc157097cf0ed40519"
    end
  end

  def install
    bin.install "bfloo"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/bfloo --version").strip
  end
end
