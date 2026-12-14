# Owl releases

Signed builds of Owl, a Start/Stop button on ClickUp tasks that runs a
Toggl Track timer. Latest: **0.32.1**.

## Install on a Linux computer

    curl -fsSLO https://jairanpo.github.io/owl-releases/install.sh
    less install.sh    # read it first
    bash install.sh

- **Firefox:** opens `firefox/owl.xpi` (signed by Mozilla); press **Add**.
  Until Mozilla has signed a release, there is none; run it again later.
- **Chrome:** writes a policy at `/etc/opt/chrome/policies/managed/owl.json`
  (Chrome on Linux installs extensions from outside its store only that
  way); restart Chrome.

Both update themselves from here when a new version is released.

Then in Owl's options: **Integrations → Google → Sign in with Google**,
restore your setup from Drive, and paste the Toggl and ClickUp tokens.

Files: `firefox/updates.json` and `chrome/updates.xml` are what the
browsers read to update; Chrome's id is `mobihlbhaggecemmbiceogodiblcodkh`.
