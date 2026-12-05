cask "toolkit-sample" do
  arch arm: "arm64", intel: "x86_64"

  version "1.7.23"
  sha256 arm:          "5e2ae8f685841a45368b16db28883209fcdaa27c5bbfd827652dbe41e5e4363c",
         arm64_linux:  "0000000000000000000000000000000000000000000000000000000000000000",
         x86_64_linux: "451f65794aa94bc93114489e87eeda365ad8c15cc41c71baf5bb628d01828174"

  on_macos do
    url "https://github.com/yasan-org/toolkit/releases/download/#{version}/toolkit-sample-macos-#{version}.dmg"

    depends_on arch: :arm64

    app "Toolkit.app"

    caveats <<~EOS
      Toolkit is currently ad-hoc signed and has not been notarized by Apple.
      macOS may require approval under System Settings -> Privacy & Security
      before the first launch.
    EOS
  end
  on_linux do
    url "https://github.com/yasan-org/toolkit/releases/download/#{version}/toolkit-sample-linux-#{arch}-#{version}.tar.gz"

    binary "Toolkit/bin/Toolkit", target: "toolkit-sample"
  end

  name "Toolkit"
  desc "Explore the Toolkit libraries for Kotlin Multiplatform"
  homepage "https://github.com/yasan-org/toolkit"

  livecheck do
    url :url
    strategy :github_latest
  end
end
