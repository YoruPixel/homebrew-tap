# Written by Nagaya's release workflow. Do not edit here.
class Nagaya < Formula
  desc "Local development environments, described in one file"
  homepage "https://nagaya.yorupixel.io"
  version "0.2.0"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/YoruPixel/nagaya-releases/releases/download/v0.2.0/nagaya_darwin_arm64.tar.gz"
    sha256 "197ca9bcf0131afd3ea6c324dc2b77a25ab979d86ab587156cb0292747e6a2f4"
  end
  on_intel do
    url "https://github.com/YoruPixel/nagaya-releases/releases/download/v0.2.0/nagaya_darwin_amd64.tar.gz"
    sha256 "a5b5ac9ba994e3a90beb4fa48515517737981f90617de16d8e879611e246badf"
  end

  def install
    # They look for each other side by side.
    libexec.install "nagaya", "nagayad", "nagaya-helper", "nagaya-mon", "nagaya-shim"
    bin.install_symlink libexec/"nagaya"
    generate_completions_from_executable(bin/"nagaya", "completion")
  end

  def caveats
    <<~EOS
      For .test names and HTTPS (asks for your password):
        nagaya setup
      After an upgrade, restart the background service:
        nagaya daemon stop
      Before removing the formula, undo what Nagaya changed:
        nagaya uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nagaya --version")
    (testpath/"nagaya.yaml").write "project: brew-test\n"
    system bin/"nagaya", "validate"
  end
end
