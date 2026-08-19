cask "grillforge" do
  version "0.2.27"
  sha256 "ec8202ec16750e2ba03e3d4d7baeb324b6ad54e3c47d9ca650379251d9207dfd"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
