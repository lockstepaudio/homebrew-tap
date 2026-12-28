cask "lockstep" do
  version "1.1"
  sha256 "654a04af2986a18543e367e4671331a6940a0ab016e8c942dfddbe59011dbdd4"

  url "https://updates.lockstepaudio.com/Lockstep-#{version}.dmg"
  name "Lockstep"
  desc "Matches the audio output to each track's sample rate"
  homepage "https://lockstepaudio.com/"

  livecheck do
    url "https://updates.lockstepaudio.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Lockstep.app"

  zap trash: [
    "~/Library/Application Support/Lockstep",
    "~/Library/Caches/com.lockstepaudio.Lockstep",
    "~/Library/Caches/Lockstep",
    "~/Library/HTTPStorages/com.lockstepaudio.Lockstep",
    "~/Library/Preferences/com.lockstepaudio.Lockstep.plist",
  ]
end
