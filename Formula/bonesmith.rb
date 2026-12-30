# Each release: new tag in url, new sha256 of that file.
class Bonesmith < Formula
  desc "Skills for making games with a coding agent and the Bones engine"
  homepage "https://github.com/konradkjems/bonesmith"
  url "https://github.com/konradkjems/bonesmith/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "2a0757344962d47404f227c1a5bd39d33e72fe4f1a5349ad7aeb3501e5350524"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "bin", "skills", "package.json"
    chmod 0755, libexec/"bin/install.mjs"
    bin.install_symlink libexec/"bin/install.mjs" => "bonesmith"
  end

  test do
    system bin/"bonesmith"
    assert_path_exists testpath/".claude/skills/studio/SKILL.md"
  end
end
