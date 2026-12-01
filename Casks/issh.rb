cask "issh" do
  version :latest
  sha256 :no_check

  url "https://r2.issh.pro/issh-latest.dmg"
  name "issh"
  desc "Native SSH client with SFTP, remote desktop, port forwarding and S3 storage"
  homepage "https://issh.pro/"

  depends_on macos: ">= :sonoma"

  app "issh.app"

  zap trash: [
    "~/Library/Application Support/issh",
    "~/Library/Caches/pro.issh.mac",
    "~/Library/Preferences/pro.issh.mac.plist",
  ]
end
