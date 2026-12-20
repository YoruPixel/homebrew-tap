# Written by Nagaya's release workflow. Do not edit here.
class Nagaya < Formula
  desc "Local development environments, described in one file"
  homepage "https://nagaya.yorupixel.io"
  version "0.1.0"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/YoruPixel/nagaya-releases/releases/download/v0.1.0/nagaya_darwin_arm64.tar.gz"
    sha256 "6b55b3b48583644d5833d2f43b9a1889f79d32f845685e501c6125f5a7f7b23d"
  end
  on_intel do
    url "https://github.com/YoruPixel/nagaya-releases/releases/download/v0.1.0/nagaya_darwin_amd64.tar.gz"
    sha256 "32c0f2c53b91e8f5f0672a06e8c294628939302fb4938fbe2f33db1ae88f0a74"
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
