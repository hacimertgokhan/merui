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
assert.equal(new Set(controls.map((item) => item.id)).size, 21);
assert.equal(languages.length, 5);
for (const [index, language] of languages.entries()) {
  const declarations = fs.readFileSync("desktop/" + bindings[index], "utf8");
  assert.ok(fs.existsSync("desktop/" + paths[index]));
  for (const item of controls) {
    const method =
      language === "C#"
        ? item.id[0].toUpperCase() + item.id.slice(1)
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
console.log("21 controls and 5 language bindings checked.");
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
