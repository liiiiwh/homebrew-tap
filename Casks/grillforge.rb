cask "grillforge" do
  version "0.2.22"
  sha256 "595ee77a006d4a30ba50ede6fa79eeee29367fbf4721222058266af9d407c8e7"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
