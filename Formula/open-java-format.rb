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
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.3/open-java-format-macos_aarch64"
      sha256 "7b095d3bd0d676d4c9c119fd0bda85503bd56cbdb0da3588fadb2950f743327c"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.3/open-java-format-macos_x86-64"
      sha256 "f7080680a56f513371c5f54cb2d8f3d4f78cabfa5bc320ec2670df1a14e01307"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.3/open-java-format-linux-glibc_aarch64"
      sha256 "17df9f1ee3ab563136a7fcbdf010d5ac803e5632d4e3fc63f2e08b5721668553"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.3/open-java-format-linux-glibc_x86-64"
      sha256 "51cdd6eb2c1a9b9ff1f2280d59cdffb13ce74eb572d5ff184e780b9648712e7b"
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
