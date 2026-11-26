cask "kubehack" do
  version "1.0.8"
  sha256 "bb62e0008d8480a960c0fe6b7538190cd854ab84c6282b1edb37f3b266fe09ef"

  url "https://github.com/Thadchet/kubehack/releases/download/v#{version}/kubehack-macos.zip"
  name "Kubehack"
  desc "Kubernetes desktop app"
  homepage "https://github.com/Thadchet/kubehack"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "kubehack.app"

  # The app isn't notarized, so macOS would refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/kubehack.app"],
        writable_paths: ["{{appdir}}/kubehack.app"]
  end

  zap trash: "~/Library/Application Support/kubehack"
end
