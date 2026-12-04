cask "vh22-top" do
  version "1.2.0"
  sha256 "bf71c5113ee594dcbee7cd18ffe756e7b243d6f0174a9e6dc98443a6f0459f9a"

  url "https://github.com/aelder/walled-garden-hasher/releases/download/v#{version}/walled-garden-hasher-v#{version}-macos-arm64.tar.gz"
  name "The Walled Garden Hasher"
  desc "VerusHash miner for Apple silicon"
  homepage "https://github.com/aelder/walled-garden-hasher"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "walled-garden-hasher-v#{version}-macos-arm64/vh22-top"

  caveats <<~EOS
    vh22-top is beta software provided without warranty. Mining places the
    CPU under sustained load and increases heat and power use. Read the full
    disclaimer before use:
      https://github.com/aelder/walled-garden-hasher/blob/v#{version}/DISCLAIMER.md
  EOS
end
