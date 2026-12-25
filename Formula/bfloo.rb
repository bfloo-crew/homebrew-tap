class Bfloo < Formula
  desc "Reviews database migrations on a throwaway PostgreSQL"
  homepage "https://github.com/bfloo-crew/bfloo"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bfloo-crew/bfloo/releases/download/v0.2.0/bfloo-darwin-arm64.tar.gz"
      sha256 "5a1289b5da82c23517ae4db7dea2ec40560f154f055174fc1825cba13a58f02b"
    end
    on_intel do
      url "https://github.com/bfloo-crew/bfloo/releases/download/v0.2.0/bfloo-darwin-x64.tar.gz"
      sha256 "54d48a3d3609fc70671b85e35d72593cc1bf6e672e0fb1112786f9ee62fa400c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bfloo-crew/bfloo/releases/download/v0.2.0/bfloo-linux-arm64.tar.gz"
      sha256 "2ec81c9682433f199cbeb37af937d67f25398316ec671079c2a5dec826568796"
    end
    on_intel do
      url "https://github.com/bfloo-crew/bfloo/releases/download/v0.2.0/bfloo-linux-x64.tar.gz"
      sha256 "b9f7e4157a227b47b3c5225a61c4c0cac1a4ab75b5df483dd88eca47659f58fa"
    end
  end

  def install
    bin.install "bfloo"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/bfloo --version").strip
  end
end
