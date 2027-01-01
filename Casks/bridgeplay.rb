cask "bridgeplay" do
  version :latest
  sha256 :no_check

  url "https://github.com/raymondchins/Bridgeplay/releases/latest/download/Bridgeplay.dmg"
  name "Bridgeplay"
  desc "Run Windows Steam games on Apple Silicon Macs"
  homepage "https://bridgeplay.dev/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Bridgeplay.app"

  uninstall_preflight do
    system_command "#{appdir}/Bridgeplay.app/Contents/MacOS/BridgeplayApp",
                   args: ["--remove-everything", "--yes"]
  end

  caveats do
    "Uninstalling Bridgeplay restores the shared Steam app for every macOS account. " \
      "Game prefixes and saves are kept."
  end
end
