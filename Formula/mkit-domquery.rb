class MkitDomquery < Formula
  desc "Modular CLI toolkit for domain availability, RDAP/WHOIS, DNS security & SSL audits"
  homepage "https://domquery.de"
  url "https://github.com/Only4Demo/MKIT-DomQuery/archive/refs/tags/v4.26.0.tar.gz"
  sha256 "d13bec42af6c4fd7b4c54fb2d99ca8fd77bd461dc5fe78414c9d2b39edce3d8f"
  license "MIT"
  version "4.26.0"

  depends_on "python@3"

  def install
    prefix.install "domquery.zsh", "domquery_linux.bash", "domq-aliases.sh", "domq_engine.py", "install.sh", "README.md", "LICENSE"
    (bin/"domquery-setup").write <<~EOS
      #!/usr/bin/env bash
      exec bash "#{prefix}/install.sh" "$@"
    EOS
  end

  def caveats
    <<~EOS
      Run once to register the 31 domq-* functions in your shell (~/.zshrc or ~/.bashrc):
        domquery-setup
    EOS
  end

  test do
    assert_match "4.26.0", File.read("#{prefix}/domquery.zsh")
  end
end
