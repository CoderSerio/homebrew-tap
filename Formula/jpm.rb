class Jpm < Formula
  desc "Manage Java and Spring Boot projects from the terminal"
  homepage "https://github.com/CoderSerio/java-npm"
  url "https://github.com/CoderSerio/java-npm/releases/download/v0.1.0-beta.1/jpm-0.1.0-beta.1-homebrew.tar.gz"
  version "0.1.0-beta.1"
  sha256 "265bfc5ad0391d41182ca4e7aacd8a3162bcbfc6bc5d4ddbf68d35cb2c4b7230"
  license "MIT"

  depends_on "node@22"

  def install
    libexec.install Dir["*"]
    (bin/"jpm").write_env_script libexec/"bin/jpm.js", PATH: "#{Formula["node@22"].opt_bin}:$PATH"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/jpm --version").strip
    assert_match "jpm create", shell_output("#{bin}/jpm --help")
  end
end
