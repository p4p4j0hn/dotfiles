# dotfiles

Ansible playbook to set up my laptop (defiant, Ubuntu): general
development, Debian/Ubuntu packaging for local builds and Launchpad,
and dotfiles. Replaces the old vcsh/myrepos setup, whose branches
remain in this repo for reference.

## Roles

- `base` - apt cache, common CLI tools, build-essential
- `packaging` - devscripts, debhelper, lintian, sbuild (unshare backend),
  ubuntu-dev-tools, dput-ng; `~/.sbuildrc`,
  DEBFULLNAME/DEBEMAIL; builds run in sbuild's unshare backend,
  which creates isolated chroots on demand with mmdebstrap
- `desktop` - Firefox, GNOME Tweaks, snaps (Workshop, LXD, Snapcraft,
  gh and just with classic confinement)
- `workarounds` - machine-specific fixes, currently the
  kernel-snap-ubuntu-modules check for LP #2166502
- `dotfiles` - home-manager translation: bash (history, aliases, gsc,
  atuin/eza/zoxide/direnv), git with GPG signing, gpg.conf/scdaemon,
  gh, lazygit, ghostty, WirePlumber WD19 dock rules, CLI tools

## Bootstrap

On a fresh Ubuntu install:

    curl -fsSL https://raw.githubusercontent.com/p4p4j0hn/dotfiles/main/bootstrap.sh | sh

That installs git, curl, and python3-venv from apt, just from snap,
clones this repo to `~/src/dotfiles`, and runs `just setup` and
`just apply`. Re-running it pulls and re-applies.

## Usage

Ansible runs from a project-local venv; galaxy roles and collections
install into the project, not the home directory. Local roles and
collections in `roles/` and `collections/` take precedence over galaxy
content in `galaxy_roles/` and `galaxy_collections/`.

    just setup   # create .venv, install ansible and galaxy content
    just check   # dry run with diffs
    just apply   # apply the playbook

Build a package in a clean chroot for a given series:

    sbuild -d stonking

Identity and Launchpad settings live in `group_vars/all.yml`;
required packages and snaps are declared in
`host_vars/localhost.yml`.

## Signing

Package signing uses the GPG key for the email in `group_vars/all.yml`.
Import or generate it manually; keys are not managed by this playbook.
For Launchpad, the key must be uploaded to Launchpad and the SSH key
registered there for `dput` uploads.

## Not yet carried over

Mail (neomutt/isync/msmtp/notmuch) and audio (ardour, guitarix)
setups from the old vcsh branches will be reworked later. nvim and
tmux configs still live on their vcsh branches.

## Home-manager translation notes

Translated from `home-manager/john/{cli,desktop,dev,defiant}.nix` in
schmidthaus. Not translated, by design or because there is no apt
equivalent:

- sops secrets and the wrappers that consume them (gitea-mcp,
  opentofu-with-secrets, agent SSH key)
- opencode-nix and hermes-agent
- COSMIC GTK theme sync and GCR prompter theme (GNOME on defiant now)
- guitarix session service
- Packages to install manually or via snap: prismlauncher,
  nextcloud-talk-desktop, sparrow, vw-pass-sync, yubikey-touch-detector,
  beeper (own snap), reaper
- Chromium uBlock Origin extension: install from the web store, or via
  managed policy JSON if you want it enforced
- atuin daemon: enable with `systemctl --user enable --now atuin` if
  you want the daemon; shell integration works without it

No flatpak, kleopatra, or qtpass, per John Dec 28, 2026.
