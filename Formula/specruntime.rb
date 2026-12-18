class Specruntime < Formula
  desc "Stateful OpenAPI mock server in a single binary"
  homepage "https://github.com/dukewilliamsx/specruntime"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/dukewilliamsx/specruntime/releases/download/v0.1.0/specruntime_darwin_arm64.tar.gz"
      sha256 "864dc8afdba4ccffb95439754cbe97a07858eecc13ea4104e751a8eaa1a945a9"
    end
    on_intel do
      url "https://github.com/dukewilliamsx/specruntime/releases/download/v0.1.0/specruntime_darwin_amd64.tar.gz"
      sha256 "265b28f333b29c7b9fde33d7a6c07c0ee516f8a72fd97a4fc1115fe4cfef74d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dukewilliamsx/specruntime/releases/download/v0.1.0/specruntime_linux_arm64.tar.gz"
      sha256 "a46418a386279007edcdee59f71af49637c193ca43f43898ac7fdf1826690b2a"
    end
    on_intel do
      url "https://github.com/dukewilliamsx/specruntime/releases/download/v0.1.0/specruntime_linux_amd64.tar.gz"
      sha256 "3f730bd53b1fe5d095adac769321021c506ee37241f5ae81043a2c01d1068d0d"
    end
  end

  def install
    bin.install "specruntime"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specruntime version")
  end
end
