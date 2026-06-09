class Kcmt < Formula
  desc "Rust CLI for generating conventional commits"
  homepage "https://github.com/djh00t/kcmt"
  version "0.3.2"
  url "https://github.com/djh00t/kcmt/archive/refs/tags/v#{version}.tar.gz"
  sha256 "547ae41059b55697a67ef21aa4808f2de8c8891d396793540caff3977c1823e2"
  license "MIT"

  depends_on "rust" => :build

  def install
    system(
      "cargo", "build", "--locked", "--release",
      "--manifest-path", "rust/Cargo.toml", "-p", "kcmt-cli"
    )
    bin.install "rust/target/release/kcmt"
    bin.install "rust/target/release/commit"
    bin.install "rust/target/release/kc"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/kcmt --help")
  end
end
