"use strict";
const {
  controls: items,
  languages: langs,
  paths: files,
  example: source,
} = MerDocs;
const $ = (id) => document.getElementById(id);
const repo = "https://github.com/hacimertgokhan/merui";
const root = repo + "/blob/main/desktop/";
const icons = {
  menu_bar: "M2 4h20v16H2zM2 10h20M5 7h2m3 0h2m3 0h3",
  status_bar: "M3 4h18v16H3zM3 14h18M6 17h5m5 0h2",
  list_view: "M4 6h1m4 0h11M4 12h1m4 0h11M4 18h1m4 0h11",
  timeline:
    "M6 3v5m0 4v5m-2-7a2 2 0 1 0 4 0 2 2 0 1 0-4 0zm0 9a2 2 0 1 0 4 0 2 2 0 1 0-4 0zm8-9h8m-8 9h8",
  carousel: "M6 5h12v14H6zM2 8v8m20-8v8",
  image_viewer:
    "M3 4h18v16H3zM3 17l6-6 4 4 3-3 5 5M17 8a1 1 0 1 1-2 0 1 1 0 0 1 2 0Z",
  zoomOut: "M5 12h14",

  avatar:
    "M22 12a10 10 0 1 1-20 0 10 10 0 1 1 20 0ZM15.5 9a3.5 3.5 0 1 1-7 0 3.5 3.5 0 1 1 7 0ZM5 19c2-6 12-6 14 0",
  tag_input: "M3 3h9l9 9-9 9-9-9zM9 8a1 1 0 1 1-2 0 1 1 0 1 1 2 0Z",
  combobox: "M3 5h18v14H3zM6 9v6m3-3h3m3-1 2 2 2-2",
  notification_center: "M5 10a7 7 0 1 1 14 0v4l2 3H3l2-3zM10 20q2 3 4 0",
  drawer: "M3 4h18v16H3zM13 4v16m3-12h2m-2 4h2",
  data_grid: "M3 4h18v16H3zM3 9h18M3 14h18M9 4v16m6-16v16",
  favorite: "M12 3l3 6 6 1-4.5 4.5 1 6L12 18l-5.5 2.5 1-6L3 10l6-1z",
  trash: "M3 6h18M9 6V3h6v3M6 6l1 15h10l1-15M10 10v7m4-7v7",
  command_palette:
    "M9 9h6v6H9zM9 9H6a3 3 0 1 1 3-3zm6 0V6a3 3 0 1 1 3 3zm0 6h3a3 3 0 1 1-3 3zm-6 0v3a3 3 0 1 1-3-3z",
  breadcrumb: "M3 9h5v6H3zm8-1 4 4-4 4m6-8 4 4-4 4",
  pagination: "M6 8l-4 4 4 4m12-8 4 4-4 4M10 6h4v12h-4z",
  file_picker: "M3 6h7l2 2h9v12H3zM12 17v-6m-3 3 3-3 3 3",
  skeleton: "M3 5h11v2H3zm0 6h18v2H3zm0 6h14v2H3z",
  spinner: "M12 2v4m7-1-3 3m6 4h-4m1 7-3-3m-4 6v-4m-7 1 3-3m-6-4h4M5 5l3 3",
  color_picker:
    "M12 3C7 3 3 7 3 12s4 9 9 9c3 0 3-3 2-4s0-3 2-3h2c5 0 3-11-6-11ZM7 12h.5M10 8h.5M15 8h.5",
  time_picker: "M21 12a9 9 0 1 1-18 0 9 9 0 1 1 18 0ZM12 7v5l4 2",
  stepper: "M5 3h14v18H5zM5 12h14M10 8l2-2 2 2m-4 8 2 2 2-2",
  radio_group:
    "M9 7a3 3 0 1 1-6 0 3 3 0 1 1 6 0ZM6 7h.1M9 17a3 3 0 1 1-6 0 3 3 0 1 1 6 0ZM13 7h8m-8 10h8",
  tree_view: "M3 4h6v5H3zM6 9v9h7m-7-6h7m0-2h7v4h-7zm0 6h7v4h-7z",
  split_view: "M3 4h18v16H3zM12 4v16M7 10l-2 2 2 2m10-4 2 2-2 2",
  folder: "M3 6h7l2 2h9v12H3zM3 11h18",
  file: "M6 3h8l4 4v14H6zM14 3v5h4M9 12h6m-6 4h4",
  date_picker: "M3 6h18v14H3zM3 10h18M8 4v4m8-4v4m-8 7 3 2 5-5",
  calendar: "M3 5h18v16H3zM3 10h18M8 3v4m8-4v4M8 14h1m3 0h1m3 0h1M8 17h1m3 0h1",
  context_menu: "M4 4h16v16H4zM8 8h8M8 12h8M8 16h4",
  popover: "M3 4h18v13h-6l-3 4-3-4H3zM7 9h10m-10 4h6",
  toolbar: "M2 6h20v12H2zM6 10v4m-2-2h4m3 0h2m3-2 3 2-3 2",
  accordion: "M3 5h12m2-1 2 2 2-2M3 12h18M3 18h12m2-1 2 2 2-2",
  newFile: "M12 5v14M5 12h14",
  shareFile: "M12 15V3M7 8l5-5 5 5M5 11H3v10h18V11h-2",
  previous: "M15 5l-7 7 7 7",
  modal: "M3 4h18v16H3zM3 9h18M14 16h4",
  toast: "M6 4h12M5 8h14M3 12h18v8H3zM7 16h10",
  tooltip: "M3 4h18v12h-6l-3 4-3-4H3zM7 10h10",
  tabs: "M3 5h18v14H3zM3 10h18M9 5v5m6-5v5",
  table: "M3 4h18v16H3zM3 9h18M3 14h18M10 9v11",
  sidebar: "M3 4h18v16H3zM10 4v16M6 8h1m-1 4h1m-1 4h1",
  card: "M3 5h18v14H3zM3 10h18M7 14h5",
  badge: "M7 7h10a5 5 0 010 10H7A5 5 0 017 7zm1 5h8",
  profile: "M16 8a4 4 0 11-8 0 4 4 0 018 0zM4 21a8 7 0 0116 0",
  banner: "M3 5h18v14H3zM8 9v3m0 3h.01M12 10h5m-5 4h3",
  stat: "M4 20V10m5 10V4m5 16v-7m5 7V7",
  detail: "M3 7h6m4 0h8M3 12h6m4 0h8M3 17h6m4 0h8",
  overview: "M3 3h7v7H3zM14 3h7v7h-7zM3 14h7v7H3zM14 14h7v7h-7z",
  start: "M12 6Q8 3 2 5v14q6-2 10 1 4-3 10-1V5q-6-2-10 1v14",
  menu: "M3 5h18v14H3zM9 5v14",
  right: "M9 6l6 6-6 6",
  left: "M15 6l-6 6 6 6",
  arrow: "M4 12h16m-6-6 6 6-6 6",
  up: "M6 18 18 6H7m11 0v11",
  moon: "M20.5 15A9 9 0 019 3.5 9 9 0 1020.5 15z",
  sun: "M17 12a5 5 0 11-10 0 5 5 0 0110 0zM12 2v2m0 16v2M2 12h2m16 0h2M5 5l1.5 1.5m11 11L19 19M5 19l1.5-1.5m11-11L19 5",
  button: "M4 4l6 16 2-7 7-2zM13 13l7 7",
  secondary: "M5 6h14q3 0 3 3v6q0 3-3 3H5q-3 0-3-3V9q0-3 3-3zM9 12h6",
  search: "M17 10a7 7 0 11-14 0 7 7 0 0114 0zm-2 5 6 6",
  input:
    "M7 6H4Q2 6 2 8v8q0 2 2 2h3m6-12h7q2 0 2 2v8q0 2-2 2h-7M8 3h4m-2 0v18m-2 0h4",
  password: "M5 10h14v11H5zM8 10V7a4 4 0 018 0v3m-4 5v2",
  check: "M5 3h14q2 0 2 2v14q0 2-2 2H5q-2 0-2-2V5q0-2 2-2zM7 12l3 3 7-7",
  toggle:
    "M8 6h8a6 6 0 010 12H8A6 6 0 018 6zm10.5 6a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z",
  select: "M4 6h8M4 12h6M4 18h8M15 9l3-3 3 3m-6 6 3 3 3-3",
  segments: "M4 6h16q2 0 2 2v8q0 2-2 2H4q-2 0-2-2V8q0-2 2-2zM9 6v12m6-12v12",
  slider: "M2 12h9m7 0h4m-4 0a3.5 3.5 0 11-7 0 3.5 3.5 0 017 0z",
  progress: "M6 9h12a3 3 0 010 6H6a3 3 0 010-6zM6 12h7",
  heading: "M5 4v16m14-16v16M5 12h14",
  label: "M4 8V5h16v3m-8-3v15m-4 0h8",
  section: "M3 5h18M3 11h11M3 17h15",
  divider: "M2 12h20M6 7h12m-12 10h12",
  copy: "M9 9h11v12H9zM5 15H3V3h11v3",
  reset: "M4 4v6h6m-6 0a8 8 0 118 10 8 8 0 01-6-3",
  tick: "M4 12l5 5L20 6",
  close: "M6 6l12 12M18 6 6 18",
  code: "M7 7l-5 5 5 5m10-10 5 5-5 5m-4-13-3 16",
};
const icon = (name) =>
  '<svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round" stroke-linecap="round"><path d="' +
  icons[name] +
  '"/></svg>';
document
  .querySelectorAll("[data-icon]")
  .forEach((e) => (e.innerHTML = icon(e.dataset.icon)));
const pages = [
  { id: "overview", name: "Overview", group: "Documentation" },
  { id: "start", name: "Getting started", group: "Documentation" },
  ...items,
];
const escapeHtml = (s) =>
  String(s)
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;");
function link(p) {
  return `<a href="#${p.id}"><span class="navGlyph" data-category="${p.group}">${icon(p.id)}</span>${p.name}</a>`;
}
$("navigation").innerHTML =
  pages.slice(0, 2).map(link).join("") +
  `<h2>Components <span>${items.length}</span></h2>` +
  items.map(link).join("");
function pref(k, fallback) {
  try {
    return localStorage.getItem("merui." + k) || fallback;
  } catch {
    return fallback;
  }
}
function save(k, v) {
  try {
    localStorage.setItem("merui." + k, v);
  } catch {}
}
let lang = langs.includes(pref("lang")) ? pref("lang") : "Blood",
  full = false,
  active,
  currentCode,
  previewArgs;
const sideLang = $("sideLang");
for (const language of langs) sideLang.add(new Option(language, language));
sideLang.value = lang;
sideLang.onchange = () => {
  lang = sideLang.value;
  save("lang", lang);
  document.querySelectorAll(".langs button")[langs.indexOf(lang)]?.click();
};
const system = matchMedia("(prefers-color-scheme: dark)");
function paint() {
  const dark = pref("appearance", system.matches ? "dark" : "light") === "dark";
  document.documentElement.dataset.theme = dark ? "dark" : "light";
  $("appearance").innerHTML = icon(dark ? "sun" : "moon");
  $("appearance").title = "Use " + (dark ? "light" : "dark") + " mode";
  $("appearance").setAttribute("aria-label", $("appearance").title);
}
$("appearance").onclick = () => {
  save(
    "appearance",
    document.documentElement.dataset.theme === "dark" ? "light" : "dark",
  );
  paint();
};
system.onchange = paint;
paint();
function drawer(show) {
  document.body.classList.toggle("open", show);
  $("menu").setAttribute("aria-expanded", String(show));
  document.querySelector(".right").inert = show;
  if (show) {
    $("searchButton").focus({ preventScroll: true });
    $("navigation")
      .querySelector("[aria-current]")
      ?.scrollIntoView({ block: "nearest" });
  }
}
matchMedia("(max-width:800px)").onchange = () => drawer(false);
$("menu").onclick = () => drawer(!document.body.classList.contains("open"));
$("closeMenu").onclick = $("scrim").onclick = () => {
  drawer(false);
  $("menu").focus();
};
$("docsSidebar").onclick = (e) => {
  if (e.target.closest("a")) drawer(false);
};
const finder = $("finder"),
  query = $("query");
const aliases = {
  input: "text input",
  toggle: "switch",
  check: "check box",
  select: "select popup combo",
  segments: "tabs segmented",
  slider: "range",
  section: "group",
  start: "installation setup windows macos linux rust c++ c# blood",
};
function filter() {
  const q = query.value.trim().toLowerCase();
  const matches = pages.filter((p) =>
    [p.name, p.group, aliases[p.id], p.id].join(" ").toLowerCase().includes(q),
  );
  $("hits").innerHTML =
    matches.map(link).join("") || "<p>No results. Try “slider” or “setup”.</p>";
}
function find() {
  drawer(false);
  query.value = "";
  filter();
  finder.showModal();
  query.focus();
}
$("searchButton").onclick = $("mobileSearch").onclick = find;
$("dismiss").onclick = () => finder.close();
query.oninput = filter;
finder.onclick = (e) => {
  if (e.target === finder || e.target.closest("a")) finder.close();
};
finder.onkeydown = (e) => {
  const links = [...$("hits").querySelectorAll("a")];
  if (e.key === "Enter" && e.target === query) links[0]?.click();
  if (["ArrowDown", "ArrowUp"].includes(e.key)) {
    e.preventDefault();
    (
      links[links.indexOf(e.target) + (e.key === "ArrowDown" ? 1 : -1)] || query
    ).focus();
  }
};
document.querySelector(".skip").onclick = (e) => {
  e.preventDefault();
  $("main").focus();
};
document.onkeydown = (e) => {
  if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === "k") {
    e.preventDefault();
    if (document.querySelector("dialog[open]")) return;
    const trigger = document.querySelector("#stage .commandTrigger");
    if (trigger) trigger.click();
    else find();
  }
  if (e.key === "Escape" && document.body.classList.contains("open")) {
    drawer(false);
    $("menu").focus();
  }
};
if (!/Mac|iPhone|iPad/.test(navigator.platform))
  document.querySelector("kbd").textContent = "Ctrl K";
const macTitle = (title) =>
  '<div class="titlebar"><i aria-hidden="true"></i>' + title + "</div>";
function segmented(labels, index, name) {
  return (
    '<div class="seg" role="group" aria-label="' +
    name +
    '">' +
    labels
      .map(
        (label, i) =>
          '<button aria-pressed="' + (i === index) + '">' + label + "</button>",
      )
      .join("") +
    "</div>"
  );
}
function segmentEvents(container, fn) {
  const buttons = [...container.querySelectorAll("button")];
  buttons.forEach(
    (b, i) =>
      (b.onclick = () => {
        buttons.forEach((el) => el.setAttribute("aria-pressed", el === b));
        fn(i);
      }),
  );
}
function range(label, value) {
  return (
    '<input type="range" aria-label="' +
    label +
    '" min="0" max="100" value="' +
    value +
    '" style="--val:' +
    value +
    '%">'
  );
}
function switcher(label, on) {
  return (
    '<input type="checkbox" role="switch" aria-label="' +
    label +
    '" ' +
    (on ? "checked" : "") +
    ">"
  );
}
function overview() {
  $("main").innerHTML = `<h1>MerUI Desktop</h1>
 <p class="lead">A desktop UI kit for Blood, Rust, C, C++ and C#. Build with AppKit on macOS and Qt 6 on Windows and Linux.</p>
 <div class="wall showcase"><div class="window" id="demo">${macTitle("Workspace")}
 <div class="settings">
 <div class="row">Appearance ${segmented(["System", "Light", "Dark"], 0, "Preview appearance")}</div>
 <div class="row">Show line numbers ${switcher("Show line numbers", true)}</div>
 <div class="row">Zoom level <div class="meter">${range("Zoom level", 65)}<output id="zoom">65%</output></div></div>
 </div>
 <div class="windowFoot"><button class="quiet" id="restore">Restore defaults</button><button id="review" class="blue">Review settings</button></div>
 <div class="review" hidden><span></span><button class="blue">Done</button></div></div></div>
 <div class="caption"><span>Interactive browser preview</span><a href="${root}examples/preferences/main.blood">Blood example ${icon("up")}</a></div>
 <div class="sectionTitle"><h2>Components <small>${items.length}</small></h2><a href="#start">Getting started ${icon("arrow")}</a></div>
 <div class="gallery">${items.map((p) => '<a href="#' + p.id + '"><div class="mini" aria-hidden="true" inert>' + controlMarkup(p, true) + "</div><b>" + p.name + icon("right") + "</b></a>").join("")}</div>
 <p class="muted">Previews use browser controls. Native appearance and keyboard behavior follow the platform toolkit.</p>`;
  const demo = $("demo"),
    slider = demo.querySelector("[type=range]"),
    toggle = demo.querySelector("[role=switch]"),
    review = demo.querySelector(".review");
  segmentEvents(demo.querySelector(".seg"), (i) => {
    if (!i) delete demo.dataset.theme;
    else demo.dataset.theme = i === 1 ? "light" : "dark";
  });
  slider.oninput = () => {
    slider.style.setProperty("--val", slider.value + "%");
    $("zoom").textContent = slider.value + "%";
  };
  $("restore").onclick = () => {
    demo.querySelector(".seg button").click();
    toggle.checked = true;
    slider.value = 65;
    slider.oninput();
  };
  $("review").onclick = () => {
    review.querySelector("span").textContent =
      demo.querySelector("[aria-pressed=true]").textContent +
      " appearance · Line numbers " +
      (toggle.checked ? "on" : "off") +
      " · Zoom " +
      slider.value +
      "%";
    review.hidden = false;
    demo.querySelector(".settings").inert = true;
    demo.querySelector(".windowFoot").inert = true;
    review.querySelector("button").focus();
  };
  review.querySelector("button").onclick = () => {
    review.hidden = true;
    demo.querySelector(".settings").inert = false;
    demo.querySelector(".windowFoot").inert = false;
    $("review").focus();
  };
}
const variants = {
  status_bar: [
    ["Saved", "All changes saved", "12 files"],
    ["Syncing", "Syncing changes", "12 files"],
    ["Offline", "Working offline", "12 files"],
  ],
  avatar: [
    ["Blue", "AL", 0],
    ["Green", "AL", 1],
    ["Orange", "AL", 2],
    ["Red", "AL", 3],
  ],
  card: [
    ["Surface", 0],
    ["Tinted", 1],
    ["Outline", 2],
  ],
  badge: [
    ["Info", "In review", 0],
    ["Success", "Synced", 1],
    ["Warning", "Pending", 2],
    ["Error", "Offline", 3],
  ],
  profile: [
    ["Owner", "AL", "Avery Lee", "Workspace owner"],
    ["Editor", "RM", "Robin Moore", "Design editor"],
    ["Guest", "SK", "Sam Kim", "Guest contributor"],
  ],
  banner: [
    ["Info", "Update available", "Restart to install the new version.", 0],
    ["Success", "Backup complete", "Your files are up to date.", 1],
    [
      "Warning",
      "Storage almost full",
      "Free up space before your next backup.",
      2,
    ],
    ["Error", "Sync paused", "Reconnect to continue syncing.", 3],
  ],
  stat: [
    ["Files", "Files updated", "1,248", "+12% this week"],
    ["Storage", "Storage used", "12 GB", "8 GB remaining"],
    ["Activity", "Active members", "36", "4 joined this week"],
  ],
  detail: [
    ["Backup", "Last backup", "Today, 9:41 AM"],
    ["Version", "App version", "0.9.0"],
    ["Plan", "Subscription", "Studio"],
  ],
};

function monthView(year, month, selected) {
  const first = new Date(year, month, 1);
  const count = new Date(year, month + 1, 0).getDate();
  const title = first.toLocaleDateString("en-US", {
    month: "long",
    year: "numeric",
  });
  let cells = "<span></span>".repeat(first.getDay());
  for (let d = 1; d <= count; d++) {
    const date = year * 10000 + (month + 1) * 100 + d;
    cells += `<button data-day="${date}" aria-label="${title}, day ${d}" aria-pressed="${date === selected}">${d}</button>`;
  }
  return `<div class="monthHead"><strong aria-live="polite">${title}</strong><button aria-label="Previous month" data-step="-1" ${year === 1900 && month === 0 ? "disabled" : ""}>${icon("previous")}</button><button aria-label="Next month" data-step="1" ${year === 9999 && month === 11 ? "disabled" : ""}>${icon("right")}</button></div><div class="days">${[..."SMTWTFS"].map((day) => "<b>" + day + "</b>").join("")}${cells}</div>`;
}

const swatches = [
  "#ef5458",
  "#f48c22",
  "#26a565",
  "#3478f6",
  "#8654d7",
  "#db458f",
];
function clockText(minutes) {
  return [Math.floor(minutes / 60), minutes % 60]
    .map((n) => String(n).padStart(2, "0"))
    .join(":");
}
function pathList(items, index, mini) {
  const paths = items.split("|");
  function branch(parent) {
    return paths
      .map((path, i) => {
        const split = path.lastIndexOf("/");
        if ((split < 0 ? "" : path.slice(0, split)) !== parent) return "";
        const name = escapeHtml(path.slice(split + 1));
        const children = branch(path);
        const leaf = `<button data-path="${i}" aria-pressed="${i === index}">${icon(children ? "folder" : "file")}${name}</button>`;
        if (!children) return `<li>${leaf}</li>`;
        const open = paths[index].startsWith(path + "/");
        return `<li><button class="expandPath" aria-expanded="${open}" aria-label="Toggle ${name}">${icon("right")}</button>${leaf}<ul ${open ? "" : "hidden"}>${children}</ul></li>`;
      })
      .join("");
  }
  if (mini)
    return `<div class="branchMini"><span>${icon("folder")}Workspace</span><span>${icon("file")}Notes</span></div>`;
  return `<ul class="pathList">${branch("")}</ul>`;
}

function tagMarkup(tag) {
  return `<button class="token" aria-label="Remove ${escapeHtml(tag)}">${escapeHtml(tag)}${icon("close")}</button>`;
}
function gridRows(rows, index) {
  return rows
    .map(
      ({ cells, id }) =>
        `<tr data-index="${id}">${cells.map((value, i) => (i ? `<td>${escapeHtml(value)}</td>` : `<td><button aria-pressed="${index === id}">${escapeHtml(value)}</button></td>`)).join("")}</tr>`,
    )
    .join("");
}
function gridData(rows) {
  return rows.split("\n").map((row, id) => ({ id, cells: row.split("|") }));
}

const landscapes = [
  { name: "Alpine", alt: "Blue alpine ridges and pines around a sunlit lake" },
  { name: "Dusk", alt: "A golden sun over layers of coral mountains" },
  { name: "Lunar", alt: "Moonlit mountains reflected in a teal lake" },
];
function mediaMarkup(item, mini) {
  const [source, value] = item.args,
    gallery = item.id === "carousel";
  const paths = source.split("|").map((path) => path.split("/").pop());
  const images = paths
    .map(
      (path, i) =>
        `<img draggable="false" src="${path}" alt="${landscapes[gallery ? i : 2].alt}" aria-hidden="${gallery && i !== value}">`,
    )
    .join("");
  if (mini)
    return `<div class="mediaThumb">${images}${gallery ? "<span>● ○ ○</span>" : icon("search")}</div>`;
  const controls = gallery
    ? `<button aria-label="Previous slide">${icon("previous")}</button><div class="slideDots">${paths.map((_, i) => `<button aria-label="Show ${landscapes[i].name}" aria-pressed="${i === value}"></button>`).join("")}</div><button aria-label="Next slide">${icon("right")}</button>`
    : `<button aria-label="Zoom out">${icon("zoomOut")}</button><button aria-label="Fit image">100%</button><button aria-label="Zoom in">${icon("newFile")}</button>`;
  return `<div class="landscape ${gallery ? "slides" : "viewer"}" role="group" aria-label="${item.name}"><div class="canvasView" tabindex="0" aria-label="${gallery ? "Use arrow keys to change slides" : "Zoom with plus or minus and pan with arrow keys"}">${images}</div><div class="mediaTools">${controls}</div></div>`;
}
function menuMarkup(text, mini) {
  let index = 0;
  return (
    '<div class="windowMenus" role="menubar" aria-label="Window commands">' +
    text
      .split("\n")
      .map((group, i) => {
        const [title, ...actions] = group.split("|");
        return `<div><button role="menuitem" aria-haspopup="menu" aria-expanded="false" tabindex="${i === 0 ? 0 : -1}">${title}</button>${mini ? "" : `<div role="menu" aria-label="${title}" hidden>${actions.map((action) => `<button tabindex="-1" role="menuitem" data-command="${index++}">${action}</button>`).join("")}</div>`}</div>`;
      })
      .join("") +
    "</div>"
  );
}
function controlMarkup(p, mini = false) {
  const [s, x, y] = p.args;
  switch (p.id) {
    case "menu_bar":
      return menuMarkup(s, mini);
    case "status_bar": {
      const state = s.startsWith("Syncing")
        ? "busy"
        : s.startsWith("Working")
          ? "offline"
          : "saved";
      return `<div role="status" class="windowStatus ${state}">${icon(state === "saved" ? "tick" : state === "busy" ? "reset" : "close")}<span>${s}</span><small>${x}</small></div>`;
    }
    case "list_view":
    case "timeline": {
      const time = p.id === "timeline";
      return `<div role="listbox" aria-label="${p.name}" class="chooseRow ${time ? "milestones" : "destinations"}">${s
        .split("|")
        .slice(0, mini ? 3 : undefined)
        .map(
          (label, i) =>
            `<button role="option" tabindex="${i === x ? 0 : -1}" aria-selected="${i === x}" class="${i < x ? "completed" : ""}">${time ? `<i>${icon("tick")}</i>` : icon(["folder", "time_picker", "profile", "favorite"][i])}${label}${time ? "" : icon("tick")}</button>`,
        )
        .join("")}</div>`;
    }
    case "carousel":
    case "image_viewer":
      return mediaMarkup(p, mini);
    case "avatar":
      return `<span class="avatar soloAvatar tone-${x}">${s}</span>`;
    case "tag_input":
      return `<div class="tagBox">${x.split("|").map(tagMarkup).join("")}${mini ? "" : `<input type="text" aria-label="${s}" placeholder="${s}" maxlength="48">`}</div>`;
    case "combobox":
      if (mini)
        return `<span class="dateChip">${x.split("|")[y]}${icon("select")}</span>`;
      return `<div class="comboDemo"><label for="comboText">${s}</label><div><input id="comboText" role="combobox" aria-controls="choices" aria-expanded="false" aria-autocomplete="list" autocomplete="off" maxlength="48" value="${x.split("|")[y]}"><button aria-label="Show options" tabindex="-1">${icon("select")}</button></div><div id="choices" role="listbox" aria-label="${s}" hidden></div></div>`;
    case "notification_center":
    case "drawer": {
      const inbox = p.id === "notification_center",
        items = (inbox ? x : y).split("|"),
        heading = inbox ? "Notifications" : x;
      const symbols = inbox
        ? ["tick", "tooltip", "reset"]
        : ["time_picker", "profile", "favorite", "trash"];
      const launch = `<button class="panelTrigger quiet">${icon(p.id)}${s}${inbox ? `<span>${items.length}</span>` : ""}</button>`;
      if (mini) return launch;
      return `${launch}<div class="panelShade" hidden><section role="dialog" aria-label="${heading}" class="slidePanel ${inbox ? "inbox" : ""}"><div><strong>${heading}</strong><button aria-label="Close panel">${icon("close")}</button></div>${items.map((item, i) => `<button class="panelItem">${icon(symbols[i])}${item}${inbox ? '<i aria-label="Unread"></i>' : icon("right")}</button>`).join("")}</section></div>`;
    }
    case "data_grid": {
      const rows = gridData(x);
      return `<table class="fileList sortGrid" aria-label="Projects"><thead><tr>${s
        .split("|")
        .map(
          (h) =>
            `<th aria-sort="none"><button>${h}${mini ? "" : '<span aria-hidden="true">↕</span>'}</button></th>`,
        )
        .join(
          "",
        )}</tr></thead><tbody>${gridRows(mini ? rows.slice(0, 3) : rows, y)}</tbody></table>`;
    }
    case "command_palette": {
      const shortcut = /Mac|iPhone|iPad/.test(navigator.platform)
        ? "⌘ K"
        : "Ctrl K";
      return (
        `<button class="commandTrigger quiet">${icon("search")}${s}<kbd>${shortcut}</kbd></button>` +
        (mini
          ? ""
          : `<dialog class="commands" aria-label="Command palette"><div class="commandSearch">${icon("search")}<input autofocus type="text" role="combobox" aria-label="Search commands" aria-expanded="true" aria-controls="commandList" aria-autocomplete="list" placeholder="Search commands" autocomplete="off"><button aria-label="Close palette">Esc</button></div><div id="commandList" role="listbox" aria-label="Commands"></div><p hidden>No matching commands</p><footer><span>↑ ↓ &nbsp; Navigate</span><span>↵ &nbsp; Run command</span></footer></dialog>`)
      );
    }
    case "breadcrumb":
      return `<div class="trail" role="group" aria-label="Location">${s
        .split("|")
        .map(
          (text, i) =>
            (i ? icon("right") : "") +
            `<button aria-current="${i === x ? "location" : "false"}">${text}</button>`,
        )
        .join("")}</div>`;
    case "pagination":
      return `<div class="pager"><button class="quiet" aria-label="Previous page">${icon("previous")}</button><span><b>${x}</b> of ${s}</span><button class="quiet" aria-label="Next page">${icon("right")}</button></div>`;
    case "file_picker":
      return `<div class="fileChoice"><button class="quiet">${icon("folder")}${s}</button>${mini ? "" : '<input type="file" hidden><output>No file selected</output>'}</div>`;
    case "skeleton":
    case "spinner": {
      const skeleton = p.id === "skeleton";
      const pending = skeleton
        ? `<div class="ghostLines" role="status" aria-label="Loading">${"<i></i>".repeat(s)}</div>`
        : `<div class="syncWheel" role="status"><i></i>${s}</div>`;
      return `<div class="loadExample">${pending}${mini ? "" : `<div class="finished" hidden>${icon("tick")}${skeleton ? "Document ready" : "Files synced"}</div>`}</div>`;
    }
    case "color_picker": {
      const hex = "#" + x.toString(16).padStart(6, "0");
      return `<div class="paintPanel">${mini ? "" : `<label>${s}<output>${hex.toUpperCase()}</output><input type="color" value="${hex}" aria-label="Custom color"></label>`}<div>${swatches.map((c) => `<button style="--chip:${c}" data-hex="${c}" aria-pressed="${c === hex}" aria-label="${c}"></button>`).join("")}</div></div>`;
    }
    case "time_picker":
      return mini
        ? `<span class="dateChip">${icon("time_picker")}${clockText(x)}</span>`
        : `<label class="dateLine clockLine">${icon("time_picker")}${s}<input type="time" required value="${clockText(x)}"></label>`;
    case "stepper":
      return `<div class="counter">${s}<output>${p.args[3]}</output><div><button aria-label="Increase">${icon("right")}</button><button aria-label="Decrease">${icon("right")}</button></div></div>`;
    case "radio_group":
      return `<div class="quality" role="radiogroup" aria-label="Export quality">${s
        .split("|")
        .map(
          (name, i) =>
            `<label><input type="radio" name="quality" value="${i}" ${i === x ? "checked" : ""}>${name}</label>`,
        )
        .join("")}</div>`;
    case "tree_view":
      return pathList(s, x, mini);
    case "split_view":
      return `<div class="twoPane" style="--position:${y}%"><div>${icon("folder")}<span>${s}</span></div><span role="separator" tabindex="0" aria-label="Pane width" aria-orientation="vertical" aria-valuemin="15" aria-valuemax="85" aria-valuenow="${y}"></span><div>${icon("file")}<span>${x}</span></div></div>`;
    case "date_picker": {
      const iso = String(x).replace(/(....)(..)(..)/, "$1-$2-$3");
      return mini
        ? `<span class="dateChip">${icon("calendar")} Jan 18, 2027</span>`
        : `<label class="dateLine">${s}<input type="date" value="${iso}" min="1900-01-01" max="9999-12-31" required></label>`;
    }
    case "calendar":
      return mini
        ? '<div class="dayTile"><b>JAN</b>18</div>'
        : `<div class="monthView">${monthView(Math.floor(s / 10000), (Math.floor(s / 100) % 100) - 1, s)}</div>`;
    case "context_menu":
    case "popover": {
      const menu = p.id === "context_menu";
      const content = menu
        ? x
            .split("|")
            .map(
              (label, i) =>
                `<button role="menuitem" tabindex="-1">${icon(["up", "copy", "input"][i])}${label}</button>`,
            )
            .join("")
        : `<strong>${x}</strong><span>${y}</span>`;
      return `<div class="anchorDemo">${mini ? "" : `<button class="quiet" aria-controls="flyout" aria-expanded="false" aria-haspopup="${menu ? "menu" : "dialog"}">${icon(menu ? "start" : "tick")}${s}</button>`}<div class="flyout" role="${menu ? "menu" : "dialog"}" aria-label="${s}" ${mini ? "" : 'id="flyout" tabindex="-1" hidden'}>${content}</div></div>`;
    }
    case "toolbar":
      return `<div role="toolbar" aria-label="Document" class="actionStrip">${s
        .split("|")
        .map(
          (label, i) =>
            `<button tabindex="${i ? -1 : 0}">${icon(["newFile", "copy", "shareFile"][i])}${label}</button>`,
        )
        .join("")}</div>`;
    case "accordion":
      return `<details class="fold" ${mini || y ? "open" : ""}><summary>${icon("right")}${s}</summary><div>${x}</div></details>`;
    case "modal":
      if (mini)
        return '<div class="sheetMini">Publish changes?<div><span>Cancel</span><span>Publish</span></div></div>';
      return `<button class="blue">${s}</button><dialog class="demoSheet" aria-labelledby="question" aria-describedby="explanation"><form method="dialog"><img src="merui.png" alt=""><strong id="question">${x}</strong><p id="explanation">${y}</p><div><button value="cancel" class="quiet" autofocus>Cancel</button><button value="confirm" class="blue">${p.args[3]}</button></div></form></dialog>`;
    case "toast":
      return `<div class="feedback">${mini ? "" : '<button class="blue">' + s + "</button>"}<span class="bubble" role="status" ${mini ? "" : "hidden"}>✓ &nbsp;${x}</span></div>`;
    case "tooltip":
      return `<div class="feedback"><button class="quiet" aria-describedby="exportHint">${s}</button><span id="exportHint" role="tooltip" ${mini ? "" : "hidden"}>${x}</span></div>`;
    case "tabs":
    case "sidebar": {
      const rail = p.id === "sidebar";
      return `<div class="pages ${rail ? "rail" : "tabPages"}"><div role="tablist" aria-label="${p.name}" aria-orientation="${rail ? "vertical" : "horizontal"}">${s
        .split("|")
        .map(
          (label, i) =>
            `<button role="tab" id="${p.id}-${i}" aria-controls="${p.id}-page" aria-selected="${i === y}" tabindex="${i === y ? 0 : -1}">${rail ? icon(["overview", "profile", "divider"][i]) : ""}${label}</button>`,
        )
        .join(
          "",
        )}</div><div role="tabpanel" id="${p.id}-page" aria-labelledby="${p.id}-${y}">${x.split("|")[y]}</div></div>`;
    }
    case "table":
      return `<table class="fileList" aria-label="Files"><thead><tr>${s
        .split("|")
        .map((h) => "<th>" + h + "</th>")
        .join("")}</tr></thead><tbody>${x
        .split("\n")
        .map(
          (row, i) =>
            `<tr>${row
              .split("|")
              .map((cell, j) =>
                j
                  ? "<td>" + cell + "</td>"
                  : `<td><button aria-pressed="${i === y}">${cell}</button></td>`,
              )
              .join("")}</tr>`,
        )
        .join("")}</tbody></table>`;
    case "card":
      return `<div class="surface design-${y}"><strong>${s}</strong><span>${x}</span><progress max="100" value="60" aria-label="Storage used"></progress>${mini ? "" : '<label class="row">Sync automatically' + switcher("Sync automatically", p.args[3] ?? 1) + "</label>"}</div>`;
    case "badge":
      return `<span class="pill tone-${x}">${s}</span>`;
    case "profile":
      return `<div class="profileLine"><span class="avatar">${s}</span><div><strong>${x}</strong><span>${y}</span></div></div>`;
    case "banner":
      return `<div class="notice tone-${y}"><strong>${s}</strong><span>${x}</span></div>`;
    case "stat":
      return `<div class="surface statTile"><span>${s}</span><strong>${x}</strong><span>${y}</span></div>`;
    case "detail":
      return `<div class="pair"><span>${s}</span><strong>${x}</strong></div>`;
    case "button":
    case "secondary":
      return (
        '<button class="' +
        (p.id === "button" ? "blue" : "quiet") +
        '">' +
        s +
        "</button>"
      );
    case "check":
      return (
        '<label class="check"><input type="checkbox" checked>' + s + "</label>"
      );
    case "toggle":
      return '<label class="row">' + s + switcher(s, x) + "</label>";
    case "slider":
      return '<label class="row">' + s + range(s, x) + "</label>";
    case "segments":
      return segmented(s.split("|"), x, p.name);
    case "select":
      return (
        '<label class="row">' +
        s +
        "<select>" +
        x
          .split("|")
          .map(
            (v, i) =>
              "<option " + (i === y ? "selected" : "") + ">" + v + "</option>",
          )
          .join("") +
        "</select></label>"
      );
    case "progress":
      return (
        '<progress aria-label="Task progress" max="100" value="' +
        s +
        '"></progress>'
      );
    case "divider":
      return '<div class="rule"><span>General</span><hr><span>Advanced</span></div>';
    case "heading":
    case "section":
    case "label":
      return '<span class="sample ' + p.id + '">' + s + "</span>";
    default:
      return (
        '<div class="field">' +
        (p.id === "search" ? icon("search") : "") +
        '<input autocomplete="off" type="' +
        (p.id === "input" ? "text" : p.id) +
        '" aria-label="' +
        s +
        '" placeholder="' +
        s +
        '"></div>'
      );
  }
}
function highlight(text) {
  const re =
    /(\/\/[^\n]*|c?"(?:[^"\\]|\\.)*"|\b(?:int|int32_t|char|auto|var|let|mut|void|pub|fn|loop|break|return|namespace|provide|defer|unsafe|mod|use|using|if|while|try|finally)\b|\b\d+\b|\b(?:Desktop|Window|MerUI|merui)\b)/g;
  return text
    .split(re)
    .map((t, i) =>
      i % 2
        ? '<span class="' +
          (t.startsWith("//")
            ? "comment"
            : t.includes('"')
              ? "str"
              : /^\d/.test(t)
                ? "num"
                : /Desktop|Window|[Mm]er/i.test(t)
                  ? "type"
                  : "keyword") +
          '">' +
          escapeHtml(t) +
          "</span>"
        : escapeHtml(t),
    )
    .join("");
}
function langBar() {
  return (
    '<div class="langs" role="group" aria-label="Language">' +
    langs
      .map(
        (l) => '<button aria-pressed="' + (lang === l) + '">' + l + "</button>",
      )
      .join("") +
    "</div>"
  );
}
function bindLang(fn) {
  segmentEvents(document.querySelector(".langs"), (i) => {
    lang = sideLang.value = langs[i];
    save("lang", lang);
    fn();
  });
}
async function copy(button, code) {
  try {
    await navigator.clipboard.writeText(code.textContent);
    button.innerHTML = icon("tick") + "Copied";
  } catch {
    const r = document.createRange();
    r.selectNodeContents(code);
    const s = getSelection();
    s.removeAllRanges();
    s.addRange(r);
    button.textContent = "Selected";
  }
  clearTimeout(button.timer);
  button.timer = setTimeout(
    () => (button.innerHTML = icon("copy") + "Copy"),
    1800,
  );
}
function updateCode() {
  currentCode = source(active, lang, full, previewArgs);
  $("usage").innerHTML = highlight(currentCode);
  $("sourceFile").href = root + files[langs.indexOf(lang)];
  $("sourceFile").innerHTML = files[langs.indexOf(lang)].slice(9) + icon("up");
  $("fileNote").textContent = full
    ? "Use this source in a copy of the linked example."
    : "Inside an open window. Switch to Full program for the event loop.";
}
let previewEvents;
function preview() {
  previewEvents?.abort();
  previewEvents = new AbortController();
  $("stage").onkeydown = null;
  const p = active;
  previewArgs = [...p.args];
  const a = previewArgs;
  const stage = $("stage");
  stage.innerHTML = controlMarkup(p);
  const status = $("state");
  const change = (v) => {
    status.textContent = v;
    updateCode();
  };
  status.textContent = "Ready";
  $("extra").innerHTML = "";
  const presets = variants[p.id];
  if (presets) {
    const isCard = p.id === "card";
    const index = ["badge", "banner"].includes(p.id) ? 1 : 0;
    $("extra").innerHTML = segmented(
      presets.map((v) => v[0]),
      index,
      p.name + " variant",
    );
    const paintVariant = (i) => {
      if (isCard) a[2] = i;
      else a.splice(0, a.length, ...presets[i].slice(1));
      stage.innerHTML = controlMarkup({ ...p, args: a });
      if (isCard) {
        const toggle = stage.querySelector("input");
        toggle.onchange = () => {
          a[3] = Number(toggle.checked);
          updateCode();
        };
      }
      change(isCard ? "Style" : "Example");
    };
    segmentEvents($("extra").firstChild, paintVariant);
    paintVariant(index);
    return;
  }
  const field = stage.querySelector("input,select,button");
  const buttons = [...stage.querySelectorAll("button")];
  switch (p.id) {
    case "menu_bar": {
      const menu = stage.querySelector(".windowMenus");
      const heads = [...menu.querySelectorAll("[aria-haspopup]")];
      let activeMenu = -1;
      function hide() {
        heads.forEach((head) => {
          head.setAttribute("aria-expanded", "false");
          head.nextElementSibling.hidden = true;
        });
        activeMenu = -1;
      }
      function open(i, focus = false) {
        hide();
        activeMenu = i;
        const head = heads[i];
        heads.forEach((btn) => (btn.tabIndex = btn === head ? 0 : -1));
        head.setAttribute("aria-expanded", "true");
        head.nextElementSibling.hidden = false;
        if (focus)
          head.nextElementSibling.firstElementChild.focus({
            preventScroll: true,
          });
      }
      heads.forEach((head, i) => {
        head.onclick = () => (activeMenu === i ? hide() : open(i, true));
        head.onmouseenter = () => {
          if (activeMenu >= 0 && i !== activeMenu) open(i, true);
        };
        for (const item of head.nextElementSibling.children) {
          item.onclick = () => {
            hide();
            head.focus({ preventScroll: true });
            change(item.textContent + " · " + item.dataset.command);
          };
        }
      });
      menu.onkeydown = (e) => {
        const target = e.target;
        const group = target.closest('[role="menu"]');
        const i = group ? activeMenu : heads.indexOf(target);
        if (i < 0) return;
        const head = heads[i],
          rows = [...head.nextElementSibling.children];
        if (e.key === "Escape") {
          hide();
          head.focus();
        } else if (["ArrowLeft", "ArrowRight"].includes(e.key)) {
          const next =
            (i + (e.key === "ArrowRight" ? 1 : -1) + heads.length) %
            heads.length;
          if (activeMenu >= 0) open(next, true);
          else {
            head.tabIndex = -1;
            heads[next].tabIndex = 0;
            heads[next].focus();
          }
        } else if (["ArrowDown", "ArrowUp", "Home", "End"].includes(e.key)) {
          if (!group) open(i);
          const next =
            e.key === "End"
              ? rows.length - 1
              : e.key === "Home"
                ? 0
                : !group
                  ? e.key === "ArrowDown"
                    ? 0
                    : rows.length - 1
                  : (rows.indexOf(target) +
                      (e.key === "ArrowDown" ? 1 : -1) +
                      rows.length) %
                    rows.length;
          rows[next].focus();
        } else return;
        e.preventDefault();
      };
      for (const type of ["pointerdown", "focusin"])
        document.addEventListener(
          type,
          (e) => {
            if (!menu.contains(e.target)) hide();
          },
          { signal: previewEvents.signal },
        );
      break;
    }
    case "list_view":
    case "timeline": {
      const choose = (i) => {
        a[1] = i;
        buttons.forEach((row, n) => {
          row.setAttribute("aria-selected", n === i);
          row.tabIndex = n === i ? 0 : -1;
          row.classList.toggle("completed", n < i);
        });
        change(buttons[i].textContent + " · " + i);
      };
      buttons.forEach((row, i) => {
        row.onclick = () => choose(i);
        row.onkeydown = (e) => {
          const n = buttons.length;
          const next = {
            ArrowDown: (i + 1) % n,
            ArrowUp: (i + n - 1) % n,
            Home: 0,
            End: n - 1,
          }[e.key];
          if (next === undefined) return;
          e.preventDefault();
          choose(next);
          buttons[next].focus();
        };
      });
      choose(a[1]);
      break;
    }
    case "carousel": {
      const frame = stage.querySelector(".canvasView"),
        images = [...frame.children],
        dots = buttons.slice(1, -1);
      const select = (i) => {
        const n = images.length;
        a[1] = (i + n) % n;
        images.forEach((img, j) => {
          img.setAttribute("aria-hidden", j !== a[1]);
          dots[j].setAttribute("aria-pressed", j === a[1]);
        });
        change(landscapes[a[1]].name + " · " + (a[1] + 1) + " of " + n);
      };
      buttons[0].onclick = () => select(a[1] - 1);
      buttons.at(-1).onclick = () => select(a[1] + 1);
      dots.forEach((dot, i) => (dot.onclick = () => select(i)));
      stage.onkeydown = (e) => {
        if (!["ArrowLeft", "ArrowRight"].includes(e.key)) return;
        e.preventDefault();
        select(a[1] + (e.key === "ArrowRight" ? 1 : -1));
      };
      let start = 0;
      frame.onpointerdown = (e) => {
        if (e.button === 0) {
          start = e.clientX;
          frame.setPointerCapture(e.pointerId);
        }
      };
      frame.onpointerup = (e) => {
        if (
          frame.hasPointerCapture(e.pointerId) &&
          Math.abs(e.clientX - start) > 32
        )
          select(a[1] + (e.clientX < start ? 1 : -1));
      };
      select(a[1]);
      break;
    }
    case "image_viewer": {
      const frame = stage.querySelector(".canvasView"),
        image = frame.firstElementChild;
      let x = 0,
        y = 0,
        grab;
      const bound = (v, size) =>
        Math.sign(v) * Math.min(Math.abs(v), (size * (a[1] / 100 - 1)) / 2);
      function pan(dx, dy) {
        x = bound(dx, frame.clientWidth);
        y = bound(dy, frame.clientHeight);
        image.style.transform = `translate(${x}px,${y}px) scale(${a[1] / 100})`;
      }
      function zoom(percent) {
        a[1] = Math.max(100, Math.min(300, percent));
        buttons[0].disabled = a[1] === 100;
        buttons[2].disabled = a[1] === 300;
        buttons[1].textContent = a[1] + "%";
        frame.classList.toggle("enlarged", a[1] > 100);
        pan(x, y);
        change(a[1] + "%");
      }
      buttons[0].onclick = () => zoom(a[1] - 25);
      buttons[1].onclick = () => zoom(100);
      buttons[2].onclick = () => zoom(a[1] + 25);
      frame.ondblclick = () => zoom(100);
      frame.onpointerdown = (e) => {
        if (a[1] <= 100 || e.button !== 0) return;
        grab = [e.clientX - x, e.clientY - y];
        frame.setPointerCapture(e.pointerId);
        frame.classList.add("panning");
      };
      frame.onpointermove = (e) => {
        if (frame.hasPointerCapture(e.pointerId))
          pan(e.clientX - grab[0], e.clientY - grab[1]);
      };
      frame.onlostpointercapture = () => frame.classList.remove("panning");
      stage.onkeydown = (e) => {
        const delta = {
          ArrowLeft: [24, 0],
          ArrowRight: [-24, 0],
          ArrowUp: [0, 24],
          ArrowDown: [0, -24],
        }[e.key];
        if (e.ctrlKey || e.metaKey) return;
        if (delta) pan(x + delta[0], y + delta[1]);
        else if (e.key === "+" || e.key === "=") zoom(a[1] + 25);
        else if (e.key === "-") zoom(a[1] - 25);
        else if (e.key === "0") zoom(100);
        else return;
        e.preventDefault();
      };
      window.addEventListener("resize", () => pan(x, y), {
        signal: previewEvents.signal,
      });
      zoom(a[1]);
      break;
    }
    case "tag_input": {
      const box = stage.querySelector(".tagBox"),
        input = box.querySelector("input");
      let tags = a[1].split("|");
      const sync = () => {
        a[1] = tags.join("|");
        change(tags.length + (tags.length === 1 ? " tag" : " tags"));
      };
      function remove(index) {
        if (index < 0) return;
        tags.splice(index, 1);
        box.querySelectorAll(".token")[index].remove();
        sync();
        input.focus();
      }
      function commit() {
        for (const part of input.value.split(/[,|]/)) {
          const tag = part.trim();
          if (!tag) continue;
          tags.push(tag);
          input.insertAdjacentHTML("beforebegin", tagMarkup(tag));
        }
        input.value = "";
        sync();
      }
      box.onclick = (e) => {
        const token = e.target.closest(".token");
        if (token) remove([...box.querySelectorAll(".token")].indexOf(token));
        else input.focus();
      };
      input.onkeydown = (e) => {
        if (e.isComposing) return;
        if (["Enter", ",", "|"].includes(e.key)) {
          e.preventDefault();
          commit();
        }
        if (e.key === "Backspace" && !input.value) remove(tags.length - 1);
      };
      input.onblur = () => {
        if (input.isConnected && input.value) commit();
      };
      sync();
      break;
    }
    case "combobox": {
      const list = $("choices"),
        options = a[1].split("|");
      let matches = [],
        cursor = -1;
      const close = () => {
        list.hidden = true;
        field.setAttribute("aria-expanded", "false");
        field.removeAttribute("aria-activedescendant");
      };
      function commit(text) {
        field.value = text;
        const index = options.indexOf(text);
        a.length = 3;
        if (index >= 0) a[2] = index;
        else a.push(text);
        close();
        change(index < 0 ? "Custom value" : "Index " + index);
      }
      function mark(next) {
        cursor = next;
        [...list.children].forEach((row, i) =>
          row.setAttribute("aria-selected", cursor === i),
        );
        const row = list.children[cursor];
        if (row) {
          field.setAttribute("aria-activedescendant", row.id);
          row.scrollIntoView({ block: "nearest" });
        } else field.removeAttribute("aria-activedescendant");
      }
      function show(query) {
        matches = options.filter((text) =>
          text.toLowerCase().includes(query.toLowerCase()),
        );
        list.replaceChildren();
        if (!matches.length) {
          close();
          cursor = -1;
          return;
        }
        matches.forEach((option, i) => {
          const row = document.createElement("div");
          row.id = "suggestion-" + i;
          row.setAttribute("role", "option");
          row.textContent = option;
          row.onmousedown = (e) => e.preventDefault();
          row.onclick = () => commit(option);
          list.append(row);
        });
        list.hidden = false;
        field.setAttribute("aria-expanded", "true");
        mark(matches.indexOf(field.value));
      }
      buttons[0].onmousedown = (e) => e.preventDefault();
      buttons[0].onclick = () => {
        field.focus();
        if (list.hidden) show("");
        else close();
      };
      field.onclick = () => {
        show("");
        field.select();
      };
      field.oninput = () => show(field.value);
      field.onblur = () => commit(field.value);
      field.onkeydown = (e) => {
        if (e.isComposing) return;
        if (e.key === "Escape") {
          e.preventDefault();
          close();
          field.value = a[3] ?? options[a[2]];
        }
        if (e.key === "Enter") {
          e.preventDefault();
          commit(!list.hidden && cursor >= 0 ? matches[cursor] : field.value);
        }
        if (e.key === "ArrowDown" || e.key === "ArrowUp") {
          e.preventDefault();
          if (list.hidden) show("");
          const n = matches.length;
          mark(
            cursor < 0
              ? e.key === "ArrowDown"
                ? 0
                : n - 1
              : (cursor + n + (e.key === "ArrowDown" ? 1 : -1)) % n,
          );
        }
      };
      commit(field.value);
      break;
    }
    case "notification_center":
    case "drawer": {
      const shade = stage.querySelector(".panelShade"),
        [launch, dismiss, ...items] = buttons;
      const badge = launch.querySelector("span");
      function close() {
        shade.hidden = true;
        launch.inert = false;
        launch.focus({ preventScroll: true });
      }
      launch.onclick = () => {
        shade.hidden = false;
        launch.inert = true;
        dismiss.focus({ preventScroll: true });
      };
      dismiss.onclick = close;
      shade.onclick = (e) => {
        if (e.target === shade) close();
      };
      shade.onkeydown = (e) => {
        if (e.key === "Escape") {
          e.stopPropagation();
          close();
        }
        if (e.key === "Tab") {
          if (e.shiftKey && e.target === dismiss) {
            e.preventDefault();
            items.at(-1).focus();
          } else if (!e.shiftKey && e.target === items.at(-1)) {
            e.preventDefault();
            dismiss.focus();
          }
        }
      };
      items.forEach(
        (button, i) =>
          (button.onclick = () => {
            if (badge) {
              button.querySelector("i")?.remove();
              const count = shade.querySelectorAll("i").length;
              badge.textContent = count;
              badge.hidden = !count;
            }
            close();
            change(button.textContent + " · " + i);
          }),
      );
      break;
    }
    case "data_grid": {
      const body = stage.querySelector("tbody"),
        headers = [...stage.querySelectorAll("th")],
        rows = gridData(a[1]);
      const select = (row, focus = false) => {
        a[2] = Number(row.dataset.index);
        for (const tr of body.rows)
          tr.querySelector("button").setAttribute("aria-pressed", tr === row);
        if (focus) row.querySelector("button").focus();
        change(row.cells[0].textContent + " · " + a[2]);
      };
      body.onclick = (e) => {
        const row = e.target.closest("tr");
        if (row) select(row);
      };
      body.onkeydown = (e) => {
        if (!["ArrowUp", "ArrowDown"].includes(e.key)) return;
        e.preventDefault();
        const i = e.target.closest("tr").sectionRowIndex;
        select(
          body.rows[
            Math.min(
              rows.length - 1,
              Math.max(0, i + (e.key === "ArrowUp" ? -1 : 1)),
            )
          ],
          true,
        );
      };
      headers.forEach(
        (th, i) =>
          (th.querySelector("button").onclick = () => {
            const asc = th.getAttribute("aria-sort") !== "ascending";
            headers.forEach((h) => {
              h.setAttribute("aria-sort", "none");
              h.querySelector("span").textContent = "↕";
            });
            th.setAttribute("aria-sort", asc ? "ascending" : "descending");
            th.querySelector("span").textContent = asc ? "↑" : "↓";
            rows.sort(
              (u, v) =>
                (asc ? 1 : -1) *
                  u.cells[i].localeCompare(v.cells[i], "en", {
                    numeric: true,
                  }) || u.id - v.id,
            );
            body.innerHTML = gridRows(rows, a[2]);
          }),
      );
      select(body.rows[a[2]]);
      break;
    }
    case "command_palette": {
      const panel = stage.querySelector("dialog"),
        search = panel.querySelector("input"),
        list = panel.querySelector('[role="listbox"]');
      const commands = a[1].split("|");
      const symbols = ["newFile", "file", "folder", "up", "slider"];
      let results = [],
        cursor = 0;
      function mark(index) {
        cursor = index;
        for (const [i, row] of [...list.children].entries())
          row.setAttribute("aria-selected", i === cursor);
        if (list.children[cursor]) {
          search.setAttribute(
            "aria-activedescendant",
            list.children[cursor].id,
          );
          list.children[cursor].scrollIntoView({ block: "nearest" });
        } else search.removeAttribute("aria-activedescendant");
      }
      function run(index) {
        const command = results[index];
        if (command === undefined) return;
        panel.close();
        change(commands[command] + " · " + command);
      }
      function filterCommands() {
        const query = search.value.trim().toLowerCase();
        results = commands
          .map((_, i) => i)
          .filter((i) => commands[i].toLowerCase().includes(query));
        list.replaceChildren();
        panel.querySelector("p").hidden = results.length > 0;
        results.forEach((id, i) => {
          const row = document.createElement("div");
          row.setAttribute("role", "option");
          row.id = "command-" + id;
          row.innerHTML = icon(symbols[id]) + escapeHtml(commands[id]);
          row.onmousemove = () => {
            if (i !== cursor) mark(i);
          };
          row.onmousedown = (e) => e.preventDefault();
          row.onclick = () => run(i);
          list.append(row);
        });
        mark(0);
      }
      field.onclick = () => {
        search.value = "";
        panel.showModal();
        filterCommands();
        search.focus();
      };
      panel.querySelector("button").onclick = () => panel.close();
      search.oninput = filterCommands;
      search.onkeydown = (e) => {
        if (e.key === "Enter") {
          e.preventDefault();
          run(cursor);
        }
        if (results.length && ["ArrowUp", "ArrowDown"].includes(e.key)) {
          e.preventDefault();
          mark(
            (cursor + results.length + (e.key === "ArrowUp" ? -1 : 1)) %
              results.length,
          );
        }
      };
      break;
    }
    case "breadcrumb": {
      function choose(index) {
        a[1] = index;
        buttons.forEach((button, i) =>
          button.setAttribute(
            "aria-current",
            i === index ? "location" : "false",
          ),
        );
        change(buttons[index].textContent + " · " + index);
      }
      buttons.forEach((button, i) => (button.onclick = () => choose(i)));
      choose(a[1]);
      break;
    }
    case "pagination": {
      const number = stage.querySelector("b");
      const go = (delta) => {
        a[1] = Math.min(a[0], Math.max(1, a[1] + delta));
        buttons[0].disabled = a[1] === 1;
        buttons[1].disabled = a[1] === a[0];
        number.textContent = a[1];
        if (delta && !matchMedia("(prefers-reduced-motion: reduce)").matches)
          number.animate(
            [
              { transform: "translateX(" + delta * 6 + "px)", opacity: 0.25 },
              { transform: "none", opacity: 1 },
            ],
            { duration: 160 },
          );
        change("Page " + a[1]);
      };
      buttons[0].onclick = () => go(-1);
      buttons[1].onclick = () => go(1);
      go(0);
      break;
    }
    case "file_picker": {
      const input = stage.querySelector("input"),
        out = stage.querySelector("output");
      field.onclick = () => input.click();
      input.onchange = () => {
        if (input.files.length) {
          out.textContent = input.files[0].name;
          change("File selected");
        }
      };
      break;
    }
    case "skeleton":
    case "spinner": {
      const pending = stage.querySelector('[role="status"]'),
        done = stage.querySelector(".finished");
      const toggle = document.createElement("button");
      toggle.className = "loadToggle";
      $("extra").append(toggle);
      function paintLoading() {
        pending.hidden = !a[1];
        done.hidden = !!a[1];
        toggle.textContent = a[1] ? "Finish" : "Restart";
        change(a[1] ? "Loading" : "Complete");
      }
      toggle.onclick = () => {
        a[1] = 1 - a[1];
        paintLoading();
      };
      paintLoading();
      break;
    }
    case "color_picker": {
      const colors = stage.querySelectorAll("[data-hex]");
      field.oninput = () => {
        a[1] = parseInt(field.value.slice(1), 16);
        colors.forEach((btn) =>
          btn.setAttribute("aria-pressed", btn.dataset.hex === field.value),
        );
        stage.querySelector("output").textContent = field.value.toUpperCase();
        change(field.value.toUpperCase());
      };
      colors.forEach(
        (btn) =>
          (btn.onclick = () => {
            field.value = btn.dataset.hex;
            field.oninput();
          }),
      );
      field.oninput();
      break;
    }
    case "time_picker":
      field.oninput = () => {
        if (!field.validity.valid) {
          change("Choose a time");
          return;
        }
        const [h, m] = field.value.split(":").map(Number);
        a[1] = h * 60 + m;
        change(clockText(a[1]));
      };
      field.oninput();
      break;
    case "stepper": {
      const [up, down] = stage.querySelectorAll("button");
      const update = (step) => {
        a[3] = Math.min(a[2], Math.max(a[1], a[3] + step));
        const output = stage.querySelector("output");
        output.textContent = a[3];
        up.disabled = a[3] === a[2];
        down.disabled = a[3] === a[1];
        if (step && !matchMedia("(prefers-reduced-motion: reduce)").matches)
          output.animate(
            [
              { opacity: 0.4, transform: "translateY(" + step * 4 + "px)" },
              { opacity: 1, transform: "none" },
            ],
            { duration: 150 },
          );
        change(a[3] + " of " + a[2]);
      };
      up.onclick = () => update(1);
      down.onclick = () => update(-1);
      update(0);
      break;
    }
    case "radio_group": {
      for (const option of stage.querySelectorAll("input"))
        option.onchange = () => {
          a[1] = Number(option.value);
          change(a[0].split("|")[a[1]]);
        };
      change(a[0].split("|")[a[1]]);
      break;
    }
    case "tree_view": {
      const leaves = stage.querySelectorAll("[data-path]");
      for (const node of stage.querySelectorAll(".expandPath")) {
        node.onclick = () => {
          const list = node.parentElement.querySelector("ul");
          list.hidden = !list.hidden;
          node.setAttribute("aria-expanded", !list.hidden);
        };
      }
      for (const leaf of leaves)
        leaf.onclick = () => {
          a[1] = Number(leaf.dataset.path);
          leaves.forEach((btn) =>
            btn.setAttribute("aria-pressed", btn === leaf),
          );
          change(leaf.textContent);
        };
      change(a[0].split("|")[a[1]].split("/").pop());
      break;
    }
    case "split_view": {
      const grip = stage.querySelector('[role="separator"]'),
        panes = grip.parentElement;
      const resize = (value) => {
        a[2] = Math.max(15, Math.min(85, Math.round(value)));
        panes.style.setProperty("--position", a[2] + "%");
        grip.setAttribute("aria-valuenow", a[2]);
        change(a[2] + "% / " + (100 - a[2]) + "%");
      };
      grip.onpointerdown = (e) => {
        if (e.button === 0) {
          grip.setPointerCapture(e.pointerId);
          panes.classList.add("dragging");
        }
      };
      grip.onpointermove = (e) => {
        if (!grip.hasPointerCapture(e.pointerId)) return;
        const bounds = panes.getBoundingClientRect();
        resize(((e.clientX - bounds.left) * 100) / bounds.width);
      };
      grip.onlostpointercapture = () => panes.classList.remove("dragging");
      grip.ondblclick = () => resize(50);
      grip.onkeydown = (e) => {
        const delta = e.shiftKey ? 10 : 1;
        const next = {
          ArrowLeft: a[2] - delta,
          ArrowRight: a[2] + delta,
          Home: 15,
          End: 85,
        }[e.key];
        if (next === undefined) return;
        e.preventDefault();
        resize(next);
      };
      resize(a[2]);
      break;
    }
    case "date_picker":
      field.onchange = () => {
        if (!field.validity.valid) {
          change("Choose a valid date");
          return;
        }
        a[1] = Number(field.value.replaceAll("-", ""));
        change(field.value);
      };
      field.onchange();
      break;
    case "calendar": {
      const month = stage.querySelector(".monthView");
      let cursor = new Date(
        Math.floor(a[0] / 10000),
        (Math.floor(a[0] / 100) % 100) - 1,
        1,
      );
      month.onclick = (e) => {
        const button = e.target.closest("button");
        if (!button) return;
        if (button.dataset.step) {
          cursor.setMonth(cursor.getMonth() + Number(button.dataset.step));
          month.innerHTML = monthView(
            cursor.getFullYear(),
            cursor.getMonth(),
            a[0],
          );
          month
            .querySelector('[data-step="' + button.dataset.step + '"]')
            .focus();
        } else {
          a[0] = Number(button.dataset.day);
          month
            .querySelectorAll("[data-day]")
            .forEach((day) => day.setAttribute("aria-pressed", day === button));
          change(String(a[0]));
        }
      };
      change(String(a[0]));
      break;
    }
    case "accordion": {
      const fold = stage.querySelector("details");
      fold.ontoggle = () => {
        if (fold.isConnected) {
          a[2] = Number(fold.open);
          change(fold.open ? "Expanded" : "Collapsed");
        }
      };
      change("Collapsed");
      break;
    }
    case "popover":
    case "context_menu":
    case "toolbar": {
      const panel = stage.querySelector(".flyout");
      const commands = [
        ...stage.querySelectorAll('[role="menuitem"],.actionStrip button'),
      ];
      function show(open, restore = true) {
        panel.hidden = !open;
        field.setAttribute("aria-expanded", open);
        if (open) (commands[0] || panel).focus({ preventScroll: true });
        else if (restore) field.focus({ preventScroll: true });
      }
      if (panel) {
        field.onclick = () => show(panel.hidden);
        if (p.id === "context_menu") {
          field.oncontextmenu = (e) => {
            e.preventDefault();
            show(true);
          };
          field.onkeydown = (e) => {
            if (e.key === "ArrowDown") {
              e.preventDefault();
              show(true);
            }
          };
        }
        const outside = (e) => {
          if (
            !panel.hidden &&
            !field.contains(e.target) &&
            !panel.contains(e.target)
          )
            show(false, false);
        };
        for (const event of ["pointerdown", "focusin"])
          document.addEventListener(event, outside, {
            signal: previewEvents.signal,
          });
        panel.onkeydown = (e) => {
          if (e.key === "Escape") show(false);
        };
      }
      commands.forEach((button, i) => {
        button.onclick = () => {
          if (panel) show(false);
          change(button.textContent + " · " + i);
        };
        button.onkeydown = (e) => {
          const keys = panel
            ? ["ArrowUp", "ArrowDown"]
            : ["ArrowLeft", "ArrowRight"];
          const n = commands.length;
          const next =
            e.key === "Home"
              ? 0
              : e.key === "End"
                ? n - 1
                : e.key === keys[0]
                  ? (i + n - 1) % n
                  : e.key === keys[1]
                    ? (i + 1) % n
                    : null;
          if (next === null) return;
          e.preventDefault();
          if (!panel) {
            button.tabIndex = -1;
            commands[next].tabIndex = 0;
          }
          commands[next].focus();
        };
      });
      break;
    }
    case "modal": {
      const sheet = stage.querySelector("dialog");
      field.onclick = () => {
        sheet.returnValue = "cancel";
        sheet.showModal();
      };
      sheet.onclose = () => {
        if (sheet.isConnected)
          change(
            sheet.returnValue === "confirm" ? "Published · 1" : "Canceled · 0",
          );
      };
      break;
    }
    case "toast": {
      let timer;
      const note = stage.querySelector(".bubble");
      field.onclick = () => {
        clearTimeout(timer);
        note.hidden = false;
        change("Saved");
        timer = setTimeout(() => {
          note.hidden = true;
          if (note.isConnected) change("Ready");
        }, 2000);
      };
      break;
    }
    case "tooltip": {
      const hint = stage.querySelector('[role="tooltip"]');
      field.onfocus =
        field.onmouseenter =
        field.onclick =
          () => (hint.hidden = false);
      field.onblur = field.onmouseleave = () => (hint.hidden = true);
      field.onkeydown = (e) => {
        if (e.key === "Escape") hint.hidden = true;
      };
      change("Hover or focus");
      break;
    }
    case "tabs":
    case "sidebar":
    case "table": {
      const table = p.id === "table";
      const buttons = [...stage.querySelectorAll("button")];
      const panel = stage.querySelector('[role="tabpanel"]');
      const select = (i) => {
        a[2] = i;
        buttons.forEach((btn, j) => {
          btn.setAttribute(table ? "aria-pressed" : "aria-selected", i === j);
          if (!table) btn.tabIndex = i === j ? 0 : -1;
        });
        if (panel) {
          panel.textContent = a[1].split("|")[i];
          panel.setAttribute("aria-labelledby", buttons[i].id);
        }
        change("Index " + i);
      };
      buttons.forEach((btn, i) => {
        const target = table ? btn.closest("tr") : btn;
        target.onclick = () => select(i);
        btn.onkeydown = (e) => {
          const keys =
            p.id === "tabs"
              ? ["ArrowLeft", "ArrowRight"]
              : ["ArrowUp", "ArrowDown"];
          const n = buttons.length;
          const next =
            e.key === "Home"
              ? 0
              : e.key === "End"
                ? n - 1
                : e.key === keys[0]
                  ? (i + n - 1) % n
                  : e.key === keys[1]
                    ? (i + 1) % n
                    : null;
          if (next === null) return;
          e.preventDefault();
          select(next);
          buttons[next].focus();
        };
      });
      select(a[2]);
      break;
    }
    case "button":
    case "secondary":
      field.onclick = () => {
        field.textContent = p.id === "button" ? "Saved" : "Defaults restored";
        change("Clicked");
      };
      break;
    case "slider":
      field.oninput = () => {
        a[1] = Number(field.value);
        field.style.setProperty("--val", field.value + "%");
        change(field.value + "%");
      };
      field.oninput();
      break;
    case "select":
      field.onchange = () => {
        a[2] = field.selectedIndex;
        change("Index " + a[2]);
      };
      field.onchange();
      break;
    case "toggle":
    case "check":
      field.onchange = () => {
        a[1] = Number(field.checked);
        change(field.checked ? "On" : "Off");
      };
      field.onchange();
      break;
    case "segments":
      segmentEvents(stage, (i) => {
        a[1] = i;
        change("Index " + i);
        if (i) stage.parentElement.dataset.theme = i === 1 ? "light" : "dark";
        else delete stage.parentElement.dataset.theme;
      });
      delete stage.parentElement.dataset.theme;
      change("Index 0");
      break;
    case "input":
    case "password":
    case "search":
      field.oninput = () => change("Press Return");
      field.onkeydown = (e) => {
        if (e.key === "Enter")
          change(
            p.id === "password"
              ? "Submitted"
              : "Submitted · " +
                  new TextEncoder().encode(field.value).length +
                  " bytes",
          );
      };
      change(p.id === "password" ? "Use dummy text" : "Press Return");
      break;
    case "progress": {
      $("extra").innerHTML = range("Set progress", a[0]);
      const r = $("extra").firstChild;
      r.oninput = () => {
        stage.firstChild.value = a[0] = Number(r.value);
        r.style.setProperty("--val", r.value + "%");
        change(r.value + "%");
      };
      r.oninput();
      break;
    }
    case "heading":
    case "section":
    case "label": {
      $("extra").innerHTML =
        '<input type="text" aria-label="Sample text" maxlength="60" value="' +
        a[0] +
        '">';
      const t = $("extra").firstChild;
      t.oninput = () => {
        stage.firstChild.textContent = a[0] = t.value.replaceAll("\0", "");
        change("Edit text");
      };
      change("Edit text");
      break;
    }
    default:
      change("Static control");
  }
  updateCode();
}
function component(p) {
  $("main").innerHTML = `<h1>${p.name}</h1><p class="lead">${p.description}</p>
 <div class="wall component"><div class="window">${macTitle(p.name)}<div id="stage"></div></div></div>
 <div class="caption bar"><output id="state" aria-live="polite"></output><div id="extra"></div><button id="reset">${icon("reset")}Reset</button></div>
 <div class="sectionTitle"><h2>Usage</h2>${segmented(["Snippet", "Full program"], Number(full), "Code format")}</div>
 <div class="codebox"><div class="codehead">${langBar()}<button id="copy">${icon("copy")}Copy</button></div><pre><code id="usage"></code></pre></div>
 <div class="caption files"><span id="fileNote"></span><a id="sourceFile"></a></div>
 <h2>Behavior</h2><p>${p.note}</p>
 <p class="muted">This browser preview simulates the control. Changes to selectable values update the example code. <a href="#start">Set up the native runtime</a> to run it locally.</p>`;
  if (["image_viewer", "carousel"].includes(p.id)) {
    const assets = p.args[0].split("|").map((path) => path.split("/").pop());
    document
      .querySelector("#main .muted")
      .insertAdjacentHTML(
        "beforebegin",
        `<p class="sampleFiles">Sample images ${assets.map((file) => `<a href="${file}" download>${file}</a>`).join(" ")}</p>`,
      );
  }
  $("reset").onclick = preview;
  $("copy").onclick = () => copy($("copy"), $("usage"));
  bindLang(updateCode);
  segmentEvents(document.querySelector(".sectionTitle .seg"), (i) => {
    full = Boolean(i);
    updateCode();
  });
  preview();
}
const systems = ["macOS", "Windows", "Linux"];
let os = systems.includes(pref("os"))
  ? pref("os")
  : /Win/.test(navigator.platform)
    ? "Windows"
    : "macOS";
function gettingStarted() {
  $("main").innerHTML = `<h1>Getting started</h1>
 <p class="lead">Choose your platform and language to build a desktop example from source.</p>
 <div class="sectionTitle"><h2>Build a window</h2>${segmented(systems, systems.indexOf(os), "Operating system")}</div>
 <p id="requirements"></p>
 <div class="codebox"><div class="codehead">${langBar()}<button id="copy">${icon("copy")}Copy</button></div>
 <pre><code id="steps"></code></pre></div>
 <p id="platformTip"></p>
 <h2>Try another component</h2>
 <p>Open a component, select <b>Full program</b> and copy the code. In a fresh working copy, replace the contents of <a id="targetFile"></a> and repeat the build commands from the desktop directory. Keep the manifest, headers and bindings in place.</p>
 <h2>Handle an action</h2><p>Create controls on the main thread. Keep the positive handle each control returns. The event loop waits for a handle and returns zero when the window closes. Release the window before opening another one.</p>
 <p><a href="${root}README.md">Read the platform guide ↗</a></p>`;
  function commands() {
    const mac = os === "macOS",
      win = os === "Windows";
    const requirements = mac
      ? "Apple Silicon, macOS 15 or newer, Xcode Command Line Tools and Make."
      : win
        ? "An x64 Visual Studio developer PowerShell, CMake 3.21+ and the Qt 6 MSVC kit. Adjust the Qt directory below."
        : "CMake 3.21+, a C++17 compiler and Qt 6.2+ Widgets. On Ubuntu, install build-essential, cmake and qt6-base-dev.";
    $("requirements").textContent =
      requirements +
      ({
        Blood:
          " Install Blood 0.0.30." +
          (win ? " Blood on Windows is experimental and requires LLVM." : ""),
        Rust: " Install Rust with edition 2024 support.",
        "C#": " Install the .NET 10 SDK.",
      }[lang] || "");
    const steps = ["git clone " + repo + ".git", "cd merui/desktop", ""];
    if (!mac) {
      if (win)
        steps.push(
          '$env:CMAKE_PREFIX_PATH = "C:/Qt/6.8.3/msvc2022_64"',
          '$env:PATH = "$env:CMAKE_PREFIX_PATH/bin;$PWD/build/Release;$env:PATH"',
        );
      steps.push(
        win
          ? "cmake -S . -B build -A x64"
          : "cmake -S . -B build -DCMAKE_BUILD_TYPE=Release",
        "cmake --build build --config Release --parallel",
      );
      if (!win)
        steps.push(
          'export LD_LIBRARY_PATH="$PWD/build${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"',
        );
    }
    if (lang === "Blood") {
      if (mac) steps.push("make blood", "./build/preferences");
      else if (win)
        steps.push(
          "New-Item -ItemType Directory -Force blood/lib",
          "Copy-Item build/Release/merui.lib blood/lib/",
          "blood build preferences.main -o build/Release/preferences.exe",
          "./build/Release/preferences.exe",
        );
      else
        steps.push(
          "mkdir -p blood/lib",
          "cp build/libmerui.so blood/lib/",
          "blood build preferences.main -o build/preferences",
          "./build/preferences",
        );
    } else if (lang === "C#") {
      steps.push(
        mac
          ? "make csharp"
          : "dotnet build examples/csharp/Demo.csproj -o build/csharp",
        "dotnet build/csharp/Demo.dll",
      );
    } else {
      const name = { Rust: "rust", C: "c", "C++": "cpp" }[lang] + "-demo";
      if (mac) steps.push("make build/" + name);
      if (!mac && lang === "Rust")
        steps.push(
          "rustc --edition 2024 examples/rust/main.rs -L native=build" +
            (win ? "/Release" : "") +
            " -l dylib=merui -o build/rust-demo" +
            (win ? ".exe" : ""),
        );
      steps.push(
        "./build/" +
          (win && lang !== "Rust" ? "Release/" : "") +
          name +
          (win ? ".exe" : ""),
      );
    }
    $("steps").textContent = steps.join("\n");
    $("platformTip").textContent = mac
      ? "This example uses AppKit. Close the window to return to your terminal."
      : "Keep the same terminal open so the app can find MerUI and the Qt runtime.";
    $("targetFile").href = root + files[langs.indexOf(lang)];
    $("targetFile").textContent = files[langs.indexOf(lang)];
  }
  bindLang(commands);
  segmentEvents(document.querySelector(".sectionTitle .seg"), (i) => {
    os = systems[i];
    save("os", os);
    commands();
  });
  $("copy").onclick = () => copy($("copy"), $("steps"));
  commands();
}
function render() {
  previewEvents?.abort();
  active = pages.find((p) => p.id === location.hash.slice(1)) || pages[0];
  document.title = active.name + " · MerUI Desktop";
  $("crumb").innerHTML =
    '<a href="#overview">' +
    active.group +
    "</a>" +
    icon("right") +
    "<span>" +
    active.name +
    "</span>";
  $("navigation")
    .querySelectorAll("a")
    .forEach((el) => {
      if (el.hash === "#" + active.id) el.setAttribute("aria-current", "page");
      else el.removeAttribute("aria-current");
    });
  if (active.id === "overview") overview();
  else if (active.id === "start") gettingStarted();
  else component(active);
  const i = pages.indexOf(active);
  $("main").insertAdjacentHTML(
    "beforeend",
    "<footer>" +
      (i
        ? '<a href="#' +
          pages[i - 1].id +
          '">' +
          icon("left") +
          pages[i - 1].name +
          "</a>"
        : "<span>MerUI 0.9.0</span>") +
      (i < pages.length - 1
        ? '<a href="#' +
          pages[i + 1].id +
          '">' +
          pages[i + 1].name +
          icon("right") +
          "</a>"
        : '<a href="#overview">Overview</a>') +
      "</footer>",
  );
  drawer(false);
  const selected = $("navigation").querySelector("[aria-current]");
  if (selected) selected.scrollIntoView({ block: "nearest" });
  window.scrollTo(0, 0);
}
window.onhashchange = () => {
  render();
  $("main").focus({ preventScroll: true });
};
render();
