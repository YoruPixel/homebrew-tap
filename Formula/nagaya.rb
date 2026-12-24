# Written by Nagaya's release workflow. Do not edit here.
class Nagaya < Formula
  desc "Local development environments, described in one file"
  homepage "https://nagaya.yorupixel.io"
  version "0.2.1"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/YoruPixel/nagaya-releases/releases/download/v0.2.1/nagaya_darwin_arm64.tar.gz"
    sha256 "dd63f2e926de36c4a9c9f888b1d73f91a8413a48023f4fa0defe41a4c4aed5e2"
  end
  on_intel do
    url "https://github.com/YoruPixel/nagaya-releases/releases/download/v0.2.1/nagaya_darwin_amd64.tar.gz"
    sha256 "f6950f7fa2d39bcf3b6a2dcde50ebfb84f561c62c9e4643e72de97656fc47e21"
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
