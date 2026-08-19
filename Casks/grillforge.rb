cask "grillforge" do
  version "0.2.26"
  sha256 "b685a54c1a0fcdacd7191af5a30b209a080ca6e7bb636d9079517689d7d3d3c5"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
