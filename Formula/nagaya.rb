# Written by Nagaya's release workflow. Do not edit here.
class Nagaya < Formula
  desc "Local development environments, described in one file"
  homepage "https://nagaya.yorupixel.io"
  version "0.1.1"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/YoruPixel/nagaya-releases/releases/download/v0.1.1/nagaya_darwin_arm64.tar.gz"
    sha256 "ce66520ff0448a34a7e9321ae0a16f776ea15c431e8f25c5fc4c72d9b9a33864"
  end
  on_intel do
    url "https://github.com/YoruPixel/nagaya-releases/releases/download/v0.1.1/nagaya_darwin_amd64.tar.gz"
    sha256 "8503f0676db0ac9ad795e770321cdc572e86b0050ebdf2e9f839db3a25effcbb"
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
