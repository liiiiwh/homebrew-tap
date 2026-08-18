cask "grillforge" do
  version "0.2.19"
  sha256 "65f8d40ab8aaf5d3d988ea0dc5ccbfaeb3abe4d655bca9bfa4d925959ec75376"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
