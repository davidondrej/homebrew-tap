class Ffturbo < Formula
  desc "Fast video re-encoding and cutting engine for Apple Silicon"
  homepage "https://github.com/davidondrej/ffturbo"
  url "https://github.com/davidondrej/ffturbo/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "2f2683478879bf4289f436d47fcbd6b1aeb7651da4676da2098702157a6d5f66"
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
