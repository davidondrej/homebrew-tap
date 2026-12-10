class Ffturbo < Formula
  desc "Fast video re-encoding and cutting engine for Apple Silicon"
  homepage "https://github.com/davidondrej/ffturbo"
  token = ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "")
  url "https://api.github.com/repos/davidondrej/ffturbo/tarball/v0.2.0",
      headers: token.empty? ? [] : ["Authorization: Bearer #{token}"]
  sha256 "f4de768f87acb5af67437cffb64b7bbbc9c8dca1e2620f5b84f39513dd8a4dc0"
  license "MIT"
  head "https://github.com/davidondrej/ffturbo.git", branch: "main"

  depends_on arch: :arm64
  depends_on "ffmpeg"
  depends_on :macos
  depends_on "x264"

  def install
    system "make",
           "CXX=#{ENV.cxx}",
           "FFMPEG_PREFIX=#{formula_opt_prefix("ffmpeg")}",
           "X264_PREFIX=#{formula_opt_prefix("x264")}"
    bin.install "ffturbo"
    pkgshare.install ".agents/skills" => "skills"
  end

  test do
    assert_match "ffturbo #{version}", shell_output("#{bin}/ffturbo --version")
  end
end
