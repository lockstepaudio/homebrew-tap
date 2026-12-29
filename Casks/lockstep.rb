cask "lockstep" do
  version "1.2"
  sha256 "08ddb3715653a0e9520cd9743507c296428cc79d35733e96334f2bf4d89063e8"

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
