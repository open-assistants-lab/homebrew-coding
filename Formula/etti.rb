# Generated from two reopened exact-source archives; publication requires exact-set approval.
class Etti < Formula
  desc "Experimental coding assistant"
  homepage "https://github.com/open-assistants-lab/homebrew-coding"
  license "MIT"
  revision 1

  depends_on "open-assistants-lab/telemetry/tracebook"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/open-assistants-lab/homebrew-coding/releases/download/v0.1.25/etti-0.1.25-86bc2b6abef7-macos-arm64.tar.gz"
    sha256 "dd65bbcf5b1ea6fcd682e2eb0b60c87f74b08019ac682d824c836a4af30d2d15"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/open-assistants-lab/homebrew-coding/releases/download/v0.1.25/etti-0.1.25-86bc2b6abef7-linux-x86_64-musl.tar.gz"
    sha256 "c330161fb8560ad4a29976c56e73bd96b54a611f81c210429b7c3396b479119b"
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
      either is refused by name. Only the local diagnostics export remains; it is on by default
      and does nothing unless a local advertisement is accepted. Etti reads
      $XDG_DATA_HOME/tracebook/advertise.json or ~/.local/share/tracebook/advertise.json (schema
      tracebook.advertise.v1, header x-tracebook-token) first, and falls back to the legacy
      $XDG_DATA_HOME/runwatch/advertise.json or ~/.local/share/runwatch/advertise.json (schema
      runwatch.advertise.v1, header x-runwatch-token) only when no tracebook advertisement is
      accepted. Each file must pass the same owner-only, single-link, schema and self-consistency
      checks; a file that fails is ignored silently. This formula depends on the tracebook package.
      Usage ping: off by default; `etti usage on` enables an opt-in anonymous daily ping that
      sends only schema, install id, version, os, arch and date.
      Stores: this release stores in SQLite. A store written by an earlier release (Etti
      0.1.7-0.1.11, DuckDB) is refused as store_format before it opens.
      There is no migration or read-old path, and the store is never deleted or rewritten.
      Start a fresh state directory only deliberately, or restore a pre-cutover backup taken
      before the cut and open that copy with the earlier release that wrote it.
      Tools share your OS user. Cloud coding requires Internet and can incur charges.
      Each project folder selects its own history; launches start fresh sessions, except after a crash.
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
