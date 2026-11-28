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
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.1/open-java-format-macos_aarch64"
      sha256 "a2bb08d2ee4dfee3cff0da2a0767280771b99d9591b5bcea03a09fcc0d310a50"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.1/open-java-format-macos_x86-64"
      sha256 "47f1a578ae9f31ed0726c4a9f3f60238c710e1480602d2b1d7ec817534008345"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.1/open-java-format-linux-glibc_aarch64"
      sha256 "7f7a65c26d0c82129812dea2eb052a24a0d8a17b10c25855d1cd6b9e390dc596"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.1/open-java-format-linux-glibc_x86-64"
      sha256 "4a98ed911f041e246bc2b7173a939bbe3e1ade4ec4ebc13494d29859e1384c44"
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
