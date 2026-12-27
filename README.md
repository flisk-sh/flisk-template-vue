# Vue starter

[![Deploy to Flisk Ship](https://ship.flisk.si/button.svg)](https://ship.flisk.si/deploy?url=https://github.com/flisk-sh/flisk-template-vue)

A small Vue 3 app that works: one page, TypeScript, Vite and a test of the build. It has no server, so it deploys as a static site.

## Start your own

Press **Use this template** on GitHub, or copy the files without the history:

```bash
npx degit flisk-sh/flisk-template-vue my-app
cd my-app
npm install
npm run dev
```

Open http://localhost:5173. You need Node.js 22.18 or newer.

## Where things are

| File | What it is |
| --- | --- |
| `src/App.vue` | the page |
| `src/useTodos.ts` | the data, kept in the browser: call your API here |
| `src/style.css` | the styles |
| `test/build.test.mjs` | checks the built files |

## Check it

```bash
npm run build && npm test
```

## Deploy it

Press **Deploy to Flisk Ship** above: one press, and Ship signs you in with GitHub and puts this template online. For your own copy, change the repository in the button's link, or paste its name at [ship.flisk.si](https://ship.flisk.si). Ship runs `npm ci` and `npm run build`, publishes `dist/` and gives you a public address. Keep it without a `start` script: with one, Ship runs a server instead.

Any static host works too: publish `dist/`. The [`Dockerfile`](Dockerfile) serves the same files.

## Use it in a Flisk project

[Flisk](https://github.com/flisk-sh/flisk-cli) runs several services together on your computer. This repo already includes a [`service.json`](service.json) that registers the resource as `vue-app`, so Flisk picks it up when this folder is inside a Flisk project.

```bash
# from the folder that contains this template
flisk up
```

To add a second copy to the same project, give it another resource name, unique across Flisk projects that share one Docker daemon:

```bash
flisk resource vue-app-copy --type bring-your-own --stack shop --dockerfile ./Dockerfile --yes
```

After `flisk up`, open the URL printed by `flisk status` (for a web UI like this one it is the host-root URL, not `/api/vue-app`). The container contract is in [docs/byo.md](https://github.com/flisk-sh/flisk-cli/blob/main/docs/byo.md).

## Where it comes from

Started from create-vue 3.24 and kept here as ordinary code, so you can read, change and deploy it. It is not an official release of that project.
