cask "vh22-top" do
  version "1.3.0"
  sha256 "57836fd0e91b28f276adcbe4ec37f07de215d82b051fca0b9cf00e38789a57d4"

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
