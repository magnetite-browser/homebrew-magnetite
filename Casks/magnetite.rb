# Homebrew cask for the tap magnetite-browser/homebrew-magnetite (Casks/magnetite.rb).
# scripts/release/render-cask.sh fills in the @…@ values for each release.
cask "magnetite" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.0.25"
  sha256 arm:          "1c280aa7b8e2c5e1df277a2ac4667a9043903707edac0dfe7bafcb205c118768",
         intel:        "befc8df697bd8fd4eea6142bab6514ccc93d77ffc9bd9e6f27c891cf0be5f0e4",
         arm64_linux:  "7fc1b91469731a85c940dd16e328ae6041ad45e88ea9df85a4fbaeca8c127523",
         x86_64_linux: "e1b6b54f2324a99726e255b3a91b08d30915d8278e2149b3845243ea650ec272"

  on_macos do
    url "https://github.com/magnetite-browser/magnetite/releases/download/v#{version}/Magnetite-#{version}-macos-#{arch}.zip"

    depends_on macos: :ventura

    app "Magnetite.app"

    zap trash: [
      "~/Library/Application Support/Magnetite",
      "~/Library/Caches/Magnetite",
      "~/Library/Caches/org.magnetitebrowser.magnetite",
      "~/Library/Preferences/org.magnetitebrowser.magnetite.plist",
      "~/Library/Saved Application State/org.magnetitebrowser.magnetite.savedState",
    ]
  end
  on_linux do
    url "https://github.com/magnetite-browser/magnetite/releases/download/v#{version}/magnetite-#{version}-linux-#{arch}.AppImage"

    # Goes to ~/Applications with a launcher entry from the image's
    # magnetite.desktop. No version in the name: Magnetite's own update
    # replaces the file in place.
    app_image "magnetite-#{version}-linux-#{arch}.AppImage", target: "Magnetite.AppImage"

    zap trash: "~/.local/share/magnetite"
  end

  name "Magnetite"
  desc "Web browser with sidebar tabs, spaces and a command bar"
  homepage "https://magnetitebrowser.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself; brew upgrade leaves it alone.
  auto_updates true
end
