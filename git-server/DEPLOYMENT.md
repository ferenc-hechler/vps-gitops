# manually create secret

```bash
kubectl create namespace hegit  # falls noch nicht vorhanden

htpasswd -c .htpasswd git
kubectl -n hegit create secret generic git-htpasswd \
  --from-file=.htpasswd=.htpasswd
rm .htpasswd
```

# chat

Microsoft Windows [Version 10.0.26300.10251]
(c) Microsoft Corporation. Alle Rechte vorbehalten.

C:\Users\micro>ollama list
NAME                                           ID              SIZE      MODIFIED
mistral5-nano-95b-a7b-16k-ctx:latest           1efe868d2a44    53 GB     41 hours ago
mistral5-nano-95b-a7b-64k-ctx:latest           ddf780157d8f    53 GB     41 hours ago
mistral-5-nano:95b-a7b                         2b1be44154eb    53 GB     42 hours ago
bottlecapai_qwen4-iq1-s-512k-ctx:latest        c1f4e8b65ed8    22 GB     2 days ago
bottlecapai_qwen4-iq1-s-1m-ctx:latest          2731e82759ce    22 GB     2 days ago
bottlecapai/thinkingcap-qwen4:35b-a3b-iq1_S    5ebcd14e7da0    22 GB     2 days ago
qwen3-coder-30b-64k-ctx:latest                 63eecd4d797b    18 GB     2 days ago
qwen3-coder-30b-128k-ctx:latest                c84bc44ab71f    18 GB     2 days ago
qwen3-coder-30b-256k-ctx:latest                75c845d47dc1    18 GB     2 days ago
qwen3-coder:30b                                06c1097efce0    18 GB     2 days ago
qwen38-27b-mtp:latest                          6ac8a4dda98f    17 GB     7 days ago
qwen38-27b-128k-ctx:latest                     6ac8a4dda98f    17 GB     7 days ago
qwen38-27b-256k-ctx:latest                     aa9cbf42243f    17 GB     7 days ago
qwen3.8:27b                                    aaee06c39dcf    17 GB     7 days ago
smtek/Qwen4-35B-A3B:150k                       8da84a53dfd4    32 GB     8 days ago
batiai_qwen4-iq3-512k-ctx:latest               82146447e40d    25 GB     8 days ago
batiai_qwen4-iq3-256k-ctx:latest               9b554f53d8bc    25 GB     8 days ago
batiai_qwen4-iq3-1m-ctx:latest                 022f59a388a4    25 GB     8 days ago
smtek_qwen4-160k-ctx:latest                    c3f1e3d1e451    32 GB     9 days ago
smtek/Qwen4-35B-A3B:IQ4_XS                     9eb34152d751    32 GB     9 days ago
qwen4-1m-ctx:latest                            ddbe60b0def3    36 GB     9 days ago
qwen4-256k-ctx:latest                          19bee808d610    36 GB     9 days ago
batiai/qwen4-35b:iq3                           65f20f299921    25 GB     9 days ago
qwen4:35b-a3b                                  2590105c1e3f    36 GB     9 days ago
gemma4-26b-256k-ctx:latest                     0c73d469919e    18 GB     9 days ago
nomic-embed-text:latest                        0a109f422b47    274 MB    11 days ago
gemma3:270m                                    e7d36fb2c3b3    291 MB    3 weeks ago
gemma4:26b                                     001e5dafc3c7    18 GB     3 weeks ago

C:\Users\micro>ollama run mistral5-nano-95b-a7b-64k-ctx
>>> write a java hello-world program
Thinking...
I need respond to user request write java hello-world program. Should be concise but enough. Should probably have code block with class HelloWorld main
method, print. Could include run instructions optionally. Should have no identity etc. Make sure Java syntax. I can say:

```java
public class HelloWorld {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
    }
}
```

Save as HelloWorld.java, compile/run:
```
javac HelloWorld.java
java HelloWorld
```
That's all. Could just code. Should consider public class filename. Good. No need extra. I have huge token budget but simple. Respond only.
...done thinking.

```java
public class HelloWorld {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
    }
}
```

Save it as `HelloWorld.java`, then compile and run:

```bash
javac HelloWorld.java
java HelloWorld
```

>>> /clear
Cleared session context
>>> Ich möchte einen GIT Server auf meinem eigenen VPS mit ArgoCD installieren. Welche Möglichkeiten habe ich?
Thinking...
I need respond in German to user: "Ich möchte einen GIT Server auf meinem eigenen VPS mit ArgoCD installieren. Welche Möglichkeiten habe ich?" Should
interpret: wants install a Git server on own VPS with ArgoCD. Wants options. Should clarify perhaps User wants Git server managed/deployed via ArgoCD?
Could be "GIT Server" typo. Should provide possibilities: self-hosted Git services (Gitea, Forgejo, GitLab CE, Gogs, Gitea etc), native git over SSH
with bare repos, possibly git daemon, ArgoCD itself needs Git source and can be configured to point to existing external Git repo. Should discuss
architecture: VPS running Git server vs ArgoCD deployed on same VPS via Kubernetes/k3s or standalone? Argo CD typically runs in Kubernetes, not
directly on VPS unless k3s/K8s. Should explain options and recommend. Should include options for ArgoCD deployment: k3s on VPS, existing K8s cluster
remote, Argo CD standalone? Argo CD requires Kubernetes API, so can't just install on plain VPS without K8s. Could use Git server in Docker on VPS and
ArgoCD in k3s on same or separate. Should mention Git server itself can be deployed via Docker Compose, not ArgoCD because chicken-and-egg
bootstrapping. Use Argo CD app-of-apps after initial repo. Could install Gitea/Forgejo, GitLab (heavy), Gogs, cgit? Also source control options:
Gitea/Forgejo lightweight, GitLab full features, Gogs lightweight, Gitea? Perhaps "Git Server" could refer to Git server software like Gitea, GitLab,
Gogs. Should include SSH-only option and possibly "Git over HTTP" with nginx. Should security: backups, repo data, TLS, auth, 2FA, SSH keys, network
exposure, resource requirements, migrations. ArgoCD use cases: sync manifests/app configs, not necessarily manage Git server itself; avoid storing
secrets in Git (SOPS/Sealed Secrets). Should have initial bootstrap: install Git server manually via Docker Compose, create admin/repo, install k3s,
install ArgoCD CLI/manifests against initial Git repo, then let ArgoCD manage cluster apps. Could manage Forgejo itself with Argo CD after bootstrap
but not ideal. Could use Argo CD to manage k3s? Argo CD can't install Kubernetes; need k3s etc separately. Could use Flux? Not needed.

Question asks possibilities, likely wants overview. I can respond structured with options and recommendation. Perhaps ask at end about existing
Kubernetes and desired scale to give concrete setup. Should be accurate with current facts but no need latest. I should avoid too much detail? German
response.

I'll think possible interpretations:
1. User wants to install a Git server on VPS and use Argo CD to deploy it? User might be asking "Welche Möglichkeiten habe ich?" expecting choices like
Gitea, GitLab, Gogs, Git server via SSH. Should explain Argo CD relationship.
2. User wants ArgoCD itself installed on own VPS. User might conflate Git server and ArgoCD. I should clarify: Argo CD is a Kubernetes CD controller,
not a Git server; it needs Git repos as source and Kubernetes cluster as target. A VPS alone isn't enough. You can run k3s on VPS.
3. Could run everything on one VPS: k3s + Forgejo/Gitea + Argo CD, all in Docker? Argo CD requires K8s; Forgejo can run in Docker outside or inside
k3s. Should persistent volumes. For production, separate or at least data backups. Could run Git server in Docker Compose and Argo CD in k3s. Or both
in k3s.
4. Could use external managed Git (GitHub/GitLab.com) and self-host only Argo CD. But user wants own server; mention as alternative if goal is just
GitOps: keep Git repo external and only host Argo CD. Yet if requirement own VPS, not.
5. Could use "git server via SSH + bare repos" for maximum lightweight, but no web UI, user management; Argo CD can use SSH for repo access (need
known_hosts/credentials, deploy keys). But for private repos and branching/PR, not convenient. Could use "git daemon" but unauthenticated git:// and
not recommended. Avoid suggesting insecure. cgit is web frontend requiring backend; not full git hosting. Could list "Gitea/Forgejo", "GitLab CE/EE",
"Gogs", "pure SSH". Perhaps "Codeberg?" no.
6. Argo CD deployment options:
   - k3s single-node on VPS (simplest self-hosted full stack).
   - existing Kubernetes cluster (best if already have one).
   - managed Kubernetes (Hetzner/Akamai/etc) with Git server on VPS (more ops but robust).
   - perhaps "Argo CD in k3s + Forgejo in Docker" recommended.
7. Could use "Git server as part of Argo CD application" after initial bootstrap, but avoid self-management; not necessary.
8. Suggested setup:
   - VPS with Docker Compose: Forgejo (lightweight active fork of Gitea) + Caddy/Nginx reverse proxy + Postgres/SQLite? Forgejo supports SQLite for
small installs, Postgres for more. Persistent volumes, backups.
   - k3s on same VPS (or separate cluster) + Argo CD.
   - initial Git repo with cluster manifests, bootstrap Argo CD via kubectl apply, then configure repository and let Argo CD sync apps.
   - TLS via Caddy, SSH keys, backups.
   - If single-node, availability risk; use separate VPS or managed K8s for HA.
Perhaps mention resource estimates: Forgejo modest (1-2 vCPU, 1-2 GB RAM), GitLab much heavier (4+ vCPU, 8+ GB RAM often recommended). Avoid exact if
not necessary but helpful. Argo CD + k3s need resources. Could provide table with options, suitability, pros/cons.
9. Should not execute commands unless asked. Could include minimal commands? User only asks possibilities. Better no commands, perhaps concise
architecture diagram.
10. Respond in German. Start: "Ja – wichtig ist die Trennung: ...". Then table and recommended options. End with clarifying questions: "Hast du bereits
Kubernetes? Soll Git und Argo CD auf demselben VPS laufen, und wie viele Nutzer/Repos?" This helps tailor.
11. Should avoid identity mention. No safety issues.
12. Could explain "ArgoCD" capitalization Argo CD.
13. Potential nuance: Argo CD can be installed in any Kubernetes cluster, and can manage resources on remote clusters. It doesn't have to be on same
cluster as workloads. It needs access to Kubernetes API. Good.
14. Git server options:
   - Forgejo: lightweight, community fork of Gitea, web UI, users, repos, PRs, issues, actions perhaps. Good default.
   - Gitea: similar lightweight, alternative.
   - GitLab CE: full DevOps suite, heavy; self-managed, upgrades/backups.
   - Gogs: very light, minimal features; less recommended for new production setup? Could say for very small setups.
   - SSH-only bare repos: simple, robust, scripts; no web UI/PRs; Argo CD repo access via SSH.
   - Perhaps "Gitea/Forgejo + Drone/Woodpecker/Act_Runner" not needed.
   - "Git server with cgit/gitweb" only web viewing, not full hosting. Could omit.
15. Argo CD integration:
   - Argo CD pulls manifests from Git repo and syncs to cluster.
   - Git server is source of truth; Argo CD doesn't replace it.
   - Can use same VPS but separate failure domains ideally.
16. Recommended setups:
   A. Small/private: one VPS, Docker Compose Forgejo, k3s, Argo CD; persistent storage/backups. Simple but single point of failure.
   B. More robust: Forgejo on VPS (Docker), Argo CD on existing/managed K8s; separate backups. Better separation.
   C. Minimal: existing K8s + external/managed Git; Argo CD only. If own Git mandatory, not this.
   D. SSH only: lightweight but less convenient.
17. Bootstrap note: install Git server and k3s manually first; Argo CD can then manage apps, not bootstrap itself. Use initial repo and App of Apps.
This is valuable.
18. Security/operations: automated backups of repositories and DB, TLS, 2FA, SSH keys, updates. Could mention secrets encryption.
19. Perhaps user expects "Möglichkeiten" as in ways to install Git server with ArgoCD: Docker, Kubernetes, bare metal, etc. I can combine both
dimensions to avoid misunderstanding.

I'll formulate with heading "Zuerst: Argo CD und Git Server sind zwei verschiedene Dinge". Then table. Then typical architectures. Then recommendation
and questions. Keep around 600-800 words? Perhaps 450-600 German words. I can be concise 500. Perhaps 350-500. I'll draft:

"Argo CD ist kein Git-Server, sondern ein Kubernetes-Controller. Du brauchst also:
- einen Git-Server/Repositories,
- einen Kubernetes-Cluster (z.B. k3s auf dem VPS oder ein bestehender Cluster),
- Argo CD in diesem Cluster."

Options table:
Forgejo/Gitea: lightweight web Git hosting; recommended.
GitLab CE: full suite, heavy.
Gogs: very light, basic.
SSH bare repos: minimal, CLI, no UI/PR.
Perhaps "nur Git über SSH" not full server.

Architectures:
1. All on one VPS: k3s + Argo CD + Forgejo in Docker/K8s. Pros simple, cons single point failure/resources.
2. Git on VPS, Argo CD on existing/managed K8s: cleaner separation; recommended if cluster exists.
3. Git external, Argo CD on VPS: if goal GitOps, but doesn't meet own Git server.
Could also "Forgejo itself managed by Argo CD after bootstrap" but not necessary.

"Meine Empfehlung für den eigenen VPS: Forgejo (oder Gitea) per Docker Compose, k3s + Argo CD; Daten in Volumes, Caddy/Nginx TLS, Backups. Zuerst
manuell installieren, dann Argo CD gegen ein Initial-Repo konfigurieren und später App-of-Apps. Bei produktivem Einsatz lieber Git und K8s auf
getrennten Systemen oder zumindest Backups/Redundanz."

"Was du vorab klären solltest: Vorhandenes Kubernetes? Mehrere Nutzer/Teams? Ein VPS oder mehrere?" End.

Should be careful recommending both on same VPS if user wants simple; fine. Could say "Für ein kleines privates Setup" not production. For production,
separate.

Perhaps include "Argo CD allein auf einem VPS ohne Kubernetes lässt sich nicht sinnvoll betreiben." This is key.

No need to offer to write installation guide? Could say "Wenn du mir sagst..., kann ich dir eine konkrete Installation mit Docker Compose/k3s
skizzieren." Good.

I'll produce in German with clear bullets.
...done thinking.

Wichtig ist die Trennung: **Argo CD ist kein Git-Server**, sondern ein Kubernetes-Controller, der Anwendungen anhand von Git-Repositories
synchronisiert. Du brauchst daher:

1. einen Git-Server beziehungsweise Git-Repositories,
2. einen Kubernetes-Cluster, beispielsweise **k3s auf deinem VPS** oder einen bestehenden Cluster,
3. Argo CD innerhalb dieses Clusters.

### Möglichkeiten für den Git-Server

| Lösung | Eignung | Vor- und Nachteile |
|---|---|---|
| **Forgejo** | Sehr gute Standardwahl | Leicht, Web-Oberfläche, Benutzer, Repositories, Pull Requests; aktiver Gitea-Fork |
| **Gitea** | Ebenfalls sehr gut | Leicht und einfach zu betreiben; ähnliche Funktionsweise wie Forgejo |
| **GitLab CE** | Größere Teams / vollständiger DevOps-Stack | Viele Funktionen, aber deutlich höherer Ressourcen- und Wartungsaufwand |
| **Gogs** | Kleine, einfache Installationen | Sehr schlank, aber weniger Funktionsumfang |
| **Reine SSH-Repositories** | Skripte und reine Git-Nutzung | Sehr einfach, aber ohne Web-Oberfläche, Benutzerverwaltung und Pull Requests |

### Mögliche Architekturen

**1. Alles auf einem VPS – einfachste Gesamtlösung**

```text
VPS
├── k3s + Argo CD
└── Forgejo/Gitea per Docker oder Kubernetes
```

Vorteil: überschaubarer Aufwand.
Nachteil: Ausfall des VPS betrifft sowohl Git als auch Argo CD; zusätzlich konkurrieren beide um Ressourcen.

**2. Git-Server auf dem VPS, Argo CD in einem bestehenden Cluster**

```text
VPS: Forgejo/Gitea
Bestehender oder verwalteter Kubernetes-Cluster: Argo CD
```

Das ist bei vorhandenem Kubernetes die sauberere Trennung.

**3. Git extern, nur Argo CD selbst hosten**

Falls es dir hauptsächlich um GitOps geht, kannst du das Repository beispielsweise bei GitHub oder GitLab hosten und nur Argo CD auf deinem VPS
betreiben. Das erfüllt allerdings nicht deinen Wunsch nach einem eigenen Git-Server.

### Meine Empfehlung

Für ein kleines privates Setup:

- **Forgejo oder Gitea per Docker Compose** auf dem VPS,
- **k3s + Argo CD** ebenfalls auf dem VPS oder in einem bereits vorhandenen Cluster,
- persistente Volumes, HTTPS über Caddy/Nginx und regelmäßigen Repository-/Datenbank-Backups.

Git-Server und Kubernetes solltest du zunächst **manuell installieren**. Argo CD kannst du danach mit einem initialen Repository konfigurieren und
anschließend schrittweise per „App of Apps“ verwalten. Für einen produktiven Einsatz sind getrennte Systeme beziehungsweise höhere Ausfallsicherheit
und vernünftige Backups empfehlenswert.

Hast du bereits Kubernetes, und soll der Git-Server ausschließlich für dich oder auch für mehrere Nutzer/Teams genutzt werden? Davon hängt die
sinnvollste Variante ab.

>>> ich möchte einen reinen GIT Server, kein Issue-Management und andere Zusatzdienste
Thinking...
I need respond in German to user clarifying wants pure Git server, no issue management and other add-ons. Should infer context: wants Git server on own
VPS with ArgoCD. Previous response overkill. I'll provide options pure git server, minimal, perhaps SSH-only bare repos best, HTTP via git http-backend
+ nginx, cgit? User doesn't want issue management etc. Should consider ArgoCD integration. I'll recommend simple setup: Git over SSH with bare
repositories on VPS, users via SSH keys, optional git-shell to restrict login, no web UI. Argo CD can access repos over SSH using SSH private key /
known hosts; for public? Argo CD repo config supports SSH and HTTPS. If private repos, Argo CD needs SSH key with read access, known_hosts. Could also
use HTTPS with git http-backend and basic auth/TLS, but more complexity. Could use Gitea/Forgejo but violates no extras. Could use "Gitolite" for SSH
access control, "git-shell", "nginx + git-http-backend". Should discuss ArgoCD itself requires Kubernetes, not relevant perhaps mention briefly. User
wants pure Git server. Should probably respond with concrete options and recommendation. Could say "Dann ist ein reiner SSH-Git-Server die schlankeste
Lösung. Kein Web-UI, keine Issues, keine CI." Outline:
- bare repos under /srv/git, e.g. /srv/git/app.git
- Git users, SSH keys, optionally git-shell or Gitolite for per-repo permissions
- init repo: git init --bare /srv/git/app.git
- clients push via git@host:/srv/git/app.git or ssh://git@host/srv/git/app.git
- Argo CD configured with SSH repo URL and deploy key/read-only key; known_hosts; access to cluster.
- optional HTTP read-only? If need browser clone: nginx + git http-backend with TLS/auth, but unnecessary unless required.
- backups of bare repos, TLS irrelevant for SSH but keep VPS updated; Argo CD itself still needs K8s.
- Alternative minimal packages: Gitea/Forgejo still possible but more than wanted, not recommend.
- Perhaps "cgit" is only web frontend and shouldn't be installed if pure.
- If want multiple users and permissions, Gitolite is lightweight; otherwise git-shell.
- Could include docker image? There are minimal images but avoid specifics. Could give example commands? User didn't explicitly ask commands, but
helpful. Perhaps say "Für deinen Anwendungsfall würde ich ...". Could include concise setup sketch, no full install unless asked.
Should be careful with Argo CD and SSH: Argo CD repo secret fields: sshPrivateKey, insecureIgnoreHostKey or knownHosts? Argo CD repository secret
supports `sshPrivateKey`, `knownHosts`? I'll recall. Argo CD repo credentials: For SSH, create secret with `sshPrivateKey` and `type: git`, and
`insecureIgnoreHostKey: "true"` optional? UI fields: Connection method SSH, SSH private key, known hosts? In Argo CD docs: "SSH private key" and "Known
hosts" perhaps. There is `insecureIgnoreHostKey` for repo? Should not give detailed secret fields, just high level. Argo CD can use SSH keys; ensure
host key verification. It needs network access to VPS port 22. Use a dedicated read-only Argo CD user/key. Git server doesn't have to be in K8s; can be
Docker or host. If using SSH-only, Argo CD can pull manifests from private repo. For Argo CD application source, repo URL
`ssh://git@git.example.com/srv/git/platform.git` and revision branch. Should key access. Argo CD also needs to write? No, read-only for pulling; pushes
are done by humans/CI. Could use separate keys.

Could mention "Git daemon" not recommended because unencrypted/no auth, avoid. HTTP with basic auth possible but SSH simpler.

Perhaps user wants no issue management, so "Gitea/Forgejo/GitLab würde ich dir nicht empfehlen". Pure Git server options:
1. SSH + bare repos + git-shell (recommended for small setups)
2. SSH + Gitolite (for user/repo ACLs)
3. HTTP(S) + git-http-backend + nginx (if web/HTTP required)
Perhaps "cgit/gitweb" optional only for browsing but not needed.
Could include "Argo CD doesn't change Git server choice: it only needs read access to repo; no Argo CD-specific Git server required."
Should respond in German. Perhaps start "Dann würde ich auf Forgejo/Gitea/GitLab ganz verzichten." Then table. End with concrete recommendation and
offer next step? I can provide a small command example to initialize bare repo. Perhaps not overly long. The user may expect options, so respond with
clear recommendation and ask if User wants step-by-step. Could say "Wenn du magst, kann ich dir als Nächstes eine minimale Installation mit OpenSSH,
git-shell und einem Bare-Repository auf deinem VPS erstellen." But perhaps better to include enough detail now. No need to ask too many questions.

I'll consider possible nuance: User says "ich möchte einen reinen GIT Server, kein Issue-Management und andere Zusatzdienste". Could be asking to
revise previous response. I should acknowledge: "Verstanden – dann ist ein reiner Git-Server über SSH die einfachste und schlankeste Lösung." Then
details.

Potential security: Using git-shell as login shell restricts to git commands, but users can still perhaps run git-receive-pack etc. Good. Gitolite
gives per-repo access. For single user, no need Gitolite. Directory permissions and SSH keys. Backups. ArgoCD integration: private repo over SSH,
read-only key. If Argo CD and Git server on same VPS, still need Kubernetes for Argo CD. "Der Git-Server selbst kann dabei ganz normal auf dem Host
oder in Docker laufen; Argo CD bleibt separat in Kubernetes." This is useful.

Could include example:
```
sudo mkdir -p /srv/git
sudo git init --bare /srv/git/mein repo?
```
No spaces. `sudo git init --bare /srv/git/demo.git`
`sudo chown -R git:git /srv/git`
Then clone/push:
```
git clone git@vps:/srv/git/demo.git
```
ArgoCD source:
```
repoURL: ssh://git@vps/srv/git/demo.git
```
But `repoURL` with `git@vps` might not be resolvable from cluster; use FQDN/IP. Could avoid YAML. Just general.

Perhaps mention bare repos are not web accessible, no UI. ArgoCD can pull via SSH. Use dedicated `git` user and `git-shell`. If multiple users:
Gitolite or SSH key per user with filesystem permissions? Gitolite easiest.

HTTP option: `nginx + git-http-backend + TLS`, useful if clients/ArgoCD prefer HTTPS or network restrictions. But requires basic auth or other auth,
more setup. Could mention not necessary.

No need to include resource estimates. Perhaps "Kein Web-UI, keine Datenbank, kein Issue-Tracker". Good.

I'll formulate response around 400-500 words? Perhaps 300. Use headings.

Possible response:

"Verstanden. Dann sind Forgejo/Gitea/GitLab überdimensioniert. Für deinen Anwendungsfall ist ein reiner SSH-Git-Server am passendsten.

**Empfehlung: SSH + Bare-Repositories**
- `git`-Benutzer auf dem VPS, Anmeldung per SSH-Schlüssel
- Login-Shell `git-shell`, damit keine normale Shell möglich ist
- Repositories als Bare-Repos, z.B. `/srv/git/app.git`
- optional Gitolite, wenn mehrere Nutzer mit Rechten pro Repository

Beispiel:
```
sudo git init --bare /srv/git/app.git
```
Clients:
```
git clone git@<vps>:/srv/git/app.git
```

**Anbindung an Argo CD**
Argo CD kann dasselbe Repository über SSH lesen. Dafür erhält es einen eigenen, möglichst nur lesenden SSH-Schlüssel und die Host-Key-Konfiguration.
Der Git-Server muss also nur Port 22 erreichbar sein; kein Webserver oder Issue-Tracker nötig.

**Alternativen**
- Gitolite: weiterhin reine Git-Nutzung über SSH, aber mit feinerer Benutzer-/Rechteverwaltung.
- HTTP(S): nginx + git-http-backend, falls HTTPS statt SSH gewünscht; mehr Aufwand.
- Gitweb/cgit: nur optional zum Durchsuchen von Repositories, für dich vermutlich unnötig.

**Meine Wahl:** einzelne/nur wenige Nutzer -> SSH + git-shell + Bare-Repos; mehrere Nutzer/Rechte -> SSH + Gitolite. Für Backups einfach `/srv/git` mit
aufnehmen. Argo CD benötigt weiterhin einen Kubernetes-Cluster; der reine Git-Server selbst läuft unabhängig davon auf dem VPS."

This is good. Perhaps "nur lesenden Schlüssel" and "known_hosts" enough. I can offer concrete installation if wanted. Should I say "Gitolite" may be
overkill but useful. Fine.

Make sure not too verbose. Could include "Git daemon nicht empfehlen" perhaps not necessary. Could add one sentence "Von unververschlüsseltem git://
würde ich absehen." Not needed but helpful security. No need.

Now respond in German.
...done thinking.

Verstanden – dann sind **Forgejo, Gitea oder GitLab überdimensioniert**. Für deinen Anwendungsfall ist ein reiner **SSH-Git-Server** die schlankeste
Lösung: kein Web-UI, keine Issues und keine weiteren Dienste.

### Empfohlene Lösung: SSH mit Bare-Repositories

- Ein Benutzer `git` auf dem VPS, Anmeldung ausschließlich per SSH-Schlüssel
- `git-shell` als Login-Shell, damit dieser Benutzer keine normale Shell erhält
- Repositories als **Bare-Repositories**, beispielsweise unter `/srv/git`
- Clients greifen über SSH darauf zu

Ein Repository kannst du beispielsweise so anlegen:

```bash
sudo git init --bare /srv/git/mein-repo.git
```

Clients verwenden anschließend:

```bash
git clone git@<dein-vps>:/srv/git/mein-repo.git
```

### Anbindung an Argo CD

Argo CD kann das Repository ebenfalls über **SSH** lesen. Dafür erhält Argo CD einen eigenen SSH-Schlüssel, möglichst mit nur Lesezugriff, sowie die
corresponding Host-Key-Konfiguration. Der Git-Server muss damit nur SSH erreichbar sein; ein Webserver ist nicht erforderlich.

### Alternativen

- **SSH + Gitolite:** weiterhin reiner Git-Server, aber mit feinerer Benutzer- und Repository-Rechteverwaltung. Sinnvoll bei mehreren Nutzern.
- **HTTP(S) mit nginx und `git-http-backend`:** falls HTTPS statt SSH gewünscht ist; mehr Aufwand und zusätzliche Authentifizierung erforderlich.
- **Gitweb oder cgit:** nur als optionale Weboberfläche zum Durchsuchen der Repositories; für dich vermutlich unnötig.

**Meine Empfehlung:** Bei einem oder wenigen Nutzern **SSH + `git-shell` + Bare-Repositories**, bei mehreren Nutzern oder unterschiedlichen Rechten
**SSH + Gitolite**. Für Backups reicht im Wesentlichen, `/srv/git` einschließlich der SSH-Konfiguration zu sichern. Argo CD selbst benötigt weiterhin
einen Kubernetes-Cluster; der reine Git-Server läuft unabhängig davon auf deinem VPS.

>>> Ich möchte den GIT server im Kubernetes Cluster auf dem VPS installieren. Im Kubernetes Cluster ist bereits ArgoCD installiert und ich möchte es für das
... Deployment verwenden. ArgoCD ist mit einem anderen GIT Server verbunden
Thinking...
I need respond in German. Should understand exact setup and constraints. User wants Git server in Kubernetes cluster on VPS, ArgoCD already installed,
and wants to use it for deployment. ArgoCD is connected to a different Git server. Should clarify likely wants pure Git server in K8s, no issue
management, ArgoCD currently connected to another Git server. Should explain architecture and options, how to integrate. User may want install pure Git
server in cluster and use ArgoCD for deployment, while ArgoCD connected to another Git server. Should distinguish Git server source vs ArgoCD source.
Argo CD can have multiple repository connections. If new Git server hosts deployment manifests, configure it as additional repo in Argo CD and
Applications source repoURL point to new server. Existing Git server can remain for other apps. Or if wanting ArgoCD itself deployed/managed from
existing Git server? Should bootstrap considerations. Pure Git server options in K8s: minimal Git over SSH using bare repos + persistent volume + SSH
server (e.g. container with OpenSSH server) or HTTP(S) git-http-backend behind ingress; Gitolite perhaps. Should avoid issue management. Could use
Gitea/Forgejo but violates pure. Perhaps "Git server in Kubernetes" options:
1. Git over SSH: custom/minimal container image with OpenSSH server, persistent volume for bare repos, Service ClusterIP/NodePort/LoadBalancer,
optional external access. ArgoCD pod needs network access and SSH key. If ArgoCD in same cluster, internal DNS service accessible; but ArgoCD repo
server connects to git service. Should host key known_hosts or insecureIgnoreHostKey (not recommended). Use dedicated read-only key. Git users and
repository initialization. Could run as StatefulSet or Deployment with PVC. SSH server in container can be security concern; run non-root, restrict.
For single user, custom minimal setup. Could use Gitolite container? But pure.
2. Git over HTTP(S): container running git-http-backend (e.g. nginx/apache + git http backend) or a minimal image; persistent volume; Service/Ingress.
More standard for ArgoCD HTTPS repo; TLS and basic auth/token. But setup more complex. Could use "git-http-backend" via CGI; no web UI. ArgoCD supports
HTTPS with credentials. If internal cluster only, HTTP without TLS perhaps possible but not recommended; basic auth.
3. Use existing Git server and only host? User wants own, so no.
Could also use "Git server as Git repository in Kubernetes" via "Gitea" but no extras. Perhaps "cgit" just web frontend not server. Should recommend
SSH minimal or HTTP? For ArgoCD in cluster, HTTP(S) may be simpler to configure ArgoCD? Actually ArgoCD supports SSH repo with secret. Pure Git server
in Kubernetes: SSH server container with persistent volume is minimal. But running SSH server in pod has challenges: host keys persistence, user
creation, known hosts. HTTP git backend can be stateless except repos, simpler? Should consider which to recommend. User likely wants concrete
possibilities. I should respond with architecture and steps.

Should parse wording: "Ich möchte den GIT server im Kubernetes Cluster auf dem VPS installieren. Im Kubernetes Cluster ist bereits ArgoCD installiert
und ich möchte es für das Deployment verwenden. ArgoCD ist mit einem anderen GIT Server verbunden"

User clarifies: wants Git server in Kubernetes cluster on VPS. ArgoCD installed and wants it for deployment. ArgoCD is connected to a different Git
server. So likely User wants to know if possible and how. Should say yes, absolutely; ArgoCD not tied to single Git server. You can add new Git server
as additional repository/connection and point specific Applications to it. Existing connection remains. Should have no migration required. For
deployment: new Git server holds Kubernetes manifests; ArgoCD pulls from new Git server and deploys into cluster. ArgoCD itself can remain unchanged or
be managed by existing Git server. Bootstrap: since new Git server isn't connected initially, install it manually via kubectl/kustomize/Helm or apply
manifests; create initial repo and commit manifests; add repo credentials to ArgoCD; create Application pointing to new repo. Afterwards new Git server
can be managed via GitOps if desired (with care). Existing Git server remains ArgoCD's current source. Could also use existing server as source of
ArgoCD app of apps and new server for target apps. Should explain no chicken-and-egg if initial manifests applied manually.

Perhaps suggest not install Git server through ArgoCD from new Git server initially. Install via kubectl or existing GitOps pipeline. Then configure
ArgoCD. The Git server itself doesn't need issue tracker.

Possible minimal implementation:
- Namespace `git`
- PersistentVolumeClaim for `/srv/git` (bare repos)
- SSH server container, Service `git` port 22, perhaps NodePort/LoadBalancer if external clients need access. If only ArgoCD in cluster and local
clients? External users need access via VPS; expose SSH on NodePort or LoadBalancer or external SSH server? Better not expose SSH directly to internet?
Could use NodePort with firewall/VPN; or HTTP via Ingress. Should mention.
- Initialize bare repo in PVC.
- ArgoCD repo secret with SSH private key, known hosts; application source repoURL `ssh://git@git.git.svc.cluster.local/...` or
`ssh://git@git.git.svc:22/...`; Argo CD repo-server must access service. If using external DNS, use that.
- For clients outside cluster, use VPS IP/NodePort with firewall/VPN.
- Backups PVC.
Alternative HTTP(S): `git-http-backend` container + Service/Ingress; Argo CD uses HTTPS and token/basic auth. This may be easier for external access
via Ingress and TLS; SSH easier for Git clients but more moving parts. Which recommend? I can say for pure internal Git service used by ArgoCD, SSH +
bare repos is minimal; if external access via browser/HTTPS needed, HTTP(S) git-http-backend + Ingress is often cleaner. But user doesn't want web UI,
not necessarily no HTTPS. Perhaps recommend HTTP(S) for Kubernetes-native integration? I'll analyze operational simplicity.

Option A SSH:
- Should run SSH server in container. Many base images? Could use `lscr.io/linuxserver/openssh-server`? But custom. Should generate host keys,
configure users, git-shell. Persistent volume. ArgoCD connection with SSH key. External Git clients can use SSH. Service type LoadBalancer/NodePort.
More manual work but pure.
Option B HTTP:
- Use e.g. nginx with git-http-backend CGI, or a container image designed for git http. Should have authentication. Could deploy via Helm/Kustomize.
ArgoCD supports HTTPS. External access through Ingress with TLS. Persistent volume. More standard. No issue tracker. Could be best.
Could also use "Git Server" like "Git http backend" in a single container, e.g. `alpine/git`? Not need specific images, avoid inaccurate. I can
describe.
Could use "Git over SSH with Gitolite" in K8s, but Gitolite is for access control and pure Git. Good if multiple users.
Could use "Gitea/Forgejo" but not desired.
Could use "GitLab" no.

Should respond likely not need full YAML, but could outline. User may expect options and how to connect. I should be clear and concise but enough.
Could start:
"Ja, das ist möglich. Argo CD ist nicht auf einen bestimmten Git-Server festgelegt. Du kannst den neuen, eigenen Git-Server als zusätzliche
Repository-Quelle einrichten und nur die Applications, die darüber deployed werden sollen, auf ihn verweisen. Die bestehende Verbindung bleibt
unverändert."

Then recommended architecture:
```
externer/alter Git-Server (bestehend) -> Argo CD (bestehende Applications)
neuer Git-Server im Cluster -> Argo CD (neue Applications)
Argo CD -> Kubernetes-Cluster
```
Perhaps diagram with new Git server:
```
[Git-Server im Cluster]
  bare repos auf PVC
       ^ git pull (SSH oder HTTPS)
[Argo CD] --sync--> [Kubernetes]
```
Then steps:
1. Installiere new Git server initially manually with kubectl/Kustomize, not via ArgoCD (no repo yet).
   - namespace, PVC, git service, no UI.
   - SSH + git-shell or HTTP git backend.
2. Initialize repo and commit at least one manifest/ kustomization.
3. Add repo to ArgoCD with credentials (SSH key or HTTPS credentials).
4. Create ArgoCD Application with `source.repoURL` of new Git server and path to manifests.
5. Existing Git server remains for current apps. If desired, ArgoCD itself can continue to be managed from old server.
6. Backups.
Perhaps include a table of two variants:
- SSH: minimal, good for pure Git/SSH clients, needs SSH server, service exposure, key management.
- HTTPS: good for Ingress/TLS and ArgoCD, needs git-http-backend and auth.
Recommendation: "Für deinen Fall würde ich entweder einen minimalen SSH-Git-Server mit PVC verwenden, wenn nur Git-Clients und Argo CD zugreifen, oder
HTTP(S) mit git-http-backend, wenn du External access via Ingress möchtest. Nicht Forgejo/Gitea etc."
Which one to recommend? Could say "Wenn es wirklich nur Git und Argo CD sein soll, würde ich einen minimalen SSH-Server mit Bare-Repositories und PVC
nehmen. Wenn der Server auch von außen über ein Ingress erreichbar sein soll, ist HTTP(S) mit git-http-backend oft praktischer." This is nuanced.
Perhaps user wants "ArgoCD is connected to another Git server" meaning User wants to replace existing Git server? Could explain both scenarios:
- Additional source: configure new repo and change Applications.
- Replacement: update `repoURL` in each Application or ApplicationSet; existing connection can remain until cutover. Argo CD doesn't require all repos
same server.
No need to disconnect old server.
Could mention "Argo CD selbst kann weiterhin vom alten Git-Server aus verwaltet werden; das ist sogar ein sauberer Bootstrap."
Potential security: Argo CD repo access credentials stored as Kubernetes Secret; use read-only key/token. Don't put credentials in Git. New Git server
service internal; don't expose SSH to internet unnecessarily. Backups of PVC and host keys? For SSH host keys, persist to avoid known_hosts changes.
Good detail.

Could offer next step: "Wenn du mir sagst, ob Git-Zugriff per SSH oder HTTPS erfolgen soll und ob externe Clients zugreifen, kann ich dir ein minimales
Manifest (Namespace, PVC, Deployment/Service, Ingress optional) skizzieren." This is useful. Could also ask if User wants to replace old server or add
new. But can respond generally and ask one targeted question.

Should avoid overly verbose. Perhaps 500-700 words? German. I can do ~400-500. No need to mention identity. Make sure no false statements: ArgoCD can
connect to multiple Git servers, yes. `repoURL` must match configured repo. ArgoCD repo credentials: for SSH, secret; for HTTPS, secret. Application
source can point to new server. Argo CD Application itself can be created via kubectl or existing Git server. Good.

Could include example YAML snippet:
```
spec:
  source:
    repoURL: ssh://git@git.git.svc.cluster.local/srv/git/app.git
    targetRevision: main
    path: manifests
  destination:
    server: https://kubernetes.default.svc
    namespace: my-app
```
But exact SSH URL syntax for bare repo path may be `ssh://git@git.git.svc.cluster.local:22/srv/git/app.git` or
`git@git.git.svc.cluster.local:/srv/git/app.git`. ArgoCD supports `ssh://git@github.com/org/repo.git`. Internal path with absolute path?
`ssh://git@git.git.svc.cluster.local/srv/git/app.git` likely path becomes `/srv/git/app.git`? URL path without leading slash?
`ssh://host/srv/git/app.git` path is `/srv/git/app.git`? Standard scp-like `git@host:/srv/git/app.git` easier. But no need snippet to avoid errors.
Could use generic `ssh://git@git.git.svc.cluster.local/...` and say example. Better not include.

Perhaps user wants concrete deployment method. I could provide high-level and ask for preference. Since previous responses have been general, user
keeps clarifying. Now should directly address setup, not just options. I can say "Das ist kein Problem; du musst Argo CD nicht auf deinen neuen
Git-Server umstellen." Then steps and implementation choices. This directly responds.

I'll formulate polished German:

"Ja, das ist möglich. Argo CD ist nicht an einen einzigen Git-Server gebunden. Du kannst den neuen Git-Server als zweite Repository-Quelle
konfigurieren und pro Application das entsprechende `repoURL` setzen. Die bestehende Verbindung zu dem anderen Git-Server kann bestehen bleiben."

"Empfohlene Zielarchitektur:
- Neuer Git-Server: nur Git, Bare-Repos auf PVC, kein Web-UI.
- Argo CD: zieht Manifeste vom neuen Server und deployed sie in Cluster.
- Bestehender Git-Server: kann weiterhin Argo CD und andere Applications verwalten."

"Installationsreihenfolge:
1. Neuen Git-Server manuell per kubectl/Kustomize installieren (initial keine Argo CD Application, da noch kein Repository vorhanden ist).
2. Initial-Repository anlegen und Manifeste committen.
3. Repository in Argo CD mit SSH-Key oder HTTPS-Credentials einrichten.
4. Neue Application auf neuen Server verweisen; bestehende Applications unverändert lassen.
5. Optional nach erfolgtem Bootstrap Git-Server selbst ebenfalls gitops-verwalten."

"Zwei schlanke Implementierungen:
- SSH: OpenSSH + git-shell/Gitolite + PVC; gut für reine Git-Nutzung. Service für Argo CD im Cluster; externe Clients benötigen
NodePort/LoadBalancer/VPN etc.
- HTTPS: git-http-backend + Service/Ingress + TLS/Auth; gut, wenn externer Zugriff über Ingress gewünscht.
Für reine, minimale Lösung würde ich SSH ...; bei externem Zugriff HTTP(S)."

"Wichtig: credentials not in Git, backups PVC, host keys persistent, read-only ArgoCD key."

"Ob du den neuen Server nur zusätzlich nutzen oder alten ersetzen willst, und SSH/HTTPS? Dann kann ich konkretes Setup skizzieren."

Could be enough. Perhaps mention "Argo CD deployment" means Argo CD used for deployment, not Git server. Fine.

Perhaps not say "OpenSSH + git-shell/Gitolite" as one option because Gitolite requires SSH and user management. Fine.

I'll ensure German grammar: "corresponding" from previous response was English error, avoid. Use proper terms.

No need to discuss managed ArgoCD. Good.

Now produce response with moderate detail.
...done thinking.

Ja, das ist möglich. **Argo CD ist nicht auf einen bestimmten Git-Server festgelegt.** Du kannst deinen neuen Git-Server als zusätzliche
Repository-Quelle einrichten und lediglich die neuen Applications auf ihn verweisen. Die bestehende Verbindung zu deinem anderen Git-Server kann
bestehen bleiben.

### Zielarchitektur

```text
Bestehender Git-Server → bestehende Argo-CD-Applications
Neuer Git-Server im Cluster → neue Argo-CD-Applications
Argo CD → Deployment in den Kubernetes-Cluster
```

Der neue Git-Server enthält dabei ausschließlich Git-Repositories und keine Additional Dienste.

### Empfohlene Installationsreihenfolge

1. **Neuen Git-Server zunächst manuell installieren**, beispielsweise mit `kubectl` oder Kustomize.
   Das ist notwendig, weil du für eine Argo-CD-Application noch kein Repository auf diesem Server benötigst.
2. Ein Initial-Repository anlegen und deine Kubernetes-Manifeste darin ablegen.
3. Dieses Repository in Argo CD einrichten – per SSH-Schlüssel oder HTTPS-Zugangsdaten.
4. Die neue Argo-CD-Application auf das Repository des neuen Git-Servers verweisen.
5. Bestehende Applications unverändert lassen. Optional kann Argo CD selbst weiterhin vom bisherigen Git-Server verwaltet werden.

Du musst also weder die bestehende Argo-CD-Konfiguration ändern noch alle Applications migrieren.

### Schlanke Implementierungen für den Git-Server

- **SSH mit Bare-Repositories:** OpenSSH beziehungsweise `git-shell`, bei Bedarf Gitolite für Rechteverwaltung, persistente Speicherung über ein PVC.
Geeignet für reine Git-Nutzung durch Clients und Argo CD.
- **HTTPS mit `git-http-backend`:** ebenfalls ohne Weboberfläche, aber mit Service und optional Ingress. Praktisch, wenn der Server extern über HTTPS
erreichbar sein soll.

Für eine minimale Lösung würde ich **SSH mit Bare-Repositories und PVC** wählen. Bei externem Zugriff über ein Ingress ist **HTTPS mit
`git-http-backend`** meist praktischer.

Wichtig sind außerdem ein persistentes Backup der Repositories, persists host keys bei SSH und ein möglichst nur lesender Zugang für Argo CD.
Zugangsdaten gehören nicht in das Git-Repository.

Soll der neue Server den bisherigen ersetzen oder nur zusätzlich betrieben werden – und möchtest du Zugriff per **SSH oder HTTPS**? Dann kann ich dir
das dazu passende minimale Kubernetes-Setup skizzieren.

>>> ich möchte ein ArgoCD Application YAML haben mit der ein GIT Server im Kubernetes Cluster deployt wird
Thinking...
I need respond in German. Should understand user wants ArgoCD Application YAML to deploy a Git server in Kubernetes cluster. Context: pure Git server
no issue management, existing ArgoCD connected to another Git server. User wants YAML with which a Git server is deployed in cluster. Should provide
practical options/manifests. Should be careful: pure Git server options in K8s. Should probably give Argo CD Application YAML and supporting manifests?
User specifically asks "ich möchte ein ArgoCD Application YAML haben mit der ein GIT Server im Kubernetes Cluster deployt wird". Should clarify that
Application YAML alone points to repo/path containing manifests; it doesn't contain whole server. Should propose concrete minimal pure Git server,
perhaps using Gitea? But user said no issue management/additional services. Should choose lightweight git server in Kubernetes. Options: Git over SSH
with bare repos + OpenSSH server, or HTTP git-http-backend. Should provide YAML(s) perhaps simplest with Gitea? But violates pure. Could use
"git-http-backend" container? Should know available images and configuration accurately. Could provide a minimal Git server using `githttp`? Should
research from knowledge without web. I need ensure accurate YAML.

I can construct using `alpine/git`? There is official `alpine/git` image, but not server. Could deploy `openballs/git-http-backend`? Better not rely
unknown images. Could use `nginx` + `git http-backend` via CGI? Nginx doesn't natively CGI; need fcgiwrap. Could build custom image. Or use `Gitea`
with config disabling issue etc? Still extra services. User wants pure git server, likely okay to use lightweight "Gitea" but no. Should think of
common Kubernetes Git server solutions:
- `gitserver` chart? `git-server` helm? There is `git-server` by `slok`?
- `Gitea` helm chart is common, but includes issues etc can disable? Not purely.
- `GitLab` too heavy.
- `Gitolite` with SSH.
- `cgit` web front end requires backend.
- `git daemon` for git protocol, no auth, not suitable.
- `git-http-backend` CGI can be hosted with nginx + fcgiwrap. Could supply Dockerfile and manifests. This is doable and accurate if carefully
constructed. Or use SSH server container based on `alpine` with openssh, git, git-shell and persistent repo volume. Should generate host keys etc. More
complex but possible. Could provide a Dockerfile plus k8s manifests. User only asked Application YAML, perhaps don't need full implementation but
should avoid giving incomplete YAML that won't work. Should explain Application YAML needs source repo with manifests. Could give example Application
YAML plus directory structure and say need deploy manifests separately. Perhaps best response: "Ja. Eine Argo CD Application YAML allein reicht nicht;
sie verweist auf ein Repository/Verzeichnis. Für einen reinen Git-Server ohne Web-UI würde ich ... Hier ist ein Beispiel mit Gitea? ..." Should satisfy
directly.

Could offer two variants:
1. Quick but not pure: Gitea/Forgejo Application YAML (but unwanted).
2. Pure minimal: SSH Git server. Provide Application YAML referencing `kustomize` path with manifests. Include necessary supporting manifests perhaps
concise.
Or choose HTTP Git server with a known image. Should determine easiest reliable implementation.

I'll explore constructing pure Git HTTP server in Kubernetes using `nginx` and `fcgiwrap`, with `git-http-backend`. I can create custom image
Dockerfile:
```
FROM alpine:3.20
RUN apk add --nocutive git nginx fcgiwrap spawn-fcgi?
...
```
Debian easier:
```
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends git nginx fcgiwrap && rm -rf ...
COPY nginx.conf /etc/nginx/nginx.conf
COPY docker-entrypoint.sh /entrypoint.sh
...
```
Should run fcgiwrap socket, nginx. `fcgiwrap` can be started with `-s unix:/run/fcgiwrap.socket`? fcgiwrap usage: `fcgiwrap -s
unix:/var/run/fcgiwrap.socket` perhaps. It requires socket owned by www-data. Start:
```
fcgiwrap -s unix:/run/fcgiwrap.sock &
chown www-data:www-data /run/fcgiwrap.sock
nginx -g 'daemon off;'
```
Nginx config:
```
worker_processes auto;
pid /run/nginx.pid;
events { worker_connections 1024; }
http {
  include /etc/nginx/mime.types;
  access_log /dev/stdout;
  error_log /dev/stderr;
  client_body_temp_path /tmp/client_body;
  proxy_temp_path /tmp/proxy;
  fastcgi_temp_path /tmp/fastcgi;
  uwsgi_temp_path /tmp/uwsgi;
  scgi_temp_path /tmp/scgi;
  server {
    listen 8080;
    location / {
      include fastcgi_params;
      fastcgi_param SCRIPT_FILENAME /usr/lib/git-core/git-http-backend;
      fastcgi_param GIT_PROJECT_ROOT /srv/git;
      fastcgi_param GIT_HTTP_EXPORT_ALL "";
      fastcgi_param PATH_INFO $uri;
      fastcgi_param REMOTE_USER $remote_user;
      fastcgi_pass unix:/run/fcgiwrap.sock;
    }
  }
}
```
Should auth: Nginx basic auth with htpasswd file, or allow no auth internal only. ArgoCD can access service without auth; external clients need auth.
Could use `auth_basic` and `auth_basic_user_file /etc/nginx/.htpasswd;` but generating password. Could use Kubernetes secret with htpasswd. For
simplicity, no auth on ClusterIP, network policy? If exposed, basic auth. Could include basic auth with `htpasswd` generated manually. But user didn't
ask full server. Too much.

SSH server approach:
Dockerfile based on alpine:
```
FROM alpine:3.20
RUN apk add --nocutive openssh-server git shadow
RUN adduser -D -s /usr/bin/git-shell git
...
```
Should have SSH host keys, authorized keys, git-shell in /etc/shells perhaps. Entry point:
```
ssh-keygen -A
mkdir -p /home/git/.ssh
# authorized keys mounted secret
exec /usr/sbin/sshd -D -e
```
K8s secret for authorized_keys, config. Persistent volume `/srv/git`. Service. ArgoCD repo uses SSH. External access service NodePort/LoadBalancer.
This is lots of YAML and security considerations.

Could use an existing maintained minimal image like `linuxserver/openssh-server` plus git? Not include git perhaps.
`lscr.io/linuxserver/openssh-server` has openssh. Could install git at runtime? Not ideal. `gitpod`? No.

Alternative use `Gitea` but configure to only Git? Gitea always includes web UI/issues. Could use "Gogs" similarly.

Perhaps user doesn't strictly require no extras now? Context says yes. I should honor. I could state "Für einen reinen Git-Server ist eine Application
allein nicht sinnvoll/vollständig. Ich würde dir nicht einfach eine Gitea-Application geben, weil das Zusatzdienste mitbringt. Wenn du magst, kann ich
dir ein minimales Setup mit `git-http-backend` ..." But user wants YAML, likely should deliver rather than just clarify.

Could provide Argo CD Application YAML for a Helm chart that deploys a pure Git server? Is there a known Helm chart `git-server`? Should recall. Helm
charts:
- `gitea-charts` (gitea/gitea)
- `gitlab`
- `git-server` by `bitnami`? Bitnami has `git`? Bitnami charts include `gitea`, `gitlab`, `jenkins`, no git server.
- `git-http-backend` perhaps `git-server` chart by `slok`? Slok has `gitops`?
- `git-sync` is not server.
Could use `Gitea` with Helm values disabling issues? Still not pure.
Could use `gitea` as Git server and call it minimal, but user explicitly no issue management. Better not.

Perhaps I can respond with a skeleton and explain supporting manifests needed, not full working server. The user may then ask for supporting YAML. But
desired helpfulness suggests include enough.

I'll parse exact wording: "ich möchte ein ArgoCD Application YAML haben mit der ein GIT Server im Kubernetes Cluster deployt wird" User likely expects
YAML like:
```
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: git-server
  namespace: argocd
spec:
  project: default
  source:
    repoURL: https://github.com/... # your repo
    targetRevision: HEAD
    path: git-server
  destination:
    server: https://kubernetes.default.svc
    namespace: git-server
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
```
Then say this deploys whatever is in `git-server` directory. Should provide actual manifests for Git server? Could show a sample using Gitea? Hmm.

Could create Application YAML that deploys a simple pure Git server via a custom image I define. But without source repo, user can't use. I can say
"Das ist die Application; im Repository muss `git-server/` mit Deployment, Service, PVC etc. liegen. Die Application YAML ist nur der Startpunkt." This
directly addresses. Then offer to generate full minimal pure Git server manifests. But perhaps user expects full solution and will be dissatisfied if
only skeleton. I could include a complete example with a placeholder image `ghcr.io/dein-account/git-server:latest` and state image must provide
git-http-backend. Not useful.

Could provide a complete example using an existing image that is actually suitable. I'll investigate mentally known Docker images:
- `ghcr.io/go-gitea/gitea` full.
- `docker.io/library/git`? Is there official `git` image? Docker Hub `alpine/git` is official? `alpine/git` exists, used for git operations; entrypoint
`git`. Could override entrypoint and install? Image likely includes git and bash? `alpine/git` based on alpine, includes git, openssh? It might include
`git`, `openssh-client`, `bash`? Not server.
- `docker.io/bitnami/git` exists? Bitnami has `git` image? I recall Bitnami images: `bitnami/git` perhaps yes, "Git is a version control system..." It
might contain git and git-shell? Bitnami `git` image used for cloning? Search memory: Bitnami Docker images list includes `apache`, `airflow`,
`elasticsearch`, `gitea`, `gitlab`, `jenkins`, `kafka`, `mariadb`, `mysql`, `nginx`, `node`, `postgres`, `redis`, `rabbitmq`. `bitnami/git` may exist
as a minimal image. Not sure.
- `docker.io/alpine/git` entrypoint can be overridden with `sh`, includes git. Could install openssh via apk at runtime if root, but not ideal. I could
use it as base in Dockerfile.

Could write full custom image + manifests as response. This is possible but long. User asks only Application YAML, so perhaps no need full server. I
can keep focused and be transparent.

Could also interpret "mit der ein GIT Server ... deployt wird" as they just want ArgoCD Application YAML to deploy some Git server (perhaps Gitea) and
don't care about supporting manifests. I can choose a known minimal option: `Gitea` Helm chart via Argo CD `source.helm` values, but that includes
issue management. Not aligned. Could use `Forgejo` helm chart? Also full.

Could deploy `git-daemon` (pure Git server) easily:
```
image: alpine/git
command: ["git","daemon","--reuseaddr","--base-path=/srv/git","--export-all","--listen=0.0.0.0","--port=9418"]
```
But unauthenticated and only read/write? `git daemon` by default allows fetch, push disabled unless `--enable=receive-pack`. Not suitable for ArgoCD
pull? ArgoCD supports `git://`? Argo CD repository types support HTTP, HTTPS, SSH; perhaps not git protocol. So not suitable. Avoid.

Could deploy `cgit` with git backend? Not server.

Could deploy `git-http-backend` using `nginx` + `fcgiwrap` from existing images without custom Dockerfile by using two containers in same pod:
- Container 1: nginx image with custom config ConfigMap.
- Container 2: `alpine/git`? Should fcgiwrap installed? Could use `nginx` image and install? No.
Could use `nginx` with `fastcgi_pass` to a sidecar `ghcr.io/...` unknown. Custom image easiest.

Perhaps use `git-http-backend` directly with a simple HTTP server in Python? Git http backend is CGI, can be invoked by a small Python HTTP server
script. I can create a custom image based on `alpine/git` with Python? More complexity.

Could use `git` smart HTTP via `git http-backend` and `busybox httpd`? Busybox httpd supports CGI. `busybox httpd -f -p 8080 -h /srv/www -c
/etc/httpd.conf` with CGI script. This could be a single container based on Alpine with git and busybox. Configure `/srv/www/git` CGI? Should URL
mapping and PATH_INFO. I can build:
- `/srv/www/cgi-bin/git` shell script:
```
#!/bin/sh
export GIT_PROJECT_ROOT=/srv/git
export GIT_HTTP_EXPORT_ALL=1
export PATH_INFO=$REQUEST_URI?
exec /usr/bin/git http-backend
```
Busybox httpd CGI passes `SCRIPT_NAME`, `PATH_INFO`, `REQUEST_METHOD`, `QUERY_STRING`, `CONTENT_TYPE`, etc. Should map `/git/...` to script. Could
configure `httpd.conf`:
```
H:/srv/www
*.git:/usr/bin/git?
```
Not worth.

SSH with `dropbear` perhaps simpler? `git-shell` and Dropbear. Still custom.

Perhaps best response is concise skeleton plus honest note. I can include a "wenn du mit 'reinem Git-Server' Gitea/Forgejo nicht meinst..." note.
Example:
```
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: git-server
  namespace: argocd
spec:
  project: default
  source:
    repoURL: https://git.dein-bestands-server.example/dein-org/gitops.git
    targetRevision: main
    path: clusters/vps/git-server
    directory:
      recurse: true
  destination:
    server: https://kubernetes.default.svc
    namespace: git
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
      - ServerSideApply=true
    retry:
      limit: 5
      backoff:
        duration: 5s
        factor: 2
        maxDuration: 3m
```
But user wants new Git server in same cluster, and ArgoCD connected to another Git server. I can use existing Git server repoURL to host the manifests
for deploying new Git server. This solves bootstrap: ArgoCD connected to old Git server, so store deployment manifests there. Then Application deploys
new pure Git server. Later, new Git server can host app manifests. Good. Should mention use existing repoURL because new server doesn't exist yet. The
Application YAML should point to existing Git server repository, path e.g. `git-server`. It deploys to namespace `git`. Then supporting manifests must
be in repo. Could show file structure:
```
git-server/
  kustomization.yaml
  namespace.yaml
  pvc.yaml
  deployment.yaml
  service.yaml
```
But no contents. Could say "Die Application startet nur den Sync; der eigentliche Git-Server besteht aus den Manifesten im Pfad." This may be enough
for immediate question.

Could alternatively use Argo CD Application with `source` pointing to a Helm chart in existing repo? E.g. Gitea chart. But not pure.

Perhaps I should provide a concrete minimal pure Git server using SSH and include supporting YAML in collapsed? I can write a complete set, but risk
errors and length. I'll think if I can produce a robust minimal server using an image I control via Dockerfile. I can include Dockerfile and K8s
manifests. That would be very helpful. I'll design accurately.

Option: pure Git over SSH, single user `git`, read/write via SSH keys. Use Alpine base with openssh-server, git. Should have `git-shell` available at
`/usr/bin/git-shell`. Create user with home `/home/git`, shell `/usr/bin/git-shell`. Add `/usr/bin/git-shell` to `/etc/shells`? OpenSSH checks shell
exists and executable, not /etc/shells? It may require valid shell? sshd allows any executable shell? It uses user's shell to execute command;
git-shell handles. `adduser -D -h /home/git -s /usr/bin/git-shell git`. Should create `.ssh` and authorized_keys. Mount secret at
`/home/git/.ssh/authorized_keys`? Kubernetes secret volume mount to file with `subPath` can work but updates not automatic. Could mount secret
directory to `/home/git/.ssh` with `authorized_keys` key. Secret volume default mode 0444? SSH StrictModes requires not writable by others, okay.
Ownership root? sshd StrictModes checks ownership? AuthorizedKeys file can be root-owned? It checks ownership of file and directory; root or user
accepted. Home directory owned git. Secret dir root-owned 0755? K8s secret volume files 0444 and dirs 0755? likely okay. Could set `StrictModes no` for
simplicity, but not ideal. Generate host keys at startup if not persistent. Persist `/etc/ssh` or `/home/git/ssh`? Use PVC for host keys? Could
generate each pod restart, causing host key changes. For internal ArgoCD, can set `insecureIgnoreHostKey: true` but not recommended. Better persist
host keys on same PVC `/srv/git/ssh-host`? Git user needs? Entry point root can generate. Use emptyDir? Host key changes on pod restart. Could mount a
separate PVC or same PVC subPath. Complexity.

Entrypoint:
```
#!/bin/sh
set -eu
mkdir -p /etc/ssh /run/sshd
ssh-keygen -A
exec /usr/sbin/sshd -D -e
```
`ssh-keygen -A` generates host keys in /etc/ssh. If container filesystem ephemeral, changes each restart. Could store host keys in PVC
`/srv/git/.ssh-host-keys` and symlink? `ssh-keygen -A` won't use custom. Configure `HostKey /srv/git/ssh/ssh_host_ed25519_key` etc and generate if
missing. Should have permissions. Could do:
```
install -d -m 700 /srv/git/ssh-host
for key in ...; do ...
ssh-keygen -q -t ed25519 -N '' -f /srv/git/ssh-host/ssh_host_ed25519_key ...
exec /usr/sbin/sshd -D -e -o HostKey=...
```
But `/srv/git` is Git repos volume, root can write. Good. `sshd_config` defaults include `HostKey /etc/ssh/ssh_host_*`; need custom config or command
options. Could generate default keys then copy to persistent and symlink. Simpler use `ssh-keygen -A`, then copy `/etc/ssh/ssh_host_*` to PVC on first
run, symlink back? Could be messy.

Could store host keys in a separate PVC `git-ssh-keys`, mounted `/etc/ssh`? Mounting over /etc/ssh hides sshd_config. Mount subPath individual keys
impossible if not exist. Use initContainer to generate and copy? Overkill.

HTTP approach avoids host keys and user shell. Custom image with nginx/fcgiwrap and basic auth. Could persist only repos. Authentication via Kubernetes
secret. More standard and ArgoCD supports HTTPS. I can build robust enough.

Dockerfile:
```
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends git nginx fcgiwrap && rm -rf /var/lib/apt/lists/*
COPY nginx.conf /etc/nginx/nginx.conf
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x ...
USER root
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
```
Nginx config as above. Entry:
```
#!/bin/sh
set -eu
mkdir -p /run /tmp
rm -f /run/fcgiwrap.sock
fcgiwrap -s unix:/run/fcgiwrap.sock &
FCGI_PID=$!
# wait for socket
for ...; do [ -S ... ] && break; sleep .1; done
chown www-data:www-data /run/fcgiwrap.sock
chmod 660 ...
exec nginx -g 'daemon off;'
```
Should fcgiwrap process might run as root? Debian fcgiwrap when started as root may drop privileges? It might refuse? `fcgiwrap` can run as root? Man:
fcgiwrap is a FastCGI wrapper for CGI programs, doesn't change uid. Could run as `www-data` using `start-stop-daemon`? Nginx workers www-data need
connect to socket. If fcgiwrap root, socket root? I chown. CGI process runs as root? Security risk. Better run fcgiwrap as www-data:
```
start-stop-daemon --start --background --make-pidfile --pidfile /run/fcgiwrap.pid --chuid www-data --exec /usr/sbin/fcgiwrap -- -s
unix:/run/fcgiwrap.sock
```
Path `/usr/sbin/fcgiwrap`. Socket directory `/run` not writable by www-data. Create `/run/fcgiwrap`, chown www-data. Then start. Could use `su -s
/bin/sh www-data -c "fcgiwrap -s unix:/run/fcgiwrap/fcgiwrap.sock" &`. `su` available. Wait. Nginx runs as root master and www-data workers. Good.
Nginx config `user www-data;` and `pid /run/nginx.pid;`. `fastcgi_param SCRIPT_FILENAME /usr/lib/git-core/git-http-backend;` On Debian path is
`/usr/lib/git-core/git-http-backend`. Good.
`fastcgi_param GIT_PROJECT_ROOT /srv/git;`
`fastcgi_param GIT_HTTP_EXPORT_ALL "";` Nginx fastcgi params with empty value? `fastcgi_param GIT_HTTP_EXPORT_ALL "";` passes empty variable, CGI
checks existence? Git http-backend: `GIT_HTTP_EXPORT_ALL` if set, all repos exported; empty value still environment variable exists? likely yes. Could
set `1`.
`fastcgi_param PATH_INFO $uri;` If URI `/git/repo.git/info/refs`, PATH_INFO should be `/repo.git/info/refs` or `/git/repo.git...`? With location `/`,
`$uri` includes `/git/...`; GIT_PROJECT_ROOT /srv/git, so it looks `/srv/git/git/repo.git`, wrong. I can serve at root: repo URL
`http://git.git.svc.cluster.local/mein-repo.git`, `$uri` = `/mein-repo.git/info/refs`, maps `/srv/git/mein-repo.git/info/refs`, good. So no `/git`
prefix. Service DNS `http://git.git.svc.cluster.local/mein-repo.git`. External ingress path perhaps root. Fine.
Nginx location `/`:
```
fastcgi_param SCRIPT_FILENAME /usr/lib/git-core/git-http-backend;
fastcgi_param PATH_INFO $uri;
fastcgi_param QUERY_STRING $query_string;
fastcgi_param REQUEST_METHOD $request_method;
fastcgi_param CONTENT_TYPE $content_type;
fastcgi_param CONTENT_LENGTH $content_length;
fastcgi_param REMOTE_USER $remote_user;
include fastcgi_params;
```
Order matters: Debian `/etc/nginx/fastcgi_params` includes `QUERY_STRING`, `REQUEST_METHOD`, `CONTENT_TYPE`, `CONTENT_LENGTH`, `SCRIPT_NAME`,
`REQUEST_URI`, `DOCUMENT_URI`, `DOCUMENT_ROOT`, `SERVER_PROTOCOL`, etc. If I `include fastcgi_params;` first then override `SCRIPT_FILENAME`,
`PATH_INFO`, etc. `fastcgi_params` may include `SCRIPT_FILENAME`? Debian fastcgi_params typically:
```
fastcgi_param QUERY_STRING $query_string;
fastcgi_param REQUEST_METHOD $request_method;
fastcgi_param CONTENT_TYPE $content_type;
fastcgi_param CONTENT_LENGTH $content_length;
fastcgi_param SCRIPT_NAME $fastcgi_script_name;
fastcgi_param REQUEST_URI $request_uri;
fastcgi_param DOCUMENT_URI $document_uri;
fastcgi_param DOCUMENT_ROOT $document_root;
fastcgi_param SERVER_PROTOCOL $server_protocol;
fastcgi_param HTTPS $https if_not_empty;
fastcgi_param GATEWAY_INTERFACE CGI/1.1;
fastcgi_param SERVER_SOFTWARE nginx/$nginx_version;
fastcgi_param REMOTE_ADDR $remote_addr;
fastcgi_param REMOTE_PORT $remote_port;
fastcgi_param SERVER_ADDR $server_addr;
fastcgi_param SERVER_PORT $server_port;
fastcgi_param SERVER_NAME $server_name;
fastcgi_param REDIRECT_STATUS 200;
```
No SCRIPT_FILENAME. Good.
Should have `fastcgi_param SCRIPT_NAME $fastcgi_script_name;` perhaps not needed. `git http-backend` uses PATH_INFO. Good.
`client_max_body_size 0;` for pushes.
Nginx temp paths to /tmp to avoid permissions.
Basic auth optional:
```
auth_basic "Git";
auth_basic_user_file /etc/nginx/.htpasswd;
```
But if no auth, internal only. For external, add auth. I can note not expose without auth. Could mount `.htpasswd` secret. But then image config always
expects file? Could make optional? Simpler include basic auth mandatory and provide secret. User can generate htpasswd:
```
htpasswd -cb .htpasswd git <password>
kubectl create secret generic git-htpasswd --from-file=.htpasswd=.htpasswd -n git
```
But password appears in command/history. Could generate interactively `htpasswd -c .htpasswd git` prompts. Fine. This adds steps. ArgoCD repo
credentials username/password. Git clients use basic auth over HTTPS. If internal HTTP no TLS, credentials insecure within cluster but okay? Better use
TLS at ingress for external. Internal HTTP acceptable if network trusted, but security best practice use TLS. Could say example is for internal cluster
use only; add TLS/auth before external exposure. But user likely wants external Git server for clients. Could expose via Ingress with TLS termination
and basic auth. Nginx backend remains HTTP internal. Good.

Persistent repos: PVC mounted `/srv/git`. Should initialize bare repo. Could use a Job with `alpine/git`:
```
apiVersion: batch/v1
kind: Job
metadata...
spec:
  template:
    spec:
      containers:
      - name: init
        image: alpine/git:latest
        command: ["sh","-c"]
        args:
          - |
            if [ ! -d /srv/git/mein-repo.git ]; then
              git init --bare /srv/git/mein-repo.git
              git --git-dir=/srv/git/mein-repo.git config http.receivepack true
            fi
        volumeMounts...
```
But `alpine/git` entrypoint is git; command `sh` may be overridden? Kubernetes `command` overrides entrypoint, so `command: ["sh","-c"]`, args script.
Image has sh. Good. Should have permissions: Deployment runs as root? Nginx master root, fcgiwrap www-data. Bare repo created by root in init Job;
www-data needs write for push. Could `chown -R www-data:www-data /srv/git` in init. Deployment container root can chown at startup? Better use
`securityContext.runAsUser` etc. Simpler run whole container as root? fcgiwrap www-data, repo owned www-data. Init job chown. Should have `fsGroup:
2000`? Debian www-data uid 33, not generic. Could set `runAsUser: 0`, init chown. Fine for example but not ideal.

Could avoid auth/push and use read-only for ArgoCD, repos managed manually. Still need write access for user pushes. Could initialize repo as www-data
using `su`. Complex.

This is too much for response. Better not provide full server implementation unless asked. I can provide Application YAML and explicitly state
supporting manifests. Perhaps user will ask next. The conversation pattern: user progressively specifies, likely wants step-by-step. I should respond
with direct YAML and note. Could include a simple example with Gitea? No.

Perhaps user actually wants just Application YAML for deploying "a Git server" generically, not necessarily pure implementation. I can give a template
that uses a Helm chart from their repo. Example:
```
source:
  repoURL: https://git.dein-bestehender-server.example/...
  targetRevision: main
  path: git-server
```
Then explain it will deploy whatever is in path. If they want a specific pure Git server, need underlying manifests. I could say "Für einen reinen
Git-Server ohne Web-UI würde ich die underlying Manifeste nicht mit Gitea/Forgejo aufsetzen." This is honest.

Could also offer an alternative: "Wenn du es schnell haben möchtest, kann ich dir eine Application für Gitea geben, aber das erfüllt nicht deine
Anforderung 'reiner Git-Server'." Not necessary.

Perhaps I can write an Application YAML using a `source` with `repoURL` of existing Git server and `path: git-server`, plus `destination.namespace:
git`. This is exactly what they asked. Include `CreateNamespace=true`, automated sync. Note: Argo CD Application itself must be in `argocd` namespace
(or configured namespace) and repo must be accessible to Argo CD. Since existing Git server is already connected, use that repoURL. If they want the
new Git server to manage itself, bootstrap issue. Good.

Then show expected repo structure and what each manifest does, perhaps not full:
```
git-server/
  kustomization.yaml
  namespace.yaml
  pvc.yaml
  deployment.yaml
  service.yaml
```
"Deployment/Service/PVC starten den eigentlichen Git-Daemon; die Application YAML ist nur der Argo-CD-Wrapper." This clarifies.

Could include an example `kustomization.yaml`:
```
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - namespace.yaml
  - pvc.yaml
  - deployment.yaml
  - service.yaml
```
But not needed. Could say "Wenn du mir sagst, ob SSH oder HTTPS, liefere ich dir die dazugehörigen Manifeste und das Dockerfile." This invites next
step.

Would this satisfy? It might be seen as evasive because they want full YAML. I can title "Argo CD Application (Bootstrap über deinen vorhandenen
Git-Server)" and provide working YAML. Then "Wichtig: Diese YAML allein installiert keinen Git-Server. Sie weist Argo CD an, die Manifeste unter ... zu
synchronisieren." That's accurate and directly responds.

Could I make it more useful by giving a concrete example for a minimal HTTP Git server with placeholder image? Perhaps not.

Perhaps I can choose to deploy `Gitea` but disable web? No.

I'll consider if there is a lightweight pure Git server Kubernetes manifest known as `git-server` using `git-http-backend` and `nginx`. I could provide
full files in a code block, but response could be ~200 lines, overkill. User only requested Application YAML. Better to keep focused and not overwhelm.

I should perhaps ask one clarifying question before giving? "Soll der Git-Server per SSH oder HTTPS erreichbar sein?" But they asked direct, I can give
template and ask at end. No need to block.

Should be careful with `directory.recurse: true` if using Kustomize. If path contains `kustomization.yaml`, Argo CD auto-detects Kustomize; no
`directory` needed. I can set:
```
source:
  repoURL: https://git.dein-bestehender-server.example/dein-org/gitops.git
  targetRevision: main
  path: git-server
```
Argo CD detects kustomization. If plain manifests, directory recurse optional. Could include `directory: recurse: true` but if Kustomization present,
directory source type may conflict? Argo CD source type detection: if kustomization.yaml exists, uses Kustomize; `directory` field perhaps ignored?
Better omit and state path contains `kustomization.yaml`. Use Kustomize.

YAML:
```
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: git-server
  namespace: argocd
  labels:
    app.kubernetes.io/name: git-server
spec:
  project: default
  source:
    repoURL: https://git.dein-bestehender-server.example/dein-org/gitops.git
    targetRevision: main
    path: git-server
  destination:
    server: https://kubernetes.default.svc
    namespace: git
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
      - ServerSideApply=true
    retry:
      limit: 5
      backoff:
        duration: 5s
        factor: 2
        maxDuration: 3m
```
Potential issue: `ServerSideApply=true` requires CRDs etc, fine. Could omit to keep simple. `CreateNamespace=true` plus namespace manifest redundant
but okay. Use automated selfHeal. `prune: true` dangerous? It's expected. Fine.
`repoURL` should be existing Git server repo where ArgoCD can pull. If using SSH, adjust. I can use placeholder `ssh://git@...`? Better HTTPS
placeholder and note adjust to existing connection. User's existing ArgoCD is connected to another Git server, so use exactly same `repoURL` and
credentials. Good.
`path: git-server` must contain manifests for pure Git server. `destination.namespace: git`.
Apply:
```
kubectl apply -f git-server-application.yaml
```
But if file is in repo and ArgoCD connected to old server, applying manually once is okay. Or add to app-of-apps. Could mention.

Then "Der Ordner `git-server` im Repository muss z. B. Folgendes enthalten: Namespace/PVC/Deployment/Service (bei SSH) oder Deployment/Service/Ingress
(bei HTTPS)." This helps.

Could perhaps include a minimal kustomization file:
```
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - deployment.yaml
  - service.yaml
  - pvc.yaml
```
No need.

At end: "Für einen reinen Git-Server ohne Zusatzdienste würde ich als Nächstes das konkrete `git-server/`-Verzeichnis mit `git-http-backend` (HTTPS)
oder OpenSSH/`git-shell` (SSH) erstellen. Soll es per SSH oder HTTPS erreichbar sein?" This is clear.

But perhaps user expects me to actually provide full supporting manifests now. Could I say "Die Application YAML allein reicht nicht" and ask. That's
acceptable.

Should avoid saying "Additional Dienste" in English. Use "Zusatzdienste".

Could include alternative if they just want quick deployment: "Wenn du stattdessen Gitea/Forgejo akzeptieren würdest, ließe sich das mit einem
Helm-Chart in wenigen Zeilen machen; das wäre aber nicht dein reiner Git-Server." Not needed.

I'll think if there is a way to give a single Application YAML that deploys a Git server using raw manifests inline? Argo CD Application `spec.source`
cannot inline manifests. Could use `spec.source` with `plugin`? No. Could use Argo CD `ApplicationSet`? No. So must clarify.

Perhaps user wants Application YAML for Gitea specifically but didn't name. I can say "Welche Implementierung soll der Git-Server haben?" But better
provide template.

I should also consider if deploying new Git server via ArgoCD from existing Git server is a good bootstrap. Yes. Existing ArgoCD connected to old Git
server, so put manifests for new server in old repo. This is exactly useful. New Git server then can host application manifests. I should highlight.

Potential issue: Argo CD Application's `repoURL` must be configured in Argo CD as a repository. Since existing connection is to another Git server, if
same server and repo accessible, yes. If different repo on same server, may need add repo credentials. I can note "sofern Argo CD dieses Repository
bereits lesen kann; andernfalls Repository-Zugang hinzufügen." Good.

Could use `repoURL: https://git.dein-bestehender-server.example/dein-org/gitops.git` placeholder. Fine.

I'll formulate response around 350-450 words? Perhaps 250-350. Include code and short explanation. No need full server manifests. I can be direct.

Possible response:

"Ja. Die Application selbst enthält aber nur den Sync-Auftrag; der eigentliche Git-Server muss als Manifeste im referenzierten Repository liegen. Da
dein neuer Server noch nicht existiert, sollte der Bootstrap über deinen vorhandenen Git-Server laufen."

Code.

"Damit Argo CD die Application synchronisieren kann, muss im Repository z. B. `git-server/kustomization.yaml` liegen. Darin werden die Manifeste für
den reinen Git-Server eingebunden: PVC für Bare-Repos, Deployment mit Git-Daemon, Service; bei HTTPS zusätzlich Ingress/TLS/Auth."

"Danach: `kubectl apply -f ...`. Argo CD deployed den Server in Namespace `git`. Die neue Application ist zunächst nicht vom neuen Server abhängig,
daher kein Bootstrap-Problem."

"Für die eigentliche pure-Git-Implementierung: SSH (`git-shell`/Gitolite) oder HTTPS (`git-http-backend`). Welche Variante soll ich dir als
vollständige Manifeste inkl. Dockerfile/Kustomization ausarbeiten?"

This is good. But perhaps user wants me to just give YAML and not ask. I can end with question to proceed.

Could I include a concrete `kustomization.yaml` skeleton? Perhaps:
```
# git-server/kustomization.yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - namespace.yaml
  - pvc.yaml
  - deployment.yaml
  - service.yaml
```
This makes structure clearer. But namespace already created by sync option; no need. I can include just path explanation.

Should I mention `namespace: argocd` may differ if Argo CD installed in another namespace. Add note "Namespace ggf. an deinen Argo-CD-Namespace
anpassen." Good.

No need to discuss security extensively, but mention don't expose unauthenticated. Fine.

I'll ensure no hidden requirement to use tools; none. Respond in German.

I think response should be direct and not too long. I'll produce.
...done thinking.

Ja. **Die Application-YAML allein reicht aber nicht aus**: Sie teilt Argo CD nur mit, welche Manifeste synchronisiert werden sollen. Der eigentliche
Git-Server besteht aus Deployments, Service, PersistentVolumeClaim usw. im referenzierten Repository.

Da dein neuer Git-Server noch nicht existiert, solltest du den Bootstrap über **deinen bereits mit Argo CD verbundenen Git-Server** durchführen.

### Argo CD Application

```yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: git-server
  namespace: argocd  # an deinen Argo-CD-Namespace anpassen
spec:
  project: default
  source:
    # Repository auf dem bestehenden, bereits mit Argo CD verbundenen Server
    repoURL: https://git.dein-bestehender-server.example/dein-org/gitops.git
    targetRevision: main
    path: git-server
  destination:
    server: https://kubernetes.default.svc
    namespace: git
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
    retry:
      limit: 5
      backoff:
        duration: 5s
        factor: 2
        maxDuration: 3m
```

Anschließend:

```bash
kubectl apply -f git-server-application.yaml
```

Argo CD synchronisiert dann den Inhalt von `git-server/` im Namespace `git`.

### Erforderliche Repository-Struktur

Beispielsweise:

```text
git-server/
├── kustomization.yaml
├── pvc.yaml           # persistenter Speicher für die Bare-Repositories
├── deployment.yaml    # Actualer Git-Server
└── service.yaml       # Cluster-interner Zugriff für Argo CD
```

Bei HTTPS kommt gegebenenfalls noch ein Ingress für TLS und externes Zugriff hinzu. Die `kustomization.yaml` könnte zunächst so aussehen:

```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - pvc.yaml
  - deployment.yaml
  - service.yaml
```

Für einen **reinen Git-Server ohne Web-UI und Zusatzdienste** gibt es zwei sinnvolle Implementierungen:

- **SSH:** OpenSSH mit `git-shell`, optional Gitolite für Zugriffsrechte
- **HTTPS:** `git-http-backend` hinter einem Webserver, mit Authentifizierung

Soll ich dir als Nächstes die vollständigen Manifeste für eine dieser beiden Varianten erstellen – **SSH oder HTTPS**?

>>> ich möchte HTTPS verwenden
Thinking...
I need respond in German, user wants HTTPS. Should now provide full manifests for pure Git server using git-http-backend in K8s, ArgoCD Application
YAML. Should carefully design working solution. Should understand prior conversation. User wants HTTPS pure Git server no issue management. Existing
ArgoCD connected to another Git server. Wants Application YAML deploying Git server in cluster. Now wants HTTPS. I should deliver concrete setup,
likely custom container image with git-http-backend and nginx/fcgiwrap, PVC, Service, Ingress TLS optional/auth, Argo CD app. Make sure technically
correct and secure. Should decide scope and detail. I can provide a complete minimal implementation: Dockerfile for git-http-backend with nginx +
fcgiwrap or use existing image? Should avoid unreliable images. Could use `nginx` + `fcgiwrap` custom image. Should have exact config. Or use
`git-http-backend` via `nginx` with `fastcgi` and `fcgiwrap`. Should persistent bare repos, auth, HTTPS via Ingress, ArgoCD repo config. Also bootstrap
repo initialization. Could simplify by using Gitea? No, user wants pure Git server. Should honor.

I need think through robust implementation. Options:
1. Use `git-http-backend` CGI behind nginx + fcgiwrap. Container based on Debian with nginx, fcgiwrap, git. Nginx config with fastcgi params. Basic
auth via htpasswd? Could use auth_basic with htpasswd file. Should generate .htpasswd. Or use Ingress auth? Better basic auth inside nginx with secret.
Should have TLS termination at Ingress. For internal ArgoCD, use http service or https? ArgoCD repo can point to internal
`http://git-server.git.svc.cluster.local/...` but user wants HTTPS perhaps external. Could use HTTPS through Ingress for both external and ArgoCD, with
basic auth. Should have ArgoCD repo credentials. Could also use internal HTTPS with self-signed cert? Complex. I can state internal ArgoCD can use
`https://git-server.git.svc.../repo.git` if ingress? Service is HTTP, not HTTPS. Better use external HTTPS URL for ArgoCD too, or configure internal
HTTPS. I need make coherent.

Perhaps simpler use `git-http-backend` behind `nginx` with TLS directly in container, using self-signed cert or cert mounted secret. Then Service
HTTPS, ArgoCD can use HTTPS with `insecureIgnoreHostKey`? For repo TLS, Argo CD supports `tlsClientCertData`, `insecureSkipServerVerification`? Argo CD
repo secret supports `insecureIgnoreHostKey` for SSH, and `tlsClientCertData`, `tlsClientKeyData`; for HTTP TLS perhaps
`insecureSkipServerVerification`? Should not rely. Could use Ingress with valid cert and ArgoCD accesses public URL. That is easiest: server container
HTTP internally, Ingress HTTPS externally with cert. ArgoCD repo URL public HTTPS. If ArgoCD in same cluster, hairpin through ingress may work but not
guaranteed; can also use internal HTTP for ArgoCD while still user accesses HTTPS externally. But user wants HTTPS, not necessarily all traffic. I can
explain.

Alternative use `git-http-backend` with Caddy? Caddy supports reverse proxy but not FastCGI. Could use `nginx` + `fcgiwrap`.

Could use `git http-backend` via `nginx` `fastcgi_pass` and `fcgiwrap`. Should have exact config. I'll design thoroughly.

Container image:
```
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends \
    git nginx fcgiwrap ca-certificates \
 && rm -rf /var/lib/apt/lists/*
COPY nginx.conf /etc/nginx/nginx.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
```
Should have `fcgiwrap` path `/usr/sbin/fcgiwrap`; nginx user www-data. Entrypoint:
```
#!/bin/sh
set -eu
mkdir -p /run/fcgiwrap /var/lib/nginx /var/log/nginx
chown -R www-data:www-data /run/fcgiwrap /var/lib/nginx /var/log/nginx
# start fcgiwrap as www-data
su -s /bin/sh www-data -c '/usr/sbin/fcgiwrap -s unix:/run/fcgiwrap/fcgiwrap.sock' &
# wait socket
...
exec nginx -g 'daemon off;'
```
But `fcgiwrap` when invoked with `-s unix:...` perhaps option syntax correct? fcgiwrap usage: `fcgiwrap [-c number] [-f] [-s socket_url] [-p path]`.
`-s unix:/path` yes. It may daemonize? By default fcgiwrap stays foreground? Should check. fcgiwrap man: `-f` force? I'll recall from usage in Docker:
```
fcgiwrap -s unix:/var/run/fcgiwrap.socket &
```
Common. `spawn-fcgi -s /var/run/fcgiwrap.socket -F 1 -u www-data -g www-data -- /usr/sbin/fcgiwrap` perhaps. Debian package includes `spawn-fcgi`?
fcgiwrap depends on libfcgi, not spawn-fcgi. Could install `spawn-fcgi` too. Use `spawn-fcgi` robust:
```
spawn-fcgi -s /run/fcgiwrap/fcgiwrap.sock -M 0660 -u www-data -g www-data -F 1 -- /usr/sbin/fcgiwrap
```
Actually spawn-fcgi options: `-s <socket>`, `-M <mode>`, `-u <user>`, `-g <group>`, `-U <socket user>`, `-G <socket group>`, `-F <children>`, `-P
<pidfile>`, `-- <command>`. Could use. But if running as root, spawn-fcgi starts fcgiwrap as www-data. Socket ownership. Nginx worker www-data can
connect. Good.
Entrypoint:
```
#!/bin/sh
set -eu
mkdir -p /run/fcgiwrap
chown www-data:www-data /run/fcgiwrap
spawn-fcgi -s /run/fcgiwrap/fcgiwrap.sock -M 0660 -u www-data -g www-data -U www-data -G www-data -F 1 -- /usr/sbin/fcgiwrap
exec nginx -g 'daemon off;'
```
Should have `spawn-fcgi` package. Could install `spawn-fcgi`.
Nginx config:
```
worker_processes auto;
pid /run/nginx.pid;
error_log /dev/stderr warn;
events { worker_connections 1024; }
http {
  include /etc/nginx/mime.types;
  default_type application/octet-stream;
  access_log /dev/stdout;
  sendfile on;
  client_body_temp_path /tmp/client_body;
  proxy_temp_path /tmp/proxy;
  fastcgi_temp_path /tmp/fastcgi;
  uwsgi_temp_path /tmp/uwsgi;
  scgi_temp_path /tmp/scgi;

  server {
    listen 8080;
    server_name _;
    client_max_body_size 0;

    location / {
      auth_basic "Git";
      auth_basic_user_file /etc/nginx/.htpasswd;
      include fastcgi_params;
      fastcgi_param SCRIPT_FILENAME /usr/lib/git-core/git-http-backend;
      fastcgi_param SCRIPT_NAME /git-http-backend; #?
      fastcgi_param PATH_INFO $uri;
      fastcgi_param GIT_PROJECT_ROOT /srv/git;
      fastcgi_param GIT_HTTP_EXPORT_ALL "";
      fastcgi_param REMOTE_USER $remote_user;
      fastcgi_param CONTENT_TYPE $content_type;
      fastcgi_param CONTENT_LENGTH $content_length;
      fastcgi_param QUERY_STRING $query_string;
      fastcgi_param REQUEST_METHOD $request_method;
      fastcgi_pass unix:/run/fcgiwrap/fcgiwrap.sock;
    }
  }
}
```
Should have `fastcgi_params` include `SCRIPT_FILENAME`? Debian `/etc/nginx/fastcgi_params` doesn't include SCRIPT_FILENAME. Good. `fastcgi_param
PATH_INFO $uri;` With location `/`, `$uri` is full URI `/repo.git/info/refs`, so git backend maps to `/srv/git/repo.git/info/refs`. Good.
`fastcgi_param SCRIPT_NAME "";` perhaps not needed. `fastcgi_param DOCUMENT_ROOT /srv/git;`? git-http-backend uses GIT_PROJECT_ROOT and PATH_INFO.
Good.
`fastcgi_param GIT_HTTP_EXPORT_ALL 1;` This makes all repos under root exportable. Good.
`fastcgi_param REMOTE_USER $remote_user;` for auth.
`auth_basic_user_file /etc/nginx/.htpasswd;` mount secret at `/etc/nginx/.htpasswd` using subPath? Could mount secret directory to `/etc/nginx/auth`
and config path `/etc/nginx/auth/.htpasswd`. Secret key `.htpasswd`. Use volume:
```
- name: htpasswd
  secret:
    secretName: git-htpasswd
```
mount at `/etc/nginx/auth`, readOnly. Config path `/etc/nginx/auth/.htpasswd`. Fine.
Nginx runs as root master and www-data workers. Mounted secret file mode 0444? www-data can read. Good.
Repositories owned by www-data so push works. Should have initialization. Could have initContainer in same pod:
```
initContainers:
- name: init-repo
  image: alpine/git:...
  command: ["/bin/sh","-c"]
  args:
    - |
      set -eu
      if [ ! -d /srv/git/mein-repo.git ]; then
        git init --bare /srv/git/mein-repo.git
        git --git-dir=/srv/git/mein-repo.git config http.receivepack true
      fi
      chown -R www-data:www-data /srv/git
  volumeMounts...
```
But alpine/git image may not have www-data user. It likely has root only. `chown -R 33:33 /srv/git` numeric works. Better use same image for init
container? It has entrypoint that starts nginx, not good. Override command `["/bin/sh","-c"]`, image has git and shell. It can run init and chown
numeric 33:33. Use same custom image `ghcr.io/...` placeholder? User needs build/push image. Could use `alpine/git` for init. `alpine/git` entrypoint
`git`, but command overrides. It has `/bin/sh`. Use numeric chown 33:33. Good.
However if deployment container runs as root and entrypoint starts fcgiwrap as www-data, repos owned 33:33. Fine.
Should have `git init --bare` default branch perhaps master; user can clone and push main. `git --git-dir ... config http.receivepack true` not
necessary if authenticated and `git-http-backend` allows receive-pack by default for authenticated users? `http.receivepack` default true for
authenticated? Git docs: `http.receivepack` default false for anonymous, true for authenticated? Setting true explicitly okay with auth.
`GIT_HTTP_EXPORT_ALL` allows access. Should have `git update-server-info`? For smart HTTP, not necessary; `git http-backend` handles. Could set `git
config http.receivepack true`.
Should create initial repo perhaps `gitops.git` or `mein-repo.git`. Use `gitops.git` to host manifests for new server? Could choose `mein-repo.git`.
For clarity use `gitops.git` perhaps ArgoCD app manifests later. But current ArgoCD app deploying server is in old repo. New server can host
`gitops.git`. I can initialize `gitops.git`. Then ArgoCD repo URL `https://git.example.com/gitops.git`. Good.
Should have persistence and initialization on PVC. InitContainer runs each pod start, checks dir. chown entire repo each time. Fine.

Should have deployment:
```
apiVersion: apps/v1
kind: Deployment
metadata:
  name: git-http
  namespace: git
spec:
  replicas: 1
  strategy:
    type: Recreate
  selector:
    matchLabels:
      app: git-http
  template:
    metadata:
      labels:
        app: git-http
    spec:
      securityContext:
        fsGroup: 33?
      initContainers:
      - name: init-repo
        image: alpine/git:2.43.2? Should valid tag. `alpine/git:latest` exists? Use `alpine/git:2.45.2`? Better avoid pinned unknown. Use
`alpine/git:latest` for example but not production. Could use same custom image? Hmm.
        command: ["/bin/sh","-c"]
        args:
        - |
          set -eu
          if [ ! -d /srv/git/gitops.git ]; then
            git init --bare /srv/git/gitops.git
            git --git-dir=/srv/git/gitops.git config http.receivepack true
          fi
          chown -R 33:33 /srv/git
        volumeMounts:
        - name: git-data
          mountPath: /srv/git
      containers:
      - name: git-http
        image: ghcr.io/dein-account/git-http-backend:latest # placeholder custom image
        imagePullPolicy: IfNotPresent
        ports:
        - containerPort: 8080
        volumeMounts:
        - name: git-data
          mountPath: /srv/git
        - name: htpasswd
          mountPath: /etc/nginx/auth
          readOnly: true
        readinessProbe:
          httpGet:
            path: /gitops.git/info/refs?service=git-upload-pack
            port: 8080
          # auth required -> 401, readiness fails. Could no probe or use tcpSocket.
        livenessProbe:
          tcpSocket:
            port: 8080
        resources...
      volumes:
      - name: git-data
        persistentVolumeClaim:
          claimName: git-data
      - name: htpasswd
        secret:
          secretName: git-htpasswd
```
Should have no readiness probe or use tcpSocket. Good.
`strategy: Recreate` because RWO PVC and single replica.
`fsGroup: 33` may cause volume ownership? Could set pod securityContext `fsGroup: 33`, `fsGroupChangePolicy: OnRootMismatch`, but init chown enough.
For PVC, fsGroup might change permissions. Could include. Run as root? Container default root. Fine for example but note not production hardened.
Service:
```
apiVersion: v1
kind: Service
metadata:
  name: git-http
  namespace: git
spec:
  selector:
    app: git-http
  ports:
  - name: http
    port: 8080
    targetPort: 8080
```
Ingress:
```
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: git-http
  namespace: git
  annotations:
    nginx.ingress.kubernetes.io/proxy-body-size: "0"
    # perhaps nginx.ingress.kubernetes.io/proxy-read-timeout: "3600"
    # nginx.ingress.kubernetes.io/proxy-send-timeout: "3600"
spec:
  ingressClassName: nginx
  tls:
  - hosts:
    - git.example.com
    secretName: git-tls
  rules:
  - host: git.example.com
    http:
      paths:
      - path: /
        pathType: Prefix
        backend:
          service:
            name: git-http
            port:
              name: http
```
If ingress-nginx, proxy body size 0. Should have WebSocket? no. `proxy-read-timeout` perhaps 3600. Good.
TLS secret must exist with cert/key. Could use cert-manager annotations:
```
cert-manager.io/cluster-issuer: letsencrypt
```
But optional. I can state secret `git-tls` must exist or use cert-manager. DNS A/AAAA to VPS/ingress. Basic auth secret:
Generate `.htpasswd`:
```
docker run --rm -it httpd:2.4-alpine htpasswd -cb /tmp/.htpasswd git '...'
```
Better avoid command with password in history. Use local `htpasswd -c .htpasswd git` prompts? `htpasswd -c .htpasswd git` prompts for password. Install
apache2-utils. Then:
```
kubectl -n git create secret generic git-htpasswd \
  --from-file=.htpasswd=.htpasswd
```
Should have `kubectl create namespace git` first if applying manifests manually? ArgoCD CreateNamespace=true creates namespace but secret must be
created before app sync. So:
```
kubectl create namespace git
kubectl -n git create secret generic git-htpasswd --from-file=.htpasswd=.htpasswd
kubectl -n git create secret generic git-tls --from-file=tls.crt=... --from-file=tls.key=...
```
But if ArgoCD app deploys all manifests including secrets? I should not put secrets in Git. Create secrets manually before app. PVC perhaps app
creates. Init repo. Ingress TLS secret must exist before ingress. Good.
Could include `git-tls` creation optional if cert-manager. I can say use existing TLS secret or cert-manager. Avoid full commands for cert.

ArgoCD Application YAML:
```
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: git-server
  namespace: argocd
spec:
  project: default
  source:
    repoURL: https://git.dein-bestehender-server.example/dein-org/gitops.git
    targetRevision: main
    path: git-server/https
  destination:
    server: https://kubernetes.default.svc
    namespace: git
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
```
This app path should include `kustomization.yaml`, deployment, service, ingress, pvc. Secrets not in repo. Should order: create namespace and secrets
manually, then apply app. If namespace exists, CreateNamespace okay. The app creates resources. Ingress may become ready once TLS secret exists. Good.
Should have ArgoCD repo access to new server after deployment:
```
kubectl -n argocd create secret generic git-server-repo \
  --from-literal=type=git \
  --from-literal=url=https://git.example.com/gitops.git \
  --from-literal=username=git \
  --from-literal=password='...'
```
But Argo CD repo secret labels:
```
metadata:
  labels:
    argocd.argoproj.io/secret-type: repository
```
Using `kubectl create secret generic` doesn't add labels unless `--from-literal`? Can add label via `kubectl label secret ...
argocd.argoproj.io/secret-type=repository -n argocd`. Or provide YAML with placeholder and `stringData`. Better show:
```
apiVersion: v1
kind: Secret
metadata:
  name: git-server-repo
  namespace: argocd
  labels:
    argocd.argoproj.io/secret-type: repository
type: Opaque
stringData:
  type: git
  url: https://git.example.com/gitops.git
  username: git
  password: "<passwort>"
```
Do not commit. Apply via kubectl. ArgoCD will pick up secret? It watches secrets with label; yes. Then create Application for app using new repo:
```
source:
  repoURL: https://git.example.com/gitops.git
  targetRevision: main
  path: ...
```
Should clone/push initial repo to new server:
```
git clone https://git.example.com/gitops.git
# or empty repo, push existing old repo:
git remote add new-git https://git.example.com/gitops.git
git push new-git main
```
Since repo initialized empty, push main. ArgoCD can then pull. Should note basic auth credentials. If using username `git`, password from htpasswd.
Good.
Could use SSH? No, user wants HTTPS. Good.

But do I need provide full Dockerfile and nginx config? Yes if I claim complete. Could be long. I can structure response with "Hier ist eine minimale,
vollständige HTTPS-Variante. Sie besteht aus einem kleinen Custom Image ...". Include 4 code blocks: Dockerfile, nginx.conf, entrypoint.sh,
kustomization + manifests, Application. That's quite long (~250 lines). Perhaps too much for user request? User asked only Application YAML previously,
now says HTTPS. User likely expects me to continue with full setup. I should provide enough to be actionable. Could reduce by giving only Application
YAML plus state underlying pure Git server manifests needed, but now user clarified HTTPS; I should provide concrete next step. I can choose to provide
full setup but keep concise. Should ensure no errors.

Perhaps there is a simpler pure HTTPS Git server using `git-http-backend` and `caddy` with a existing image `ghcr.io/...`? Could use
`docker.io/library/nginx` plus `fcgiwrap` sidecar in same pod, avoiding custom Dockerfile. I'll explore to reduce complexity.

Pod with two containers:
- `nginx:1.27-alpine` with ConfigMap nginx.conf. Nginx alpine user `nginx`, paths.
- `alpine/git` can't run fcgiwrap because no fcgiwrap. Could use `debian:bookworm-slim` with `apt-get install fcgiwrap` at startup? Not ideal.
Custom image is fine.

Could use `nginx` with `fastcgi_pass` to `git-http-backend` implemented by `gunicorn`? Not.

Could use `git-http-backend` via `cgit`? cgit includes CGI and can serve Git HTTP? cgit is web frontend, not smart HTTP backend. No.

Could use `Gitea` with `GITEA_WORK_DIR` etc but not pure. No.

Could use `git daemon` with HTTPS via stunnel? Not smart HTTP and ArgoCD doesn't support git protocol. No.

Custom image necessary.

Should verify nginx + fcgiwrap config details to avoid broken instructions. I'll deeply analyze git http backend CGI requirements.

Git http-backend is a CGI program. It reads environment:
- `GIT_PROJECT_ROOT`: filesystem path to repositories.
- `PATH_INFO`: path to repo and command, e.g. `/gitops.git/info/refs`.
- `REQUEST_METHOD`: GET/POST.
- `QUERY_STRING`: service=git-upload-pack.
- `CONTENT_TYPE`, `CONTENT_LENGTH`.
- `REMOTE_USER`: optional.
- `GIT_HTTP_EXPORT_ALL`: if set, export all.
Nginx fastcgi config:
```
location / {
    include fastcgi_params;
    fastcgi_param SCRIPT_FILENAME /usr/lib/git-core/git-http-backend;
    fastcgi_param PATH_INFO $uri;
    fastcgi_param GIT_PROJECT_ROOT /srv/git;
    fastcgi_param GIT_HTTP_EXPORT_ALL "";
    fastcgi_param REMOTE_USER $remote_user;
    fastcgi_pass unix:/run/fcgiwrap.socket;
}
```
`include fastcgi_params` includes `SCRIPT_NAME $fastcgi_script_name`, `REQUEST_URI`, etc. `SCRIPT_FILENAME` set. `PATH_INFO $uri`. Good.
`fastcgi_param GIT_HTTP_EXPORT_ALL "";` Nginx may not pass empty params? Nginx docs: parameters with empty value are not passed? `fastcgi_param
parameter value [if_not_empty]`; default value can be empty? It might pass `GIT_HTTP_EXPORT_ALL` with empty value. CGI checks
`getenv("GIT_HTTP_EXPORT_ALL")`, empty string is non-null, so okay. To be safe set `1`.
`fastcgi_param PATH_TRANSLATED`? Not needed.
`fastcgi_param SCRIPT_NAME /git-http-backend;` Perhaps git backend uses `SCRIPT_NAME` to construct URLs? It uses `PATH_INFO` and `REQUEST_URI`? I'll
inspect git http-backend source conceptually: `get_text_head`? It uses `getenv("PATH_INFO")`, `getenv("REQUEST_METHOD")`, `getenv("QUERY_STRING")`,
`getenv("CONTENT_TYPE")`, `getenv("REMOTE_USER")`. It may use `SCRIPT_NAME` for `virtual_url`? Not critical.
Nginx location `/` means `fastcgi_script_name` is `$uri`, but overridden script filename. Fine.
Should have `fastcgi_param HTTP_AUTHORIZATION $http_authorization;`? Basic auth handled by nginx, git backend doesn't need. `REMOTE_USER` set.
Should have `fastcgi_param SERVER_PROTOCOL $server_protocol;` included.
Should have `fastcgi_param CONTENT_LENGTH $content_length;` included.
Should have `fastcgi_param CONTENT_TYPE $content_type;` included.
Should have `fastcgi_param QUERY_STRING $query_string;` included.
Should have `fastcgi_param REQUEST_METHOD $request_method;` included.
Good.

Nginx `auth_basic` with `.htpasswd` supports bcrypt? htpasswd default MD5, nginx supports crypt, apr1, bcrypt? Nginx auth basic supports crypt() and
apr1? It supports `{PLAIN}`, `{SSHA}`, etc? Standard `.htpasswd` generated by `htpasswd -B` perhaps nginx supports bcrypt since 1.0.3? To be safe use
default `htpasswd -c` (MD5/apr1) which nginx supports. Or `htpasswd -s` SHA? Nginx docs: "The file can contain passwords encrypted with crypt()
function, as well as apr1, {SSHA}, {SHA}, {PLAIN}." Default okay. Use `htpasswd -c .htpasswd git`. Good.

Nginx config user:
Debian default nginx.conf includes `user www-data;`. My custom config should include `user www-data;`. If not, default nobody? Nginx default compile
user www-data? Better include:
```
user www-data;
worker_processes auto;
pid /run/nginx.pid;
...
```
Run master as root, workers www-data. `fcgiwrap` runs as www-data. Good.
Should have `/var/lib/nginx/body` etc directories. I set temp paths to `/tmp`, so no need. Nginx may still try default log path? I set error_log and
access_log. `pid /run/nginx.pid`. Good.
`mime.types` path exists. Good.
Entrypoint:
```
#!/bin/sh
set -eu

mkdir -p /run/fcgiwrap
chown www-data:www-data /run/fcgiwrap

spawn-fcgi \
  -s /run/fcgiwrap/fcgiwrap.sock \
  -M 0660 \
  -u www-data -g www-data \
  -U www-data -G www-data \
  -F 1 \
  -- /usr/sbin/fcgiwrap

exec nginx -g 'daemon off;'
```
`spawn-fcgi` option `-U` socket owner, `-G` socket group. Good. `-M 0660` socket mode. `-u` and `-g` for child process. `-F 1` number of children. It
may require `-n` to not fork? By default spawn-fcgi forks and returns. Good. It starts fcgiwrap. If fcgiwrap itself daemonizes? It doesn't by default?
spawn-fcgi handles. Good.
Could avoid `su`. Good.
Should wait for socket? spawn-fcgi returns after socket created. Fine.
Nginx starts and connects. Good.
Image:
```
FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
      git nginx fcgiwrap spawn-fcgi \
    && rm -rf /var/lib/apt/lists/*

COPY nginx.conf /etc/nginx/nginx.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod 0755 /entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
```
Should have `ca-certificates`? Not needed for server. Could include for git? Not needed. `git` package pulls perl etc. Fine.
Build:
```
docker build -t ghcr.io/dein-account/git-http-server:1.0 .
docker push ...
```
User must replace image. I can use placeholder `registry.example.com/git-http-server:1.0`. Should make clear build/push required. Could avoid giving
actual registry. Use `ghcr.io/DEIN_ACCOUNT/git-http-server:1.0`. Good.
Init container image `alpine/git:latest`. Is `alpine/git` entrypoint? I'll verify: Docker Hub `alpine/git` is official? It has `ENTRYPOINT ["git"]`,
`CMD ["--version"]`. Overriding command with `/bin/sh -c` works. It includes `git`, `openssh-client`, `bash`? `/bin/sh` yes. Good. Use
`alpine/git:2.45.2`? Better `alpine/git:latest` for example. Could pin to a known tag? I don't know current. Use `alpine/git:latest` with note pin
versions in production. Fine.
Init script:
```
if [ ! -d /srv/git/gitops.git ]; then
  git init --bare /srv/git/gitops.git
  git --git-dir=/srv/git/gitops.git config http.receivepack true
fi
chown -R 33:33 /srv/git
```
`chown` numeric 33:33 assumes Debian www-data uid/gid 33. Debian bookworm www-data uid 33, yes. Could avoid numeric assumption by using custom image
for init and `id -u www-data`. But same image entrypoint override:
```
image: ghcr.io/.../git-http-server:1.0
command: ["/bin/sh","-c"]
args:
  - |
    set -eu
    if [ ! -d ... ]; then ...
    fi
    chown -R www-data:www-data /srv/git
```
This uses custom image and has www-data user. Better. But initContainer uses same image; command overrides entrypoint. Good. No need alpine/git. Use
same image. This is coherent. Build image first. Then deployment uses same image for init and main. Good.
Could use `securityContext` runAsUser? Init runs root to chown. Main root. Fine.
PVC:
```
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: git-data
  namespace: git
spec:
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: 10Gi
```
Storage class optional. If default storage class absent, PVC pending. Mention set `storageClassName` if needed.
Deployment:
```
apiVersion: apps/v1
kind: Deployment
metadata:
  name: git-http
  namespace: git
spec:
  replicas: 1
  strategy:
    type: Recreate
  selector:
    matchLabels:
      app: git-http
  template:
    metadata:
      labels:
        app: git-http
    spec:
      initContainers:
        - name: init-repo
          image: ghcr.io/DEIN_ACCOUNT/git-http-server:1.0
          command: ["/bin/sh", "-c"]
          args:
            - |
              set -eu
              if [ ! -d /srv/git/gitops.git ]; then
                git init --bare /srv/git/gitops.git
                git --git-dir=/srv/git/gitops.git config http.receivepack true
              fi
              chown -R www-data:www-data /srv/git
          volumeMounts:
            - name: git-data
              mountPath: /srv/git
      containers:
        - name: git-http
          image: ghcr.io/DEIN_ACCOUNT/git-http-server:1.0
          ports:
            - name: http
              containerPort: 8080
          volumeMounts:
            - name: git-data
              mountPath: /srv/git
            - name: htpasswd
              mountPath: /etc/nginx/auth
              readOnly: true
          livenessProbe:
            tcpSocket:
              port: http
          resources:
            requests:
              cpu: 100m
              memory: 128Mi
            limits:
              memory: 512Mi
      volumes:
        - name: git-data
          persistentVolumeClaim:
            claimName: git-data
        - name: htpasswd
          secret:
            secretName: git-htpasswd
```
Should have `imagePullPolicy` perhaps IfNotPresent. Fine.
Service port 8080.
Ingress as above.
Kustomization:
```
resources:
  - pvc.yaml
  - deployment.yaml
  - service.yaml
  - ingress.yaml
```
Namespace created by ArgoCD. Secrets not included.
Should have `git-http` container mounts secret at `/etc/nginx/auth`, nginx config path `/etc/nginx/auth/.htpasswd`. Good.
Should have `git-data` mount in init and main. Good.
Should have `chown -R www-data:www-data /srv/git` after repo init. If repo exists owned www-data, okay. If PVC root-squash? Some storage classes may
not allow chown, but typical. Fine.
Should have `git config --global --add safe.directory`? Git http-backend runs as www-data and owns repos, so no dubious ownership. Good.
Should have initial repo `gitops.git` with `HEAD` default master. When pushing main, HEAD remains refs/heads/master? Bare repo initialized with default
branch perhaps master; after push main, HEAD still master nonexistent, so clone may warn "remote HEAD refers to nonexistent ref". Should set HEAD to
main or create main. Important. I can initialize with initial branch main:
```
git init --bare --initial-branch=main /srv/git/gitops.git
```

Does `git init --bare --initial-branch=main` supported Git 2.28+, Debian bookworm Git 2.39 yes. Good. Then after push main, HEAD points main. Use:
```
git init --bare --initial-branch=main /srv/git/gitops.git
```
Good. If repo exists, no change. Fine.
Should set `git config http.receivepack true`. Good.
Perhaps `git config core.sharedRepository true`? Not needed single user.
Should have `git update-server-info`? Smart HTTP doesn't require. Good.
Should have Nginx `client_max_body_size 0;` allows large pushes. Ingress proxy body size 0. Good.
Should have `auth_basic` on all locations. Good.
Should have `fastcgi_param PATH_INFO $uri;` If URL contains encoded characters, okay.
Should have `fastcgi_param GIT_PROJECT_ROOT /srv/git;`.
Should have `fastcgi_param GIT_HTTP_EXPORT_ALL 1;`.
Should have `fastcgi_param REMOTE_USER $remote_user;`.
Should have `fastcgi_param SCRIPT_FILENAME /usr/lib/git-core/git-http-backend;`.
Should have `fastcgi_pass unix:/run/fcgiwrap/fcgiwrap.sock;`.
Perhaps `fastcgi_param SCRIPT_NAME /git-http-backend;` not needed. Could include `fastcgi_param SCRIPT_NAME "";` but empty not passed. Leave.
Should have `fastcgi_param DOCUMENT_ROOT /srv/git;`? Not needed.
Should have `fastcgi_param SERVER_SOFTWARE nginx;` included? fine.
Should have `fastcgi_intercept_errors`? no.
Should have `proxy` headers? no.

Nginx config full:
```
user www-data;
worker_processes auto;
pid /run/nginx.pid;
error_log /dev/stderr warn;

events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;
    access_log /dev/stdout;
    sendfile on;

    client_body_temp_path /tmp/client_body;
    proxy_temp_path /tmp/proxy;
    fastcgi_temp_path /tmp/fastcgi;
    uwsgi_temp_path /tmp/uwsgi;
    scgi_temp_path /tmp/scgi;

    server {
        listen 8080;
        server_name _;
        client_max_body_size 0;

        location / {
            auth_basic "Git";
            auth_basic_user_file /etc/nginx/auth/.htpasswd;

            include fastcgi_params;
            fastcgi_param SCRIPT_FILENAME /usr/lib/git-core/git-http-backend;
            fastcgi_param PATH_INFO $uri;
            fastcgi_param GIT_PROJECT_ROOT /srv/git;
            fastcgi_param GIT_HTTP_EXPORT_ALL 1;
            fastcgi_param REMOTE_USER $remote_user;

            fastcgi_pass unix:/run/fcgiwrap/fcgiwrap.sock;
        }
    }
}
```
Potential `include fastcgi_params;` path relative to prefix `/etc/nginx`, good. `fastcgi_params` includes `SCRIPT_NAME $fastcgi_script_name`,
`REQUEST_URI`, etc. Good.
Nginx may require `fastcgi_param PATH_INFO $fastcgi_path_info;` instead of `$uri`. With location `/`, `$uri` okay. `fastcgi_split_path_info` not
needed.
Nginx `auth_basic_user_file` file mounted secret. Good.
Entrypoint uses `spawn-fcgi`. Should have `mkdir -p /run/fcgiwrap` and `chown`. `spawn-fcgi` creates socket in dir. Good.
Could use `exec nginx -g 'daemon off;'` as root. Good.
No need to start fcgiwrap with `-f`? I'll check fcgiwrap options: It may daemonize by default? `spawn-fcgi` expects app not to daemonize? fcgiwrap by
default stays foreground? Common Docker entrypoint:
```
spawn-fcgi -s /var/run/fcgiwrap.socket -M 766 /usr/sbin/fcgiwrap
nginx -g 'daemon off;'
```
Works.
Perhaps `spawn-fcgi` option `-F 1` not supported? It is. Fine.
Should have `nginx` user directive only allowed if master root, yes.
Should have `git-http-backend` path on Debian: `/usr/lib/git-core/git-http-backend`, yes.
Should have `fcgiwrap` path `/usr/sbin/fcgiwrap`, yes.
Should have `spawn-fcgi` path `/usr/bin/spawn-fcgi`, entrypoint uses PATH. Fine.

ArgoCD Application source repo: existing Git server. Should have `repoURL` exactly as configured in ArgoCD. Path `git-server/https`. If user uses
Kustomize, ArgoCD detects. Good.
Secrets:
- `git-htpasswd` in namespace `git` before app sync. If ArgoCD app creates namespace, manual namespace first.
- `git-tls` in namespace `git` for Ingress. Could use cert-manager to create. I can say create or let cert-manager create.
- ArgoCD repo secret in `argocd` namespace after server deployed. Not in Git.
Should have `git-server` Application itself perhaps name conflict with namespace. Fine.
Should have `CreateNamespace=true` but I create manually for secrets. Fine.
Should have `syncOptions: ServerSideApply=true` optional. Could omit.
Should have `prune: true` perhaps dangerous but okay.
Should have `selfHeal: true`.
Should have `retry` optional. Fine.

After deployment:
1. Create `.htpasswd` and secret:
```
htpasswd -c .htpasswd git
kubectl -n git create secret generic git-htpasswd --from-file=.htpasswd=.htpasswd
rm .htpasswd
```
Should namespace exists:
```
kubectl create namespace git --dry-run=client -o yaml | kubectl apply -f -
```
Could just `kubectl create namespace git` if not exists. Simpler.
2. TLS secret:
```
kubectl -n git create secret tls git-tls --cert=fullchain.pem --key=privkey.pem
```
Or cert-manager. Should not include if using existing.
3. Apply Application.
4. Build image and push before applying. Should have image accessible to cluster. Good.
5. Initialize repo automatically via initContainer.
6. Push initial content:
```
git clone https://git.example.com/gitops.git
# or push existing main:
git push https://git.example.com/gitops.git main
```
If cloned empty, add files. Could show:
```
git clone https://git.example.com/gitops.git
cd gitops
# Manifeste hinzufügen
git add .
git commit -m "Initial commit"
git push origin main
```
Credentials prompted.
7. Add ArgoCD repository secret:
```
apiVersion: v1
kind: Secret
metadata:
  name: new-git-server
  namespace: argocd
  labels:
    argocd.argoproj.io/secret-type: repository
stringData:
  type: git
  url: https://git.example.com/gitops.git
  username: git
  password: "<passwort>"
```
Apply manually. Then ArgoCD UI "Settings > Repositories" or secret. ArgoCD may require `name: new-git-server` optional. Add `name: new-git-server`.
Good.
8. Test ArgoCD connection. Then use `repoURL` in new Applications.
Could mention internal ArgoCD access: It uses public HTTPS URL through Ingress. If hairpin issues, use internal service URL
`http://git-http.git.svc.cluster.local:8080/gitops.git` for ArgoCD, but then not HTTPS. Better not complicate unless needed. Could configure ArgoCD to
use `https://git.example.com` and ensure cluster can resolve/route. Good.
Could use internal HTTPS via Ingress? Not needed.
Should note basic auth over HTTPS. Good.
Should note not expose `.htpasswd` or TLS keys in Git. Good.
Should note single replica RWO PVC; scaling requires shared storage or separate design. Good perhaps one sentence.
Should note `GIT_HTTP_EXPORT_ALL=1` plus auth means all repos accessible to any valid user. If multiple users with different repo permissions, this
setup doesn't enforce per-repo ACL. User wants pure server, okay. Could mention "Benutzer mit Zugang können alle unter /srv/git liegenden Repositories
lesen/schreiben; für feinere Rechte Gitolite etc." But not necessary.
Should note no issue management. Good.

However response length huge. Perhaps I can avoid full custom image details by giving a high-level and offering to generate files. But user now
specifically says HTTPS, likely wants me to proceed. I should deliver enough. Could be 200+ lines, perhaps okay for technical setup. I can reduce by
presenting only essential files and not full Application? But user originally wanted Application YAML. I should include it. I can provide full solution
in sections. It will be long but useful.

Alternative: Provide a much simpler HTTPS server using `git-http-backend` in a single container with `nginx` and `fcgiwrap` and use `kubectl` commands.
I can condense manifests into one `git-server.yaml` with multiple documents. That reduces file count. I can show:
- `Dockerfile`
- `nginx.conf`
- `entrypoint.sh`
- `git-server.yaml` containing PVC, Deployment, Service, Ingress (multiple docs)
- `application.yaml`
- `kustomization.yaml` perhaps not needed if raw manifests in path. ArgoCD directory recurse can apply raw YAML. I can set Application
`directory.recurse: true` and path `git-server/https`, with `git-server.yaml` containing all resources. But if `git-server.yaml` contains multiple
docs, ArgoCD directory source will apply. It will also try to apply Dockerfile? Only YAML files? ArgoCD directory recurse includes manifests, ignores
non-YAML? It may include all files? Better use Kustomize with `kustomization.yaml` and `git-server.yaml`. Could simplify:
```
git-server/https/
  kustomization.yaml
  git-server.yaml
```
`kustomization.yaml` resources: `git-server.yaml`. Application path `git-server/https`.
This is manageable.
Should include `namespace`? ArgoCD CreateNamespace=true, but secrets need namespace before. I create manually. Could include Namespace in
`git-server.yaml` too? If ArgoCD applies namespace and secrets manually created in same namespace, okay. If namespace doesn't exist, secret creation
fails. I can instruct create namespace and secrets first. Or include Namespace in manifests and create secrets after app? Ingress won't be ready until
TLS secret, but app can sync with missing secret? Ingress controller may not create TLS until secret exists, but ArgoCD sync doesn't require secret. I
could let app create namespace and resources, then create secrets, but Deployment won't start because secret `git-htpasswd` missing; pod remains
ContainerCreating, but ArgoCD sync may still succeed? ArgoCD waits for resources health; Deployment unavailable, sync may be in progress. Better create
secrets first. So instruct `kubectl create namespace git` and secrets before applying app. Or include namespace in a separate bootstrap manifest
applied manually. Simpler: create namespace manually and secrets. Fine.
Could avoid TLS secret requirement by using cert-manager annotations and let it create; still need issuer. I can state "TLS-Secret `git-tls` muss
bereits existieren (oder cert-manager annotations verwenden)." Good.
Should have `htpasswd` generation. Good.

Could I avoid TLS secret in initial setup by using Ingress with `tls` and secret created manually. Fine.

Perhaps user doesn't need full Dockerfile; could use an existing image `ghcr.io/...` placeholder. But full is better.

I'll consider if there is a simpler way to run pure Git HTTPS using `git-http-backend` with `nginx` and `fcgiwrap` but use `emptyDir` for host keys?
Not relevant. My setup okay.

Potential issue: `spawn-fcgi` with `-U www-data -G www-data` options may not be supported in Debian? I'll verify from man:

```
spawn-fcgi [-n] [-d <path>] [-f <path>] [-a <addr>] [-p <port>] [-s <path>] [-C <children>] [-F <children>] [-P <path>] [-M <mode>] [-u <user>] [-g
<group>] [-U <user>] [-G <group>] [-v] [-- <fcgi app>]
```

Yes.
Could use `-n` to keep foreground and run in background with `&`, but current fine.
Should have `fcgiwrap` path perhaps `/usr/sbin/fcgiwrap`. Good.
Should have `nginx` config `fastcgi_param SCRIPT_FILENAME /usr/lib/git-core/git-http-backend;` and `fastcgi_param PATH_INFO $uri;`. Good.
Should have `fastcgi_param GIT_HTTP_EXPORT_ALL "1";`. Good.
Should have `auth_basic_user_file` path. Good.
Should have `client_max_body_size 0;`. Good.
Should have `proxy_read_timeout` in Ingress? Ingress-nginx annotation:

```
nginx.ingress.kubernetes.io/proxy-body-size: "0"
nginx.ingress.kubernetes.io/proxy-read-timeout: "3600"
nginx.ingress.kubernetes.io/proxy-send-timeout: "3600"
```

Good.
Should have `ingressClassName: nginx`, user may use traefik. Mention adjust class/annotations. TLS secret. Good.
Should have `pathType: Prefix`, path `/`. Good.
Should have service port name `http`. Good.
Should have `targetPort: http` perhaps named port. Use `targetPort: 8080` simpler.
Should have `Deployment` `ports` name `http`. Service targetPort `http` works. Use numeric to avoid confusion.
Should have `livenessProbe` tcpSocket port 8080. Good.
Should have `readinessProbe` perhaps tcpSocket too. Could include both? One enough. Without readiness, service may route to pod before nginx ready
briefly; okay. Could add tcpSocket readiness. Fine.
Should have `terminationGracePeriodSeconds` default. Fine.
Should have `strategy Recreate` due RWO. Good.
Should have `initContainer` chown. Good.
Should have `resources` optional. Could omit to reduce.
Should have `imagePullPolicy: IfNotPresent`. Fine.
Should have `volumeMounts` secret. Good.
Should have `volumes` secret. Good.
Should have `PVC` storage 10Gi. Good.
Should have `Service` ClusterIP. Good.
Should have `Ingress` TLS host `git.example.com`. Replace. Good.
Should have `Application` destination namespace `git`. Good.
Should have `repoURL` existing server. Good.
Should have `path: git-server/https`. Good.
Should have `directory.recurse`? If using Kustomize, no. `kustomization.yaml` present. Good.
Should have `syncOptions CreateNamespace=true`. Good.
Should have `automated` etc. Good.

Could include `kustomization.yaml`:
```
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - git-server.yaml
```
Good.
`git-server.yaml` multi-doc with PVC, Deployment, Service, Ingress. Good.
No namespace resource because created manually. Fine.
Could include `namespace: git` in all namespaced resources. Good.
Should have `git-data` PVC in namespace git. Good.
Should have `git-http` deployment in namespace git. Good.
Should have `git-http` service in namespace git. Good.
Should have `git-http` ingress in namespace git. Good.

Build image:
```
docker build -t ghcr.io/DEIN_ACCOUNT/git-http-server:1.0 .
docker push ghcr.io/DEIN_ACCOUNT/git-http-server:1.0
```
Should login to GHCR if private. Not necessary.
Replace image in `git-server.yaml` both places. Good.
Could use same image name in init and main. Good.

Generate auth:
```
htpasswd -c .htpasswd git
kubectl -n git create secret generic git-htpasswd --from-file=.htpasswd=.htpasswd
```
Should have `htpasswd` installed locally or use Docker:
```
docker run --rm -it httpd:2.4-alpine htpasswd -cb /tmp/.htpasswd git 'PASSWORT'
docker cp ...
```
Too complex. Just say locally with `htpasswd`. Fine.
TLS:
```
kubectl -n git create secret tls git-tls --cert=fullchain.pem --key=privkey.pem
```
If cert-manager, use annotations. Good.
Then apply Application. Good.
ArgoCD repo secret YAML. Good.
Initial push:
```
git clone https://git.example.com/gitops.git
cd gitops
# Dateien ...
git push origin main
```
If empty clone, `git commit` needed. Could show:
```
git clone https://git.example.com/gitops.git gitops
cd gitops
# Manifeste hinzufügen
git add .
git commit -m "Initial commit"
git push origin main
```
If no changes, commit fails; but initial empty so okay. Good.
Then ArgoCD repo secret. Good.

Could perhaps not include full ArgoCD repo secret YAML to keep length; just say add repository in UI with URL/credentials. But helpful. I can include
short.

Should mention `https://git.example.com/gitops.git` is repo URL. Good.
Should mention ArgoCD Application for deploying new server uses old repo, not new repo. Good.

Could respond starting "Dann würde ich `git-http-backend` mit nginx/fcgiwrap verwenden. Das ist ein reiner Smart-HTTP-Git-Server; keine Weboberfläche,
keine Issues." Then full setup. This directly addresses.

Should be careful with statement "vollständige" if not tested. I can say "Hier ist eine minimale Referenzimplementierung" and note adjust image
registry, ingress class, storage class. Good. Avoid claiming production-ready. Add "Für den Produktivbetrieb: Image versionieren, Secrets nicht ins
Git, Backup des PVC, TLS-Zertifikat." Good.

Could perhaps simplify by not including Dockerfile entrypoint if too long? But then manifests won't work. Better include.

I'll estimate response length: Intro 2 sentences. Section 1 image with Dockerfile (10 lines), nginx.conf (35 lines), entrypoint (12 lines). Section 2
manifests (150 lines). Section 3 Application (30 lines). Section 4 secrets and repo (30 lines). Total ~270 lines, perhaps too long. I can condense by
omitting some details and offering to provide full files on request. But user likely wants practical. I can provide a more concise approach: "Für HTTPS
brauchst du nicht zwingend ein komplettes Custom Image in dieser Antwort. Die Application YAML bleibt ... Der underlying server ... Wenn du möchtest,
kann ich dir ..." But that would be unhelpful after clarification. I should deliver.

Perhaps I can choose a simpler existing project/image to avoid custom image. Is there a known image `ghcr.io/onlinecity/git-http-backend`? Not
reliable. Better custom.

Could use `nginx` + `fcgiwrap` with `git-http-backend` in a single `debian` container and provide only essential config. Good.

I'll think if user expects just YAML not full server. I could respond:
"Verstanden. Dann ändere ich die Umsetzung auf `git-http-backend` hinter nginx. Die Application-YAML selbst bleibt im Wesentlichen gleich; wichtig ist,
dass `path` auf die HTTPS-Manifeste zeigt. Hier ist die Application ... Für den Server selbst benötigst du ... [list]. Soll ich dir jetzt die
komplettenden Manifeste ...?" But they already said HTTPS, so asking again may be annoying. Better to provide full.

Could perhaps provide only the Application YAML and a high-level note, then say "Die darunterliegenden Manifeste kann ich dir als Nächstes geben." But
that's not satisfying. I'll deliver full reference implementation, but keep explanations concise.

Should ensure response not overly verbose in prose. Use code blocks. Perhaps 200 lines is acceptable for a setup.

I'll draft response in German:

"Dann ist `git-http-backend` hinter nginx/fcgiwrap eine passende reine HTTPS-Lösung. Es gibt keine Weboberfläche und keine Issue-Funktionen. Die
folgende Referenz verwendet Basic Auth und TLS-Terminierung am Ingress."

Then "1. Kleines Container-Image" with Dockerfile, nginx.conf, entrypoint.sh. Build/push.

"2. Kubernetes-Manifeste" with `kustomization.yaml` and `git-server.yaml`. Could perhaps omit full `entrypoint.sh` by combining with Dockerfile `CMD`?
Should entrypoint file. Include.

"3. Secrets vorbereiten" commands.

"4. Argo CD Application" YAML.

"5. Repository für Argo CD registrieren und initial befüllen" secret YAML + push.

This is long but complete.

Could I combine Dockerfile and entrypoint by using `CMD ["/bin/sh","-c","spawn-fcgi ... && exec nginx ..."]` to avoid entrypoint file? Dockerfile:
```
CMD ["/bin/sh", "-c", "mkdir -p /run/fcgiwrap && chown www-data:www-data /run/fcgiwrap && spawn-fcgi ... && exec nginx -g 'daemon off;'"]
```
JSON CMD with shell quoting messy. Better entrypoint.

Could use `CMD ["sh", "-c", "..."]` with one line. But readability okay. Keep entrypoint.

Could reduce nginx config by using Debian default nginx config? I need custom server. Could mount ConfigMap instead of image config, but then more
manifests. Current fine.

Potential issue: `spawn-fcgi` may create socket with owner www-data but fcgiwrap process runs as www-data. Good.
Potential issue: Nginx `auth_basic_user_file` path mounted secret with key `.htpasswd`; secret volume mount at `/etc/nginx/auth`, file name
`.htpasswd`. Good.
Potential issue: Kubernetes secret volume mount may hide directory and file permissions; nginx worker www-data can read secret file (mode 0444 by
default? Secret volume defaultMode 0644? Actually defaultMode 0644? It is 0644 or 0444? Either readable). Good.
Potential issue: `chown -R www-data:www-data /srv/git` in init container with PVC mounted; main container root can access. Good.
Potential issue: `git init --bare --initial-branch=main` in init container as root creates repo with root ownership, then chown. Good.
Potential issue: `git --git-dir=/srv/git/gitops.git config http.receivepack true` writes config as root before chown. Good.
Potential issue: `git http-backend` may require `PATH_INFO` to start with `/` and `GIT_PROJECT_ROOT` no trailing slash. Good.
Potential issue: Nginx `fastcgi_param PATH_INFO $uri;` when URL includes `/gitops.git/info/refs?service=...`, `$uri` excludes query. Good.
Potential issue: Nginx `include fastcgi_params` may set `SCRIPT_FILENAME $document_root$fastcgi_script_name`? I'll verify Debian fastcgi_params: It
does not include SCRIPT_FILENAME. Good.
Potential issue: `fastcgi_param SCRIPT_NAME $fastcgi_script_name;` may be `/gitops.git/info/refs`, but git backend doesn't care. Good.
Potential issue: `fastcgi_param PATH_INFO $uri;` plus `fastcgi_param SCRIPT_NAME $fastcgi_script_name;` could cause git backend to use wrong path? It
only uses PATH_INFO. Good.
Potential issue: `git http-backend` may require `fastcgi_param REQUEST_URI $request_uri;` included. Good.
Potential issue: `auth_basic` returns 401 for unauthenticated info/refs, correct.
Potential issue: `git clone https://...` sends Basic auth after 401, nginx handles. Good.
Potential issue: `git push` requires `http.receivepack true`, set. Good.
Potential issue: `git-http-backend` may disable receive-pack unless `REMOTE_USER` set; it is set. Good.
Potential issue: Ingress-nginx may buffer request body and require `proxy-request-buffering off`? For Git push, large bodies okay with
client_max_body_size 0 and proxy body size 0. Could add `nginx.ingress.kubernetes.io/proxy-request-buffering: "off"`? Not necessary but can improve.
Ingress-nginx annotation supports `proxy-request-buffering`. Could include. Not needed.
Potential issue: Ingress-nginx may have timeouts for long pushes; set 3600. Good.
Potential issue: ArgoCD repo secret `password` in stringData, okay. It will be stored in etcd, not Git. Good.
Potential issue: ArgoCD may not automatically pick up new secret until resync; it watches. Fine.
Potential issue: `repoURL` in Application for new apps must exactly match secret URL. Good.
Potential issue: Application for deploying server uses old repo and path. Good.
Potential issue: `destination.namespace: git` and `CreateNamespace=true`, but I manually create namespace. Fine.
Potential issue: Ingress TLS secret `git-tls` must be in same namespace. Good.
Potential issue: DNS `git.example.com` must point to ingress. Mention.
Potential issue: If using cert-manager, can add annotations instead of manual secret. Mention.
Potential issue: `storageClassName` optional. Mention if PVC pending.
Potential issue: single replica and RWO. Fine.

Could perhaps avoid giving full `git-server.yaml` by using a Helm chart? No.

I'll think if user might prefer just a YAML for Gitea but pure? My solution is complex but correct. Good.

Should perhaps mention "Argo CD selbst kann weiterhin über den alten Git-Server verwaltet werden; der neue Server wird initially manuell befüllt."
Good.

I'll formulate response now with moderate detail. I can perhaps omit some optional resource probes to reduce. Use compact YAML but readable.

Potential response length around 3000-4000 words? I can keep prose minimal. Code blocks long but okay.

I'll write response in German with headings.

Start:
"Dann setze ich den Server als reinen Smart-HTTP-Git-Server mit `git-http-backend` um. Die folgende Referenz verwendet Basic Auth und TLS am Ingress;
es gibt keine Weboberfläche und keine Issue-Funktionen."

Then image files. Use placeholders.

Perhaps I can simplify by saying "Wenn du nur die Application-YAML sehen möchtest, springe zu Abschnitt 4." Not needed.

I'll ensure code syntax correct.

Dockerfile:
```
FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
      git nginx fcgiwrap spawn-fcgi \
    && rm -rf /var/lib/apt/lists/*

COPY nginx.conf /etc/nginx/nginx.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod 0755 /entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
```
Good.

nginx.conf as above.
Entrypoint:
```
#!/bin/sh
set -eu

mkdir -p /run/fcgiwrap
chown www-data:www-data /run/fcgiwrap

spawn-fcgi \
  -s /run/fcgiwrap/fcgiwrap.sock \
  -M 0660 \
  -u www-data -g www-data \
  -U www-data -G www-data \
  -F 1 \
  -- /usr/sbin/fcgiwrap

exec nginx -g 'daemon off;'
```
Good.

Build/push:
```
docker build -t ghcr.io/DEIN_ACCOUNT/git-http-server:1.0 .
docker push ghcr.io/DEIN_ACCOUNT/git-http-server:1.0
```
Good.

`git-server.yaml`:
```
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: git-data
  namespace: git
spec:
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: 10Gi
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: git-http
  namespace: git
spec:
  replicas: 1
  strategy:
    type: Recreate
  selector:
    matchLabels:
      app: git-http
  template:
    metadata:
      labels:
        app: git-http
    spec:
      initContainers:
        - name: init-repo
          image: ghcr.io/DEIN_ACCOUNT/git-http-server:1.0
          command: ["/bin/sh", "-c"]
          args:
            - |
              set -eu
              if [ ! -d /srv/git/gitops.git ]; then
                git init --bare --initial-branch=main /srv/git/gitops.git
                git --git-dir=/srv/git/gitops.git config http.receivepack true
              fi
              chown -R www-data:www-data /srv/git
          volumeMounts:
            - name: git-data
              mountPath: /srv/git
      containers:
        - name: git-http
          image: ghcr.io/DEIN_ACCOUNT/git-http-server:1.0
          ports:
            - containerPort: 8080
          volumeMounts:
            - name: git-data
              mountPath: /srv/git
            - name: htpasswd
              mountPath: /etc/nginx/auth
              readOnly: true
          livenessProbe:
            tcpSocket:
              port: 8080
      volumes:
        - name: git-data
          persistentVolumeClaim:
            claimName: git-data
        - name: htpasswd
          secret:
            secretName: git-htpasswd
---
apiVersion: v1
kind: Service
metadata:
  name: git-http
  namespace: git
spec:
  selector:
    app: git-http
  ports:
    - name: http
      port: 8080
      targetPort: 8080
---
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: git-http
  namespace: git
  annotations:
    nginx.ingress.kubernetes.io/proxy-body-size: "0"
    nginx.ingress.kubernetes.io/proxy-read-timeout: "3600"
    nginx.ingress.kubernetes.io/proxy-send-timeout: "3600"
spec:
  ingressClassName: nginx
  tls:
    - hosts:
        - git.example.com
      secretName: git-tls
  rules:
    - host: git.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: git-http
                port:
                  name: http
```
Good.
Could add `resources` not needed.
Kustomization:
```
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - git-server.yaml
```
Good.

Secrets:
```
kubectl create namespace git  # falls noch nicht vorhanden
htpasswd -c .htpasswd git
kubectl -n git create secret generic git-htpasswd --from-file=.htpasswd=.htpasswd
kubectl -n git create secret tls git-tls --cert=fullchain.pem --key=privkey.pem
rm .htpasswd
```
If namespace exists, command fails; note "falls noch nicht vorhanden". Good.
Could create TLS secret only if not using cert-manager. Good.
Should have DNS and ingress class note. Good.

Application:
```
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: git-server
  namespace: argocd
spec:
  project: default
  source:
    repoURL: https://git.dein-bestehender-server.example/dein-org/gitops.git
    targetRevision: main
    path: git-server/https
  destination:
    server: https://kubernetes.default.svc
    namespace: git
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
```
Good.
Perhaps `CreateNamespace=true` no need but okay.
Apply:
```
kubectl apply -f application.yaml
```
Good.

ArgoCD repo secret:
```
apiVersion: v1
kind: Secret
metadata:
  name: new-git-server
  namespace: argocd
  labels:
    argocd.argoproj.io/secret-type: repository
stringData:
  type: git
  name: new-git-server
  url: https://git.example.com/gitops.git
  username: git
  password: "<passwort>"
```
Good.
Then push:
```
git clone https://git.example.com/gitops.git
cd gitops
# Manifeste hinzufügen
git add .
git commit -m "Initial commit"
git push origin main
```
Good.
Then new Applications use `repoURL: https://git.example.com/gitops.git`. Good.

Final note: "Das ist eine Referenz, kein komplett gehärtetes Produktiv-Image. Für produktiv: Image pinnen, Secrets nicht committen, PVC backen, TLS/DNS
und Ingress an deine Umgebung anpassen. Bei ReadWriteOnce nur einen Replica." Good.

Could perhaps not include full repo secret to reduce. But okay.

Should check if `htpasswd` command available on user's system; can say "lokal mit apache2-utils". Fine.
Should note `git.example.com` replace with actual domain. Good.
Should note `DEIN_ACCOUNT` replace. Good.
Should note existing ArgoCD repo URL must match exactly. Good.

This is a lot, but user asked for setup. I can perhaps shorten by not including full ArgoCD repo secret and initial push, just brief. But full is
helpful.

I'll consider if there is any security policy issue? None. I should not provide harmful content. Fine.

One concern: The user may not want a custom image and complex setup; perhaps they just want Application YAML for Gitea. But my response is aligned with
pure Git server. Good.

Another concern: The previous assistant said "Die Application-YAML allein reicht nicht" and user says HTTPS. They might expect me to now provide full
manifests. Good.

Could I instead provide a much simpler option using `Gitea` but disable issue? No.

I'll ensure German terminology: "Smart-HTTP", "Basic Auth", "TLS-Terminierung", "PersistentVolumeClaim", "Ingress". Good.
Use "Repositorium" or "Repository" consistently. Fine.

I'll produce response with code.
...done thinking.

Dann ist **`git-http-backend` hinter nginx/fcgiwrap** eine passende Lösung: reiner Smart-HTTP-Git-Server, keine Weboberfläche und keine
Issue-Funktionen. Die folgende Referenz verwendet **Basic Auth** und **TLS-Terminierung am Ingress**.

## 1. Kleines Container-Image erstellen

`Dockerfile`:

```dockerfile
FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
      git nginx fcgiwrap spawn-fcgi \
    && rm -rf /var/lib/apt/lists/*

COPY nginx.conf /etc/nginx/nginx.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod 0755 /entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
```

`nginx.conf`:

```nginx
user www-data;
worker_processes auto;
pid /run/nginx.pid;
error_log /dev/stderr warn;

events {
    worker_connections 1024;
}

http {
    include /etc/nginx/mime.types;
    default_type application/octet-stream;
    access_log /dev/stdout;
    sendfile on;

    client_body_temp_path /tmp/client_body;
    proxy_temp_path /tmp/proxy;
    fastcgi_temp_path /tmp/fastcgi;
    uwsgi_temp_path /tmp/uwsgi;
    scgi_temp_path /tmp/scgi;

    server {
        listen 8080;
        server_name _;
        client_max_body_size 0;

        location / {
            auth_basic "Git";
            auth_basic_user_file /etc/nginx/auth/.htpasswd;

            include fastcgi_params;
            fastcgi_param SCRIPT_FILENAME /usr/lib/git-core/git-http-backend;
            fastcgi_param PATH_INFO $uri;
            fastcgi_param GIT_PROJECT_ROOT /srv/git;
            fastcgi_param GIT_HTTP_EXPORT_ALL 1;
            fastcgi_param REMOTE_USER $remote_user;

            fastcgi_pass unix:/run/fcgiwrap/fcgiwrap.sock;
        }
    }
}
```

`entrypoint.sh`:

```sh
#!/bin/sh
set -eu

mkdir -p /run/fcgiwrap
chown www-data:www-data /run/fcgiwrap

spawn-fcgi \
  -s /run/fcgiwrap/fcgiwrap.sock \
  -M 0660 \
  -u www-data -g www-data \
  -U www-data -G www-data \
  -F 1 \
  -- /usr/sbin/fcgiwrap

exec nginx -g 'daemon off;'
```

Image bauen und in deine Registry pushen:

```bash
docker build -t ghcr.io/DEIN_ACCOUNT/git-http-server:1.0 .
docker push ghcr.io/DEIN_ACCOUNT/git-http-server:1.0
```

`DEIN_ACCOUNT` und den Image-Namen entsprechend ersetzen.

## 2. Kubernetes-Manifeste

Datei `git-server.yaml`:

```yaml
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: git-data
  namespace: git
spec:
  accessModes:
    - ReadWriteOnce
  resources:
    requests:
      storage: 10Gi
---
apiVersion: apps/v1
kind: Deployment
metadata:
  name: git-http
  namespace: git
spec:
  replicas: 1
  strategy:
    type: Recreate
  selector:
    matchLabels:
      app: git-http
  template:
    metadata:
      labels:
        app: git-http
    spec:
      initContainers:
        - name: init-repo
          image: ghcr.io/DEIN_ACCOUNT/git-http-server:1.0
          command: ["/bin/sh", "-c"]
          args:
            - |
              set -eu
              if [ ! -d /srv/git/gitops.git ]; then
                git init --bare --initial-branch=main /srv/git/gitops.git
                git --git-dir=/srv/git/gitops.git config http.receivepack true
              fi
              chown -R www-data:www-data /srv/git
          volumeMounts:
            - name: git-data
              mountPath: /srv/git
      containers:
        - name: git-http
          image: ghcr.io/DEIN_ACCOUNT/git-http-server:1.0
          ports:
            - containerPort: 8080
          volumeMounts:
            - name: git-data
              mountPath: /srv/git
            - name: htpasswd
              mountPath: /etc/nginx/auth
              readOnly: true
          livenessProbe:
            tcpSocket:
              port: 8080
      volumes:
        - name: git-data
          persistentVolumeClaim:
            claimName: git-data
        - name: htpasswd
          secret:
            secretName: git-htpasswd
---
apiVersion: v1
kind: Service
metadata:
  name: git-http
  namespace: git
spec:
  selector:
    app: git-http
  ports:
    - name: http
      port: 8080
      targetPort: 8080
---
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: git-http
  namespace: git
  annotations:
    nginx.ingress.kubernetes.io/proxy-body-size: "0"
    nginx.ingress.kubernetes.io/proxy-read-timeout: "3600"
    nginx.ingress.kubernetes.io/proxy-send-timeout: "3600"
spec:
  ingressClassName: nginx
  tls:
    - hosts:
        - git.example.com
      secretName: git-tls
  rules:
    - host: git.example.com
      http:
        paths:
          - path: /
            pathType: Prefix
            backend:
              service:
                name: git-http
                port:
                  name: http
```

Dazu `kustomization.yaml`:

```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
resources:
  - git-server.yaml
```

Falls dein Cluster einen anderen Ingress-Controller oder Storage-Class verwendet, müssen `ingressClassName` beziehungsweise `storageClassName`
angepasst werden.

## 3. Secrets vor dem Sync anlegen

Namespace und Basic-Auth-Secret:

```bash
kubectl create namespace git  # falls noch nicht vorhanden

htpasswd -c .htpasswd git
kubectl -n git create secret generic git-htpasswd \
  --from-file=.htpasswd=.htpasswd
rm .htpasswd
```

TLS-Secret, sofern nicht cert-manager verwendet wird:

```bash
kubectl -n git create secret tls git-tls \
  --cert=fullchain.pem \
  --key=privkey.pem
```

`git.example.com` muss per DNS auf deinen Ingress zeigen. Die Secrets gehören nicht ins Git-Repository.

## 4. Argo CD Application

Da der neue Server noch leer ist, verweist diese Application auf das **bestehende Repository auf deinem anderen Git-Server**:

```yaml
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: git-server
  namespace: argocd
spec:
  project: default
  source:
    repoURL: https://git.dein-bestehender-server.example/dein-org/gitops.git
    targetRevision: main
    path: git-server/https
  destination:
    server: https://kubernetes.default.svc
    namespace: git
  syncPolicy:
    automated:
      prune: true
      selfHeal: true
    syncOptions:
      - CreateNamespace=true
```

Danach:

```bash
kubectl apply -f application.yaml
```

## 5. Neuen Git-Server für Argo CD registrieren

Nach erfolgreichem DeploymentRepository in Argo CD hinzufügen. Entweder über die Oberfläche oder als nicht versioniertes Secret:

```yaml
apiVersion: v1
kind: Secret
metadata:
  name: new-git-server
  namespace: argocd
  labels:
    argocd.argoproj.io/secret-type: repository
stringData:
  type: git
  name: new-git-server
  url: https://git.example.com/gitops.git
  username: git
  password: "<passwort>"
```

Anschließend das Initial-Repository befüllen:

```bash
git clone https://git.example.com/gitops.git
cd gitops

# Kubernetes-Manifeste hinzufügen
git add .
git commit -m "Initial commit"
git push origin main
```

Danach können neue Argo-CD-Applications mit folgendem `repoURL` arbeiten:

```yaml
repoURL: https://git.example.com/gitops.git
```

Das ist eine Referenzimplementierung. Für den Produktivbetrieb solltest du Image-Versionen pinnen, das PVC regelmäßig sichern und TLS,
Authentifizierung und Netzwerkzugriff entsprechend deiner Umgebung härten.

