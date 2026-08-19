cask "grillforge" do
  version "0.2.32"
  sha256 "90f70b3e7aa3e7d644f19e4f2c81893c3fe18832cd19b56bb47c46c47e26916f"

  url "https://github.com/liiiiwh/GrillForge/releases/download/v#{version}/GrillForge-v#{version}-macos-universal.zip",
      verified: "github.com/liiiiwh/GrillForge/"
  name "GrillForge"
  desc "Model and SubAgent control plane for coding agents"
  homepage "https://github.com/liiiiwh/GrillForge"

  depends_on macos: :ventura

  app "GrillForge.app"
end
