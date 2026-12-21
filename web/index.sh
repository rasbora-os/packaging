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
# The pages are cached by Cloudflare, so each asset's link changes with its contents.
STYLE="$(sha256sum "$(dirname "$0")/style.css" | cut -c1-12)"
SCRIPT="$(sha256sum "$(dirname "$0")/site.js" | cut -c1-12)"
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
<meta name="description" content="Rasbora is a Linux desktop on Debian 13, grown from Cutefish, with Quick Search for apps, settings, sums and your Claude Code, Codex and OpenCode conversations.">
<link rel="icon" href="/favicon.svg" type="image/svg+xml">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Fraunces:ital,opsz,wght@0,9..144,500;0,9..144,600;1,9..144,500&amp;family=Inter:wght@400;500;600&amp;family=JetBrains+Mono:wght@400;500&amp;display=swap">
<link rel="stylesheet" href="/style.css?$STYLE">
<script src="/site.js?$SCRIPT" defer></script>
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
<a class="button ink lift" href="#install">Download $ARROW</a>
</div>
</nav>
EOF
}

hero() {
  cat << EOF
<header id="top" class="hero wrap">
<a class="kicker reveal" href="#features"><span>New</span>Quick Search now finds your Claude Code, Codex and OpenCode conversations</a>
<h1 class="reveal">Find anything. <em>Even what you asked your agent.</em></h1>
<div class="side reveal">
<p class="lead">Rasbora is a Linux desktop on Debian 13, grown from Cutefish. Press Option+Space for
apps, settings, sums and every Claude Code, Codex and OpenCode conversation on your computer.</p>
<div class="actions">
<a class="button ink big lift" href="#install">Get Rasbora</a>
<a class="button outline big lift" href="#search">Try it below</a>
</div>
</div>
</header>

<section id="search">
<div class="desktop reveal">
<img src="/images/desktop.webp" width="1999" height="1333" alt="The Rasbora desktop: the menu bar, a wallpaper of peach water lilies on teal, and the Dock">
<div class="overlay">
<div class="panel">
<label>
<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="#6b7280" stroke-width="2" stroke-linecap="round" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>
<input id="quick-search" value="dark" placeholder="Quick Search" aria-label="Quick Search" autocomplete="off" spellcheck="false">
<kbd>/</kbd>
</label>
<div id="results" class="results" role="listbox" aria-label="Results"></div>
</div>
<div id="opened" class="opened" hidden></div>
</div>
</div>
<div class="samples">Try:
<button type="button" data-sample="recipe">recipe</button>
<button type="button" data-sample="csv tests">csv tests</button>
<button type="button" data-sample="dark mode">dark mode</button>
<button type="button" data-sample="1440 / 3">1440 / 3</button>
<button type="button" data-sample="thanh toan">thanh toan</button>
<button type="button" data-sample="rate limit">rate limit</button>
</div>
<p class="hint">↑ ↓ to choose, Return to open. A sketch of Quick Search running in this page, with made-up conversations.</p>
<div class="numbers wrap">
<div><b>Option+Space</b><span>from anywhere, for anything</span></div>
<div><b>0.43 s</b><span>to the first frame on NVIDIA, was 4.1 s</span></div>
<div><b>In memory</b><span>is all Quick Search keeps of your conversations</span></div>
</div>
</section>
EOF
}

features() {
  cat << EOF
<section id="features" class="block wrap">
<div class="heading">
<h2>Everything Cutefish was, <em>and then some.</em></h2>
<p>Rasbora keeps Cutefish's compositor, toolkit and apps, and adds what we missed every day.</p>
</div>
<div class="bento">
<div class="tile dark conversations">
<span class="tag">New in Rasbora</span>
<h3>Your agent conversations, one keystroke away</h3>
<p>Search everything you and Claude Code, Codex or OpenCode said, from the terminal or their apps.
Return reopens the conversation where you left off, in the agent's own app (Claude, ChatGPT or
OpenCode Desktop) when it is installed, or in a terminal in its folder. Settings › Privacy picks
the app, the terminal or asking each time for every agent, and one switch turns it all off. The
installer offers each desktop app with its command-line agent.</p>
<img src="/images/privacy.png" width="1766" height="1202" alt="Settings, Privacy: the switch for agent conversations and, for Claude Code, Codex and OpenCode, where each one opens: its app, the terminal or ask each time" loading="lazy">
</div>
<div class="tile peach search">
<span class="tag">New in Rasbora</span>
<h3>Quick Search</h3>
<div class="keys"><kbd>Option</kbd><kbd class="wide">Space</kbd></div>
<ul>
<li>Apps, even half typed</li>
<li>Settings by what they hold</li>
<li>Sums as you type</li>
<li>“cai dat” finds “Cài đặt”</li>
<li>Claude Code, Codex and OpenCode chats</li>
</ul>
</div>
<div class="tile dark nvidia" data-animate>
<span class="tag">New in Rasbora</span>
<h3>Faster on NVIDIA</h3>
<p>Shaders are kept as driver binaries, so every start after the first skips the compiler.</p>
<div class="bar"><div class="legend"><span>Cutefish</span><b>4.1 s</b></div><div class="track"><div class="fill" style="--to: 100%"></div></div></div>
<div class="bar"><div class="legend"><span>Rasbora</span><b>0.43 s</b></div><div class="track"><div class="fill ours" style="--to: 10.5%"></div></div></div>
</div>
<div class="tile control">
<span class="tag">From Cutefish</span>
<h3>Agents at the controls</h3>
<p>Let an agent use the computer, after asking, with Stop always in the menu bar.</p>
<div class="dialog">
<b>Let “Claude Code” control this computer?</b>
<p>It will see your screen and use the pointer and keyboard until you stop it with the Stop
button in the menu bar.</p>
<div class="choices"><span>Cancel</span><span class="allow">Allow</span></div>
</div>
</div>
<div class="tile base">
<span class="tag">From Cutefish</span>
<h3>Still all of one piece</h3>
<p>Its own Wayland compositor and one native C++ and Skia toolkit, on plain Debian 13 with apt, with Clock, Calendar and Photos widgets on the desktop.</p>
<div class="chips"><span>Files</span><span>Settings</span><span>Terminal</span><span>Text Editor</span><span>Preview</span><span>Video Player</span><span>Calendar</span><span>Calculator</span><span>Clock</span><span>Disk Utility</span><span>System Monitor</span></div>
</div>
</div>
</section>
EOF
}

install_section() {
  cat << EOF
<section id="install" class="block wrap install">
<div class="heading">
<h2>Get <em>Rasbora.</em></h2>
<p>Rasbora $VERSION is built from the latest code every night and meant for testing:
nothing here is a stable release yet. <a href="$REPOSITORY/releases">The releases</a> keep the
last few.</p>
</div>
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
<p class="title serif">Rasbora $VERSION nightly</p>
<p class="meta">$human &middot; built <time datetime="$stamp">$built</time></p>
<div class="links">
<a class="button peach lift" href="$url/$name.iso">Download $arch ISO</a>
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
<div class="name serif"><img src="/favicon.svg" alt="">Rasbora</div>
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
