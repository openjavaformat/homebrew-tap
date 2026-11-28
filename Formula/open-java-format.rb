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
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.0/open-java-format-macos_aarch64"
      sha256 "0074167fab40d7554bcb4771b75c0a526e2b7a6387076aeb18b2395d7af0ed71"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.0/open-java-format-macos_x86-64"
      sha256 "12eb4555b8982afb01036b3e6ee8601e13372fb39f4f2aaee379195668c08ef9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.0/open-java-format-linux-glibc_aarch64"
      sha256 "ecaa9ed058e05295e6aa6c55754b93b17c0ae74c0909241552443c0080bfcf80"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.0/open-java-format-linux-glibc_x86-64"
      sha256 "3ee90dd1db1f47e0eca9aa2c3048c1d8de76b084cc6e1061a6b147d3418d5098"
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
