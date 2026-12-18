class Specruntime < Formula
  desc "Local single-binary OpenAPI specification runtime"
  homepage "https://github.com/dukewilliamsx/specruntime"
  version "1.0.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/dukewilliamsx/specruntime/releases/download/v1.0.0/specruntime_darwin_arm64.tar.gz"
      sha256 "954b5be8033c13bd783a78e2d58d722320e3660abb324d94a75e8a0ad255d9f8"
    end
    on_intel do
      url "https://github.com/dukewilliamsx/specruntime/releases/download/v1.0.0/specruntime_darwin_amd64.tar.gz"
      sha256 "91eca2006cf7727937ed61a0681e725b28f364f2ea0a0db4f3859b02e558b128"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dukewilliamsx/specruntime/releases/download/v1.0.0/specruntime_linux_arm64.tar.gz"
      sha256 "4914b07773a0e61bcfda46bb48a96931192ec0e33c8dd0a67828fedcdb9b4c5e"
    end
    on_intel do
      url "https://github.com/dukewilliamsx/specruntime/releases/download/v1.0.0/specruntime_linux_amd64.tar.gz"
      sha256 "3ce6687a974fe425f854cf457e0fd2951fc6028403c8306408b8e71ec88d4c23"
    end
  end

  def install
    bin.install "specruntime"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/specruntime version")
  end
end
