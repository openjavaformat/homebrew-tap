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
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.2.0/open-java-format-macos_aarch64"
      sha256 "3e392e260aa7b5b2ab94f2402cc4c4b6c7cc88df2df7551911c06b336706ebab"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.2.0/open-java-format-macos_x86-64"
      sha256 "93937e73ed0bbe02454ffa266e585b3339dcd4001b812b32ef6abf820d97b64f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.2.0/open-java-format-linux-glibc_aarch64"
      sha256 "963308ee2d85bf0a313ae6e4fe6da11cb6f092b01f2771361825cfcdf8ed5604"
    end
    on_intel do
      url "https://github.com/openjavaformat/open-java-format/releases/download/21.2.0/open-java-format-linux-glibc_x86-64"
      sha256 "19a1a342ed3e7ba723803ed548a3cddd231169f3079f6f3adbc45bcc4f9c9106"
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
