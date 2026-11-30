# Homebrew cask for the tap magnetite-browser/homebrew-magnetite (Casks/magnetite.rb).
# scripts/release/render-cask.sh fills in the @…@ values for each release.
cask "magnetite" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.0.22"
  sha256 arm:          "9a9e0c223b78bb7ac12ad8a3b848abc377f6570adc410c67dd880694af01b4d8",
         intel:        "900f4b701651a3e79c9a5f71776ad280ebab227530f553f0a28f76cf5e7bcdf9",
         arm64_linux:  "abd3d290e0ccfc6aa5a164fd4e781922c55216eaa3926a6a2e5809ca280c3c72",
         x86_64_linux: "83dad14a1672da0f6796d97f7dd38fabea21674cb175d97d90c2929de276828a"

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
