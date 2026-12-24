// Checks what a static host gets: the built page and every file it links to. Run `npm run build` first.
import assert from "node:assert/strict";
import { existsSync, readFileSync } from "node:fs";
import { test } from "node:test";

const dist = new URL("../dist/", import.meta.url);

test("the built page has a place for the app and every file it loads", () => {
  const html = readFileSync(new URL("index.html", dist), "utf8");
  assert.match(html, /<div id="app">/);
  const files = [...html.matchAll(/(?:src|href)="\/([^"]+)"/g)].map((match) => match[1]);
  assert.ok(files.some((file) => file.endsWith(".js")), "the page loads a script");
  assert.ok(files.some((file) => file.endsWith(".css")), "the page loads a stylesheet");
  for (const file of files) assert.ok(existsSync(new URL(file, dist)), `${file} is missing from dist`);
});

test("there is no start script, so Ship publishes the files instead of keeping a server", () => {
  const { scripts } = JSON.parse(readFileSync(new URL("../package.json", import.meta.url), "utf8"));
  assert.ok(scripts.build);
  assert.equal(scripts.start, undefined);
});
