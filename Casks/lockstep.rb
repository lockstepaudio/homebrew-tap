cask "lockstep" do
  version "1.2.1"
  sha256 "a536e592b1a59eb35f46c10630a992bd21a884b497f34c3af326662d70941f2f"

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
