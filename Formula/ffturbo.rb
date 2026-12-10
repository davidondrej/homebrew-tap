class Ffturbo < Formula
  desc "Fast video re-encoding and cutting engine for Apple Silicon"
  homepage "https://github.com/davidondrej/ffturbo"
  url "https://api.github.com/repos/davidondrej/ffturbo/tarball/v0.2.0",
      headers: ENV["HOMEBREW_GITHUB_API_TOKEN"].to_s.empty? ? [] : ["Authorization: Bearer #{ENV["HOMEBREW_GITHUB_API_TOKEN"]}"]
  version "0.2.0"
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
           "FFMPEG_PREFIX=#{Formula["ffmpeg"].opt_prefix}",
           "X264_PREFIX=#{Formula["x264"].opt_prefix}"
    bin.install "ffturbo"
    pkgshare.install ".agents/skills" => "skills"
  end

  test do
    assert_match "ffturbo #{version}", shell_output("#{bin}/ffturbo --version")
  end
end
