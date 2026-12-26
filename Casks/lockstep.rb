cask "lockstep" do
  version "1.0"
  sha256 "403562b7be34a30be2edc8a24272cbd9fc9f64157f9cbbc9020011ddb515a65e"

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
