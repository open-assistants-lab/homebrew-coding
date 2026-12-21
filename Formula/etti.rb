# Generated from two reopened exact-source archives; publication requires exact-set approval.
class Etti < Formula
  desc "Experimental coding assistant"
  homepage "https://github.com/open-assistants-lab/homebrew-coding"
  license "MIT"

  depends_on "open-assistants-lab/telemetry/runwatch"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/open-assistants-lab/homebrew-coding/releases/download/v0.1.21/etti-0.1.21-961bc24f1c76-macos-arm64.tar.gz"
    sha256 "e38a86c01c642437b97c35339ef8ac8e5ae5f991b311849cfdabda3ebf8ebe9f"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/open-assistants-lab/homebrew-coding/releases/download/v0.1.21/etti-0.1.21-961bc24f1c76-linux-x86_64-musl.tar.gz"
    sha256 "f0683b346156482277e0596dfbbb65ffd56f288be8d0143ed2653832b76930aa"
  end

  def install
    bin.install "etti"
    doc.install "README.txt", "NOTICE.txt"
  end

  def caveats
    <<~EOS
      Experimental. Run `etti setup PROVIDER` explicitly to store that provider's key; the
      catalogued default is ollama-cloud, but setup is not Ollama-only.
      Setup stores locally in private, unencrypted auth.json; it does not authenticate the key
      or start inference. No Keychain access or automatic migration.
      Telemetry: the Langfuse and ClickStack targets are removed, and a leftover config naming
      either is refused by name. Only local runwatch export remains; it is on by default and
      does nothing unless a local runwatch advertises itself at
      $XDG_DATA_HOME/runwatch/advertise.json or ~/.local/share/runwatch/advertise.json.
      Stores: this release stores in SQLite. A store written by an earlier release (Etti
      0.1.7-0.1.11, DuckDB) is refused as store_format before it opens.
      There is no migration or read-old path, and the store is never deleted or rewritten.
      Start a fresh state directory only deliberately, or restore a pre-cutover backup taken
      before the cut and open that copy with the earlier release that wrote it.
      Tools share your OS user. Cloud coding requires Internet and can incur charges.
      Each project folder selects its own history; plain launches start fresh sessions.
      Keys, configuration and conversation stores are not erased by uninstall.
    EOS
  end

  test do
    ENV["HOME"] = testpath.to_s
    ENV["XDG_CONFIG_HOME"] = (testpath/"config").to_s
    ENV["XDG_DATA_HOME"] = (testpath/"data").to_s
    ENV.delete("OLLAMA_API_KEY")
    ENV.delete("VERIFIED_CLOUD_MODEL_ID")
    ENV.delete("VERIFIED_CONTEXT_WINDOW")
    ENV.delete("OLLAMA_CLOUD_BASE_URL")
    system bin/"etti", "--help"
    system bin/"etti", "doctor"
  end
end
