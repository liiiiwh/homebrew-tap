cask "grillforge" do
  version "0.2.35"
  sha256 "0ceafb66b9375b17c4e6322b87afbdf234ddad9c37c08d7b83b8d7c0b44f22e4"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
