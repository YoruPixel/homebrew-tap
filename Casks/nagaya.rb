# Written by Nagaya's release workflow. Do not edit here.
cask "nagaya" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.1"
  sha256 arm:   "a365b4fd5c0ea85dd6e450a41668739637da95bcdc2229893f5aa97e6a0f1084",
         intel: "267c9508f19873de8cbf4fc36b28a5859e0e0f85a6942dcf3bf5f8f7df3ca387"

  url "https://github.com/YoruPixel/nagaya-releases/releases/download/v0.2.1/Nagaya_darwin_#{arch}.zip"
  name "Nagaya"
  desc "Local development environments, described in one file"
  homepage "https://nagaya.yorupixel.io"

  depends_on macos: ">= :ventura"

  app "Nagaya.app"

  uninstall quit: "io.yorupixel.nagaya"

  caveats <<~EOS
    This build is not signed with an Apple Developer ID yet. Until you have opened
    the app once, macOS stops its programs, the command line too. Double-click Nagaya
    and choose Done (not Move to Bin) on the popup. Then open System Settings >
    Privacy & Security, scroll to the bottom, and choose Open Anyway.
    The command line is inside the app:
      /Applications/Nagaya.app/Contents/MacOS/nagaya --help
    For .test names and HTTPS (asks for your password):
      /Applications/Nagaya.app/Contents/MacOS/nagaya setup
    Before removing the app, undo what Nagaya changed:
      /Applications/Nagaya.app/Contents/MacOS/nagaya uninstall
  EOS
end
