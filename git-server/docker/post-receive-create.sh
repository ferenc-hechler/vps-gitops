#!/bin/sh
# post-receive hook: wird nach einem Push ausgefuehrt.
# $1 = Name des gepushten Referenzen (z.B. refs/heads/main)
set -eu

ref="$1"
branch="${ref#refs/heads/}"

# Nur bei Branch-Pushes (kein Loeschen, kein Tag) reagieren
case "$ref" in
    refs/heads/*) ;;
    *) exit 0 ;;
esac

# Push auf ein geloeschtes Referenz -> nichts zu tun
if [ "$branch" = "(delete)" ]; then
    exit 0
fi

# Bare-Repo ermitteln (Hook laeuft mit cwd = Git_DIR)
git_dir="$(pwd)"

# Auto-erzeugte Repos sind "empty" (kein HEAD/objects): vollstaendig initialisieren,
# damit Checkout und Folge-Pushes funktionieren.
if [ ! -e "$git_dir/HEAD" ]; then
    git --git-dir="$git_dir" init --quiet 2>/dev/null || true
fi

# Falls das Repo einen Working Tree hat (durch frueheren Checkout), darf der
# aktuelle Branch direkt per Push aktualisiert werden.
git --git-dir="$git_dir" config receive.denyCurrentBranch updateInstead 2>/dev/null || true

# Hook-Verzeichnis im Bare-Repo (auf dem PV) sicherstellen und den
# globalen Hook verlinken, damit er auch nach Pod-Neustarts greift.
ln -sf /usr/local/share/git-hooks/post-receive "$git_dir/hooks/post-receive" 2>/dev/null || true

# Aktiven Branch auschecken, damit das Repo nach dem Push einen Working Tree hat
export GIT_WORK_TREE="$git_dir"
git --git-dir="$git_dir" checkout -f "$branch" || {
    echo "WARNUNG: Checkout von '$branch' fehlgeschlagen" >&2
}

echo "post-receive: Repository auf Branch '$branch' aktualisiert."