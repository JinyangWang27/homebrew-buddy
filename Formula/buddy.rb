class Buddy < Formula
  desc "Terminal pet that shows which coding agent session is waiting for you"
  homepage "https://github.com/JinyangWang27/buddy"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.6.0/buddy-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "b1f0165d57e113c26bee1db2cfca76ca49b8a8557876ef7629516f0ece2c4078"
    end
    on_intel do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.6.0/buddy-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "907de372dec340334e4cc996796075124bad8a3a741dd775cd57fee31dceed1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.6.0/buddy-0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7e32906fe0f47d4728e75a0d2859b4151136889e389f58f011a244c366503e51"
    end
    on_intel do
      url "https://github.com/JinyangWang27/buddy/releases/download/v0.6.0/buddy-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de2c65f5d8863bc04325d28648390a73c71626205b05334635e099f941abe864"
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
