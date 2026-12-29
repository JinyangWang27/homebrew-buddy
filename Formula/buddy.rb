class Buddy < Formula
  desc "Terminal pet that shows which coding agent session is waiting for you"
  homepage "https://github.com/JinyangWang27/buddy"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.5.0/buddy-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "1fb1cf98e00380d096a7ec384b5350c7948cd5511654dd0d07cfdc186a72adf4"
    end
    on_intel do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.5.0/buddy-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "dafec3a1228121d04ebf97973ba140af3f5c13009db54bf6c66322424644de3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.5.0/buddy-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9c916a53d0d03855dabd55406bd9fee327cf9f96c56f5eca2b6b61de6033e572"
    end
    on_intel do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.5.0/buddy-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba3a33616db2528965e22038c5041f9d676e6de82d6c534627304ec813d5a8ef"
    end
  end

  def install
    bin.install "buddy"
  end

  def caveats
    on_linux do
      <<~EOS
        After each upgrade, run `buddy connect` again for each agent that you
        connected. On Linux, their hooks name the folder of one version.
      EOS
    end
  end

  test do
    ENV["BUDDY_HOME"] = testpath/"buddy"
    assert_equal "buddy #{version}\n", shell_output("#{bin}/buddy --version")
    assert_equal "nothing waiting\n", shell_output("#{bin}/buddy line")
  end
end
