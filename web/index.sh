#!/usr/bin/env bash
# Writes the front page of rasbora.rootxploit.io.vn to standard output, with
# one download per published ISO: NAME.iso of SIZE bytes for ARCH, built at
# DATE, in the release directory URL. It loads style.css, site.js, favicon.svg
# and images/ from the site's root.
#
#   web/index.sh [ARCH NAME SIZE DATE URL]...
set -Eeuo pipefail

FINGERPRINT="9010 417C E59E A4CC E377  83C1 B06C 76A4 65B2 EE73"
REPOSITORY="https://github.com/rasbora-os/packaging"
ORGANIZATION="https://github.com/rasbora-os"
SITE="https://rasbora.rootxploit.io.vn"
VERSION="$(awk '$1 == "cutefish-desktop" { print $2 }' "$(dirname "$0")/../versions")"

ARROW='<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M5 12h14"/><path d="m13 6 6 6-6 6"/></svg>'

page_head() {
  cat << EOF
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Rasbora: find anything, even what you asked your agent</title>
<meta name="description" content="Rasbora is a Linux desktop on Debian 13, grown from Cutefish, with Quick Search for apps, settings, sums and your Claude Code and Codex conversations.">
<link rel="icon" href="/favicon.svg" type="image/svg+xml">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,500;12..96,600;12..96,700&amp;family=Inter:wght@400;500;600&amp;family=JetBrains+Mono:wght@400;500&amp;display=swap">
<link rel="stylesheet" href="/style.css">
<script src="/site.js" defer></script>
</head>
<body>
<nav>
<div class="wrap">
<a class="brand" href="#top"><img src="/favicon.svg" alt="">Rasbora</a>
<div class="links">
<a href="#search">Quick Search</a>
<a href="#features">What's new</a>
<a href="#install">Install</a>
<a href="$ORGANIZATION">GitHub</a>
</div>
<a class="button dark lift" href="#install">Download $ARROW</a>
</div>
</nav>
EOF
}

hero() {
  cat << EOF
<header id="top" class="hero wrap">
<a class="pill reveal" href="#features">Quick Search now finds your agent conversations<span>New</span></a>
<h1 class="reveal">Find anything. <em>Even what you asked your agent.</em></h1>
<p class="lead reveal">Rasbora is a Linux desktop on Debian 13, grown from Cutefish. Press
Meta+Space for apps, settings, sums and every Claude Code and Codex conversation on your
computer.</p>
<div class="actions reveal">
<a class="button dark big lift" href="#install">Get Rasbora</a>
<a class="button soft big lift" href="#search">Try Quick Search here</a>
</div>
</header>

<section id="search">
<div class="stage reveal">
<div class="menubar">
<img src="/favicon.svg" alt="">
<b>Desktop</b><span class="dim wide">File</span><span class="dim wide">Edit</span><span class="dim wide">View</span>
<span class="clock">Wed 9:41</span>
</div>
<p class="samples">Type below, or pick one:
<button type="button" data-sample="recipe">recipe</button>
<button type="button" data-sample="csv tests">csv tests</button>
<button type="button" data-sample="dark mode">dark mode</button>
<button type="button" data-sample="1440 / 3">1440 / 3</button>
<button type="button" data-sample="thanh toan">thanh toan</button>
</p>
<div class="panel">
<label>
<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#6b7280" stroke-width="2" stroke-linecap="round" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>
<input id="quick-search" value="dark" placeholder="Quick Search" aria-label="Quick Search" autocomplete="off" spellcheck="false">
</label>
<div id="results" class="results" role="listbox" aria-label="Results"></div>
</div>
<div id="opened" class="opened" hidden></div>
<p class="hint">↑ ↓ to choose · Return to open · a sketch of Quick Search with made-up conversations, running in this page</p>
</div>
</section>
EOF
}

features() {
  cat << EOF
<section id="features" class="block wrap">
<h2>Everything Cutefish was. And then some.</h2>
<p class="intro">Rasbora keeps Cutefish's compositor, toolkit and apps, and adds what we missed every day.</p>
<div class="features">
<div class="tabs" data-tabs role="tablist">
<button type="button" role="tab" aria-selected="true" data-show="feature-conversations"><span class="name">Your agent conversations<span class="tag">New</span></span><span class="about">Search everything you and Claude Code or Codex said, from the terminal or their apps. Return picks up where you left off.</span></button>
<button type="button" role="tab" aria-selected="false" data-show="feature-search"><span class="name">Quick Search<span class="tag">New</span></span><span class="about">Meta+Space for apps, Settings pages and sums, accents or not.</span></button>
<button type="button" role="tab" aria-selected="false" data-show="feature-shortcuts"><span class="name">Shortcuts that run anything<span class="tag">New</span></span><span class="about">Bind any command to any keys in Settings.</span></button>
<button type="button" role="tab" aria-selected="false" data-show="feature-nvidia"><span class="name">At home on NVIDIA<span class="tag">Fixed</span></span><span class="about">A picture on the first boot, and no shader compile on the next.</span></button>
<button type="button" role="tab" aria-selected="false" data-show="feature-control"><span class="name">Agents at the controls<span class="tag">From Cutefish</span></span><span class="about">Let an agent use the computer, after asking, with Stop always in reach.</span></button>
</div>
<div class="view">
<figure id="feature-conversations">
<img src="/images/privacy.png" width="1350" height="1230" alt="Settings, Privacy: the switch that lets Quick Search find Claude Code and Codex conversations">
<figcaption>On by default; one switch in Settings › Privacy turns it off. What it reads stays in memory.</figcaption>
</figure>
<div id="feature-search" class="facts" hidden>
<div class="keys"><kbd>Meta</kbd><span>+</span><kbd class="wide">Space</kbd></div>
<div><b>Apps</b> by name, even half typed</div>
<div><b>Settings pages</b> by what they hold: “dark mode” opens Appearance</div>
<div><b>Sums</b> answered as you type: 1440 / 3 = 480</div>
<div><b>No accents needed</b>: “cai dat” finds “Cài đặt”</div>
</div>
<figure id="feature-shortcuts" hidden>
<img src="/images/shortcuts.png" width="1350" height="1230" alt="Settings, Keyboard Shortcuts, with Show Quick Search on Meta+Space">
<figcaption>Add a shortcut, give it any command, change or delete it later.</figcaption>
</figure>
<div id="feature-nvidia" class="bars" hidden>
<p class="label">GTX 1660 SUPER · driver 595 · shader cache emptied</p>
<p class="note">From start to the first frame</p>
<div class="bar"><div class="legend"><span>Cutefish</span><b>4.1 s</b></div><div class="track"><div class="fill" style="width: 100%"></div></div></div>
<div class="bar"><div class="legend"><span>Rasbora, from the second start</span><b>0.43 s</b></div><div class="track"><div class="fill ours" style="width: 10.5%"></div></div></div>
<p class="after">Linked programs are kept as driver binaries in ~/.cache, and NVIDIA's GBM now gets
the explicit modifier list it needs, so Debian 13's NVIDIA driver no longer leaves a black screen.</p>
</div>
<div id="feature-control" class="dialog" hidden>
<h3>Let “Claude Code” control this computer?</h3>
<p>It will see your screen and use the pointer and keyboard until you stop it with the Stop
button in the menu bar. Using the pointer or keyboard yourself pauses it, and it cannot answer
system dialogs like this one.</p>
<label class="remember"><input type="checkbox">Always allow this app</label>
<div class="choices"><span>Cancel</span><span class="allow">Allow</span></div>
</div>
</div>
</div>
</section>

<section class="block wrap">
<h2>Still all of one piece.</h2>
<p class="intro">Under the new parts is the desktop Cutefish wrote from scratch in C++ and Skia.</p>
<div class="cards">
<div class="lift"><h3>Its own compositor</h3><p>Wayland window management, effects, the menu bar, Dock and lock screen, in one process.</p></div>
<div class="lift"><h3>One native toolkit</h3><p>Files, Settings, Terminal, Calendar and eight more apps share the same controls and the same speed.</p></div>
<div class="lift"><h3>Plain Debian 13</h3><p>apt and every Debian package, with Rasbora's own rebuilt and signed every night.</p></div>
</div>
<img class="shot" src="/images/appearance.png" width="1350" height="1230" alt="Settings, Appearance: light, dark or automatic, and the accent colours" loading="lazy">
</section>
EOF
}

install_section() {
  cat << EOF
<section id="install" class="block wrap install">
<h2>Get Rasbora.</h2>
<p class="intro">Rasbora $VERSION is built from the latest code every night and meant for testing:
nothing here is a stable release yet. <a href="$REPOSITORY/releases">The releases</a> keep the
last few.</p>
<div class="switch" data-tabs role="tablist">
<button type="button" role="tab" aria-selected="true" data-show="install-iso">Live USB</button>
<button type="button" role="tab" aria-selected="false" data-show="install-apt">Debian 13</button>
</div>
<div id="install-iso" class="pair">
<div class="iso">
EOF
  if (( $# == 0 )); then
    echo '<p class="empty">No nightly ISO is published right now. Try again after the next build.</p>'
  else
    echo '<div class="arches" data-tabs role="tablist">'
    local args=("$@") first=1
    while (( $# >= 5 )); do
      echo "<button type=\"button\" role=\"tab\" aria-selected=\"$( ((first)) && echo true || echo false)\" data-show=\"iso-$1\">$1</button>"
      first=0
      shift 5
    done
    echo '</div>'
    set -- "${args[@]}"
    first=1
    while (( $# >= 5 )); do
      iso_file "$first" "$1" "$2" "$3" "$4" "$5"
      first=0
      shift 5
    done
  fi
  cat << EOF
</div>
<div class="check">
<p class="head">Check it before you boot it</p>
<pre><code>sha256sum -c NAME.iso.sha256
gh attestation verify NAME.iso \\
  --repo rasbora-os/packaging</code></pre>
<p>The second line, with the <a href="https://cli.github.com/">GitHub CLI</a> 2.49 or later,
proves the Rasbora workflow built the ISO and nobody changed it since.</p>
</div>
</div>
<div id="install-apt" hidden>
<div class="command">
<pre><code id="apt-commands">sudo curl -fsSLo /etc/apt/keyrings/rasbora.asc \\
  $SITE/debian/rasbora.asc
echo "deb [signed-by=/etc/apt/keyrings/rasbora.asc] $SITE/debian trixie-nightly main" \\
  | sudo tee /etc/apt/sources.list.d/rasbora.list
sudo apt update &amp;&amp; sudo apt install cutefish-desktop</code></pre>
<button type="button" data-copy="apt-commands">Copy</button>
</div>
<p class="key">Check the key with <code>gpg --show-keys /etc/apt/keyrings/rasbora.asc</code>: Rasbora Archive,
ed25519, <code>$FINGERPRINT</code>. Only the build workflow can sign with it.</p>
</div>
<p class="more"><a href="/debian/dists/trixie-nightly/commits">commits</a> lists the commit of every
project the newest build used, <a href="/debian/dists/trixie-nightly/SHA256SUMS">SHA256SUMS</a> the
checksum of every file it made, and each file has a
<a href="$REPOSITORY/attestations">build provenance attestation</a>.</p>
</section>
EOF
}

iso_file() {
  local first="$1" arch="$2" name="$3" size="$4" url="$6" built stamp human who hidden=""
  built="$(date -u -d "$5" '+%B %-d, %Y, %H:%M UTC')"
  stamp="$(date -u -d "$5" '+%Y-%m-%dT%H:%M:%SZ')"
  human="$(awk -v b="$size" 'BEGIN { printf "%.2f GB", b / 1e9 }')"
  case "$arch" in
    amd64) who="PCs with Intel or AMD processors" ;;
    arm64) who="ARM computers" ;;
    *) who="$arch" ;;
  esac
  (( first )) || hidden=" hidden"

  cat << EOF
<div id="iso-$arch"$hidden>
<p class="who">$who</p>
<p class="title display">Rasbora $VERSION nightly</p>
<p class="meta">$human &middot; built <time datetime="$stamp">$built</time></p>
<div class="links">
<a class="button orange lift" href="$url/$name.iso">Download $arch ISO</a>
<a href="$url/$name.iso.sha256">SHA-256</a>
<a href="$url/$name.packages">Package list</a>
</div>
</div>
EOF
}

foot() {
  cat << EOF
<footer>
<div class="wrap top">
<div class="about">
<div class="name display"><img src="/favicon.svg" alt="">Rasbora</div>
<p>A small, quick Linux desktop that finds anything, open source under the BSD-3-Clause licence.</p>
<a class="button light lift" href="#install">Download</a>
</div>
<div class="columns">
<div><b>Get started</b><a href="#install">Download</a><a href="$ORGANIZATION/rasbora/blob/main/docs/building.md">Build from source</a><a href="$ORGANIZATION/rasbora/tree/main/docs">Documentation</a></div>
<div><b>Project</b><a href="$ORGANIZATION">GitHub</a><a href="$ORGANIZATION/rasbora/issues">Report an issue</a><a href="$REPOSITORY/releases">Nightly releases</a></div>
</div>
</div>
<div class="wrap fine">Built and published by <a href="$REPOSITORY/actions">GitHub Actions</a>
from <a href="$REPOSITORY">rasbora-os/packaging</a>. Rasbora is an independently maintained fork of
<a href="https://github.com/cutefishos/cutefish">Cutefish</a> and is not affiliated with or endorsed
by the Cutefish project.</div>
</footer>
</body>
</html>
EOF
}

(( $# % 5 == 0 )) || { echo "Usage: web/index.sh [ARCH NAME SIZE DATE URL]..." >&2; exit 1; }
page_head
hero
features
install_section "$@"
foot
