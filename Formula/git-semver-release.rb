class GitSemverRelease < Formula
  desc "Semantic versioning tool for Git using conventional commits"
  homepage "https://github.com/michalstutzmann/git-semver-release"
  url "https://github.com/michalstutzmann/git-semver-release/releases/download/v3.1.0/git-semver-release"
  sha256 "f90860dd2b33161548979f26b9c3da58b158369b8d9d581476434ba1ab6f7ac8"
  license "Apache-2.0"

  depends_on "git"

  def install
    bin.install "git-semver-release"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/git-semver-release --version").strip
    assert_match "not a Git repository", shell_output("#{bin}/git-semver-release version 2>&1", 4)
  end
end
