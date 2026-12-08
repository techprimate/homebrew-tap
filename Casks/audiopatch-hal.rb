cask "audiopatch-hal" do
  version "0.0.3"
  sha256 "bb92d726e2cb53704428cff7790767d54a82b7cb65effd7943bb605daf1edead"

  url "https://packages.techprimate.com/audiopatch/downloads/v#{version}/AudioPatch-HAL-Installer.pkg"
  name "AudioPatch HAL Plug-in"
  desc "Virtual microphone driver for AudioPatch"
  homepage "https://github.com/techprimate/AudioPatch"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  pkg "AudioPatch-HAL-Installer.pkg"

  uninstall pkgutil: "^com\\.techprimate\\.AudioPatchHAL\\.pkg$"

  zap :not_required

  caveats do
    reboot
  end
end
