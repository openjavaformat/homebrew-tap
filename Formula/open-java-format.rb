# The native binary of an open-java-format release, as the release page has it: no JDK is needed.
# .github/workflows/follow-releases.yml moves the four URLs and checksums to each new release;
# .github/bump-formula.sh finds a checksum by the file name in the `url` just above it.
class OpenJavaFormat < Formula
  desc "Java source code formatter"
  homepage "https://openjavaformat.dev"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.4/open-java-format-macos_aarch64"
      sha256 "64b49f96243f39de6a2101dbad28821ccfe1a12a8ef7cb11beb5cea14c35f97a"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.4/open-java-format-macos_x86-64"
      sha256 "37bfe2313978d6f5b4d0028b7f701e1a09eb6d439e28bd39c8f5c6d1b3f7e0f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.4/open-java-format-linux-glibc_aarch64"
      sha256 "c5824f19b968b63500c7a48a600a2ea331a3dcbe4815d2d8eea2a6f47ccbbf38"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.4/open-java-format-linux-glibc_x86-64"
      sha256 "e465ddfe22517435c00b6cdc8047d4908e380827146bd69c01a423fdde44f191"
    end
  end

  def install
    bin.install File.basename(stable.url) => "open-java-format"
  end

  test do
    (testpath/"Foo.java").write <<~JAVA
      public class Foo{
        int  x;
        void f(){ java.util.List.of(1,2).forEach(i->{System.out.println(i);});}
      }
    JAVA

    expected = <<~JAVA
      public class Foo {
          int x;

          void f() {
              java.util.List.of(1, 2).forEach(i -> {
                  System.out.println(i);
              });
          }
      }
    JAVA

    assert_equal expected, shell_output("#{bin}/open-java-format Foo.java")
    system bin/"open-java-format", "--replace", "Foo.java"
    assert_equal expected, (testpath/"Foo.java").read
    # --version prints to standard error.
    assert_match "Version #{version}", shell_output("#{bin}/open-java-format --version 2>&1")
  end
end
