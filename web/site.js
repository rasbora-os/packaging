// The front page's interactive parts: a Quick Search sketch with made-up
// conversations, the feature tabs, the install tabs and the copy button.

const claude = "#d97757";
const codex = "#1f2328";
const opencode = "#2563eb";

const catalog = [
  { section: "Applications", title: "Files", subtitle: "Application", keys: "file manager folders", glyph: "F", color: "#3b82f6", run: "cutefish-filemanager" },
  { section: "Applications", title: "Terminal", subtitle: "Application", keys: "shell console command", glyph: ">", color: "#374151", run: "cutefish-terminal" },
  { section: "Applications", title: "Calendar", subtitle: "Application", keys: "events date", glyph: "17", color: "#ef4444", run: "cutefish-calendar" },
  { section: "Applications", title: "System Monitor", subtitle: "Application", keys: "processes cpu memory task manager", glyph: "~", color: "#0f766e", run: "cutefish-system-monitor" },
  { section: "Applications", title: "Text Editor", subtitle: "Application", keys: "notes write", glyph: "T", color: "#f59e0b", run: "cutefish-text-editor" },
  { section: "Settings", title: "Appearance", subtitle: "Settings › theme, dark mode, accent color", keys: "theme dark mode light accent color", glyph: "A", color: "#06b6d4", run: "cutefish-settings -m appearance" },
  { section: "Settings", title: "Wi-Fi", subtitle: "Settings › wireless, network, password", keys: "wireless wlan network internet password", glyph: "W", color: "#2563eb", run: "cutefish-settings -m wlan" },
  { section: "Settings", title: "Keyboard Shortcuts", subtitle: "Settings › Keyboard", keys: "keys hotkeys custom commands", glyph: "⌘", color: "#6366f1", run: "cutefish-settings -m shortcuts" },
  { section: "Settings", title: "Privacy", subtitle: "Settings › computer control, quick search, conversations", keys: "computer control agents quick search conversations claude codex opencode", glyph: "P", color: "#3b82f6", run: "cutefish-settings -m privacy" },
  { section: "Conversations", title: "Add a dark mode to the recipe app", subtitle: "Claude Code · recipes", keys: "theme css colors toggle", glyph: "✳", color: claude, run: "xdg-open claude://resume?session=0f3a9c21-demo" },
  { section: "Conversations", title: "Đổi tên biến trong module thanh toán", subtitle: "Codex · shop-api", keys: "refactor rename payment checkout", glyph: "◎", color: codex, run: "xdg-open codex://threads/4b81e7d0-demo" },
  { section: "Conversations", title: "Write tests for the CSV importer", subtitle: "Claude Code · ledger", keys: "csv import tests unit parser", glyph: "✳", color: claude, run: "xdg-open claude://resume?session=a92c5e13-demo" },
  { section: "Conversations", title: "Why is the website build slow", subtitle: "Codex · website", keys: "build slow ci cache performance", glyph: "◎", color: codex, run: "xdg-open codex://threads/d17f0b46-demo" },
  { section: "Conversations", title: "Add rate limiting to the gateway", subtitle: "OpenCode · gateway", keys: "rate limit throttle api requests", glyph: "◇", color: opencode, run: "xdg-open opencode://session/ses_demo01" },
];

function fold(text) {
  return text.normalize("NFD").replace(/[̀-ͯ]/g, "").replace(/[đĐ]/g, "d").toLowerCase();
}

function calculate(text) {
  if (!/^[\d\s+\-*/().]+$/.test(text) || !/[+\-*/]/.test(text))
    return null;
  const s = text.replace(/\s+/g, "");
  let at = 0;
  const number = () => {
    if (s[at] === "(") {
      at++;
      const value = sum();
      if (s[at++] !== ")")
        throw new Error();
      return value;
    }
    if (s[at] === "-") {
      at++;
      return -number();
    }
    const match = /^\d+(\.\d+)?/.exec(s.slice(at));
    if (!match)
      throw new Error();
    at += match[0].length;
    return parseFloat(match[0]);
  };
  const product = () => {
    let value = number();
    while (s[at] === "*" || s[at] === "/") {
      const op = s[at++];
      const right = number();
      value = op === "*" ? value * right : value / right;
    }
    return value;
  };
  const sum = () => {
    let value = product();
    while (s[at] === "+" || s[at] === "-") {
      const op = s[at++];
      const right = product();
      value = op === "+" ? value + right : value - right;
    }
    return value;
  };
  try {
    const value = sum();
    return at === s.length && isFinite(value) ? Math.round(value * 1e10) / 1e10 : null;
  } catch {
    return null;
  }
}

function search(query) {
  const words = fold(query.trim()).split(/\s+/).filter(Boolean);
  if (!words.length)
    return [];
  const found = [];
  const value = calculate(query);
  if (value !== null)
    found.push({ section: "Calculator", title: String(value), subtitle: query.trim() + " =", glyph: "=", color: "#ff9f0a", run: "# " + value + " copied to the clipboard" });
  for (const item of catalog) {
    const haystack = " " + fold(item.title + " " + item.keys).replace(/[^a-z0-9]+/g, " ");
    if (words.every((word) => haystack.includes(" " + word)))
      found.push(item);
  }
  return found;
}

function quickSearch() {
  const input = document.querySelector("#quick-search");
  const list = document.querySelector("#results");
  const opened = document.querySelector("#opened");
  if (!input)
    return;
  let found = [];
  let selected = 0;

  const open = (item) => {
    opened.textContent = "$ " + item.run;
    opened.hidden = false;
  };
  const render = () => {
    list.replaceChildren();
    found.forEach((item, i) => {
      if (i === 0 || found[i - 1].section !== item.section) {
        const header = document.createElement("div");
        header.className = "section";
        header.textContent = item.section;
        list.append(header);
      }
      const row = document.createElement("button");
      row.type = "button";
      row.className = "row";
      row.setAttribute("aria-selected", String(i === selected));
      const glyph = document.createElement("span");
      glyph.className = "glyph";
      glyph.style.background = item.color;
      glyph.textContent = item.glyph;
      const text = document.createElement("span");
      text.className = "text";
      for (const [name, value] of [["title", item.title], ["subtitle", item.subtitle]]) {
        const line = document.createElement("span");
        line.className = name;
        line.textContent = value;
        text.append(line);
      }
      row.append(glyph, text);
      row.addEventListener("mouseenter", () => {
        selected = i;
        render();
      });
      row.addEventListener("click", () => open(item));
      list.append(row);
    });
    if (!found.length && input.value.trim()) {
      const none = document.createElement("div");
      none.className = "none";
      none.textContent = "No results for “" + input.value.trim() + "”";
      list.append(none);
    }
  };
  const update = () => {
    found = search(input.value);
    selected = 0;
    opened.hidden = true;
    render();
  };

  input.addEventListener("input", update);
  input.addEventListener("keydown", (event) => {
    if (event.key === "ArrowDown" || event.key === "ArrowUp") {
      event.preventDefault();
      selected = Math.max(0, Math.min(found.length - 1, selected + (event.key === "ArrowDown" ? 1 : -1)));
      render();
    } else if (event.key === "Enter" && found[selected]) {
      open(found[selected]);
    }
  });
  for (const button of document.querySelectorAll("[data-sample]")) {
    button.addEventListener("click", () => {
      input.value = button.dataset.sample;
      update();
      input.focus({ preventScroll: true });
    });
  }
  document.addEventListener("keydown", (event) => {
    if (event.key === "/" && document.activeElement !== input) {
      event.preventDefault();
      input.focus();
      input.select();
    }
  });
  update();
}

// [data-animate] elements get the class "shown" once they scroll into view.
function animateOnView() {
  const seen = new IntersectionObserver((entries) => {
    for (const entry of entries) {
      if (entry.isIntersecting) {
        entry.target.classList.add("shown");
        seen.unobserve(entry.target);
      }
    }
  }, { threshold: 0.4 });
  for (const element of document.querySelectorAll("[data-animate]"))
    seen.observe(element);
}

// Each [data-tabs] group selects one of the elements its buttons name in
// data-show, and hides the others.
function tabs() {
  for (const group of document.querySelectorAll("[data-tabs]")) {
    const buttons = [...group.querySelectorAll("[data-show]")];
    const select = (chosen) => {
      for (const button of buttons) {
        button.setAttribute("aria-selected", String(button === chosen));
        document.getElementById(button.dataset.show).hidden = button !== chosen;
      }
    };
    for (const button of buttons)
      button.addEventListener("click", () => select(button));
  }
}

function copyButtons() {
  for (const button of document.querySelectorAll("[data-copy]")) {
    button.addEventListener("click", async () => {
      try {
        await navigator.clipboard.writeText(document.getElementById(button.dataset.copy).textContent);
        button.textContent = "Copied";
      } catch {
        button.textContent = "Select and copy";
      }
      setTimeout(() => (button.textContent = "Copy"), 1600);
    });
  }
}

// Build times are written in UTC; the reader's browser knows their time zone.
function localTimes() {
  for (const time of document.querySelectorAll("time[datetime]")) {
    time.textContent = new Date(time.dateTime).toLocaleString("en-US", {
      year: "numeric", month: "long", day: "numeric",
      hour: "2-digit", minute: "2-digit", hourCycle: "h23",
    });
  }
}

quickSearch();
tabs();
copyButtons();
localTimes();
animateOnView();
