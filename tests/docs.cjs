// Run with node tests/docs.cjs from the repository root.
const fs = require("node:fs");
const assert = require("node:assert/strict");
require("../docs/catalog.js");
const { example, paths, controls, languages } = globalThis.MerDocs;
const bindings = [
  "blood/merui.blood",
  "bindings/merui.rs",
  "include/merui.h",
  "include/merui.hpp",
  "bindings/MerUI.cs",
];
assert.equal(new Set(controls.map((item) => item.id)).size, 57);
assert.equal(languages.length, 5);
for (const [index, language] of languages.entries()) {
  const declarations = fs.readFileSync("desktop/" + bindings[index], "utf8");
  assert.ok(fs.existsSync("desktop/" + paths[index]));
  for (const item of controls) {
    const method =
      language === "C#"
        ? item.id.replace(/(^|_)([a-z])/g, (_, prefix, letter) =>
            letter.toUpperCase(),
          )
        : ["Rust", "C"].includes(language)
          ? "mer_" + item.id
          : item.id;
    assert.ok(declarations.includes(method + "("), method);
    for (const full of [true, false]) {
      const text = example(item, language, full);
      assert.ok(text.includes(method + "("), language + " " + item.id);
      assert.doesNotMatch(text, /undefined|\[object Object\]/);
      if (full) assert.match(text, /next\(|Next\(/);
    }
  }
}
console.log("57 controls and 5 language bindings checked.");
const card = controls.find((item) => item.id === "card");
for (const language of languages) {
  for (const style of [0, 1, 2]) {
    const text = example(card, language, true, [
      "Cloud storage",
      "Used",
      style,
      0,
    ]);
    assert.match(text, /card\(.*Used.*?, [012]\)/i);
    assert.match(
      text,
      /progress\(60\)[\s\S]*toggle\(.*?, 0\)[\s\S]*end_?card\(\)/i,
    );
  }
}
const table = controls.find((item) => item.id === "table");
const rows = table.args[1].split("\n");
assert.equal(rows.length, 3);
for (const row of rows)
  assert.equal(row.split("|").length, table.args[0].split("|").length);
for (const language of languages) {
  assert.ok(example(table, language, true).includes("KB\\nDraft"));
  for (const id of ["tabs", "table", "sidebar"]) {
    const item = controls.find((item) => item.id === id);
    const sample = example(item, language, true, [...item.args.slice(0, 2), 2]);
    assert.match(sample, /, 2\)/);
    assert.match(sample, /value\(control\)/i);
  }
}
for (const [id, value] of [
  ["color_picker", 0x0088ff],
  ["time_picker", 1439],
  ["stepper", 10],
  ["radio_group", 2],
  ["tree_view", 6],
  ["split_view", 85],
]) {
  const item = controls.find((control) => control.id === id);
  const args = [...item.args.slice(0, -1), value];
  for (const language of languages) {
    const text = example(item, language, true, args);
    assert.ok(text.includes(", " + value + ")"));
    assert.match(text, /value\(control\)/i);
  }
}
for (const language of languages) {
  for (const id of [
    "spinner",
    "skeleton",
    "file_picker",
    "command_palette",
    "breadcrumb",
    "pagination",
  ]) {
    const item = controls.find((control) => control.id === id);
    const program = example(item, language, true);
    if (id === "file_picker") assert.match(program, /read\(control/i);
    else if (id === "spinner" || id === "skeleton") {
      assert.match(program, /set_?value\(control, 1 - /i);
      assert.match(program, /== loading_?button/i);
    } else assert.match(program, /value\(control\)/i);
  }
}
const grid = controls.find((item) => item.id === "data_grid");
assert.equal(grid.args[1].split("\n").length, 4);
for (const language of languages) {
  for (const id of [
    "tag_input",
    "combobox",
    "notification_center",
    "drawer",
    "data_grid",
  ]) {
    const item = controls.find((control) => control.id === id);
    const text = example(item, language, true);
    if (id === "tag_input" || id === "combobox")
      assert.match(text, /read\(control/i);
    else assert.match(text, /value\(control\)/i);
    if (id === "combobox") {
      const custom = example(item, language, true, [...item.args, "Custom"]);
      assert.match(custom, /text\(control, .*Custom/i);
    }
  }
}

const menuBar = controls.find((item) => item.id === "menu_bar");
assert.equal(menuBar.args[0].split("\n").length, 3);
for (const id of ["carousel", "image_viewer"]) {
  const item = controls.find((entry) => entry.id === id);
  for (const path of item.args[0].split("|")) {
    assert.ok(fs.existsSync("desktop/" + path), path);
  }
}
for (const language of languages) {
  assert.ok(example(menuBar, language, true).includes("PDF\\nEdit"));
  for (const [id, value] of [
    ["list_view", 3],
    ["timeline", 2],
    ["carousel", 1],
    ["image_viewer", 175],
  ]) {
    const item = controls.find((entry) => entry.id === id);
    const text = example(item, language, true, [item.args[0], value]);
    assert.ok(text.includes(", " + value + ")"));
    assert.match(text, /value\(control\)/i);
  }
}
