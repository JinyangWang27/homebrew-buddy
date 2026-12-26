class Buddy < Formula
  desc "Terminal pet that shows which coding agent session is waiting for you"
  homepage "https://github.com/JinyangWang27/buddy"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.2.0/buddy-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "577c23f808bde0661eb98f1b3e8d3c8bc30630cc3ccf7edfde5bbd93d28fde78"
    end
    on_intel do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.2.0/buddy-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "190e88afaf658fbf67187483c77d79775774a7a658a3ebda55afd70c35b378e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.2.0/buddy-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "09a48ffd88e53e46764832cb9c39dbb4140d160d20ae5091b61b305dedd29995"
    end
    on_intel do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.2.0/buddy-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "19f852530db252d448776571b780390dfb27e3de96c4479a35758f2e92224fe2"
    end
  end

  def install
    bin.install "buddy"
  end

  def caveats
    on_linux do
      <<~EOS
        After each upgrade, run `buddy connect claude` and `buddy connect codex` again
        if you use them. On Linux, their hooks name the folder of one version.
      EOS
    end
  end

  test do
    ENV["BUDDY_HOME"] = testpath/"buddy"
    assert_equal "buddy #{version}\n", shell_output("#{bin}/buddy --version")
    assert_equal "nothing waiting\n", shell_output("#{bin}/buddy line")
  end
end
