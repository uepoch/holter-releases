cask "holter" do
  version "0.9.0"
  sha256 "e10c8610ee7e290ca2fd1ba5ba5616be337a3e317c7f79200b959e0d02de6581"

  url "https://github.com/uepoch/holter-releases/releases/download/v#{version}/holter-#{version}-macos.tar.gz"
  name "Holter"
  desc "Performance monitor that remembers what the machine did"
  homepage "https://github.com/uepoch/holter-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Holter.app"

  # The recorder runs as root and outside the app, so it has to go by itself. Homebrew also runs this
  # when it upgrades or reinstalls, where the recorder has to stay: the new app updates it.
  uninstall quit:   "io.github.uepoch.holter",
            script: {
              executable: "/bin/sh",
              args:       ["-c", <<~SH],
                case "$(/bin/ps -ww -o command= -p "$PPID")" in
                  *"/brew.rb uninstall "*|*"/brew.rb remove "*|*"/brew.rb rm "*) ;;
                  *) exit 0 ;;
                esac
                holter="/Library/Application Support/Holter/holter"
                [ -x "$holter" ] || exit 0
                echo "Turning off the recorder, which needs an administrator's password"
                exec /usr/bin/sudo "$holter" service remove
              SH
            }

  # ~/.config/holter stays, because it can hold keys.
  zap delete: [
        "/etc/holter",
        "/var/lib/holter",
      ],
      trash:  [
        "~/.local/state/holter",
        "~/.local/state/holter-ui",
        "~/Library/Preferences/io.github.uepoch.holter.bar.plist",
        "~/Library/Preferences/io.github.uepoch.holter.plist",
        "~/Library/Saved Application State/io.github.uepoch.holter.savedState",
      ]

  caveats <<~EOS
    Holter isn't registered with Apple, so macOS blocks it the first time. Open it once, then
    allow it under System Settings, Privacy & Security, "Open Anyway".

    It records in the background only after you turn that on in the app. Uninstalling turns it
    off and keeps the history in /var/lib/holter, which --zap deletes too.
  EOS
end
