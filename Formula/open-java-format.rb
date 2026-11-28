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
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.2/open-java-format-macos_aarch64"
      sha256 "a068f749262609ebb738f198a0da395e3ad57b4397d1a6a75ed4f00384dbe9a1"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.2/open-java-format-macos_x86-64"
      sha256 "4625f0a52226c3beb3d03461c6983426b594ebc168a3c46cb797eb3c5a2b9c8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.2/open-java-format-linux-glibc_aarch64"
      sha256 "987dc724b23029d8c6afdffd339aa24796f5fbb4d00e35114a2ce053003eb280"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.1.2/open-java-format-linux-glibc_x86-64"
      sha256 "5645c088aff7d5f115dbfe24b729c4eb20746e64d3ecb834329440ac3b74a0eb"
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
