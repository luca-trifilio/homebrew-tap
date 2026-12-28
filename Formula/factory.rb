# The source is private: Homebrew clones it with the Git credentials already on the machine.
# This file names the repository and a commit, and carries no code, token or download URL.
class Factory < Formula
  desc "Local delivery runtime"
  homepage "https://github.com/luca-trifilio/factory"
  url "https://github.com/luca-trifilio/factory.git",
      using:    :git,
      tag:      "v0.7.2",
      revision: "eebe1cde500a803ed53c69867a75c9dc04322afe"
  license :cannot_represent

  depends_on "uv" => :build
  depends_on arch: :arm64
  depends_on :macos

  def install
    system "packaging/build.sh", libexec
    inreplace "packaging/factory", "@PAYLOAD@", libexec
    bin.install "packaging/factory"
  end

  def caveats
    <<~EOS
      State and installed releases live in ~/.local/share/software-factory and survive an uninstall.
      An upgrade takes effect at the next command, once no delivery depends on the old release.
    EOS
  end

  test do
    ENV["FACTORY_HOME"] = testpath/"state"
    assert_match version.to_s, shell_output("#{bin}/factory --version")
  end
end
