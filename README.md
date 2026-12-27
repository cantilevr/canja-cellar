# canja-cellar

Cellar's public catalogues: the link a wine seller shares with buyers, at
`cellar.lumeserve.com/<seller>`, in React and Next.js. What Cellar does is in `canja-backlog` (the
Cellar document); this repo holds its code and its own docs, under `docs/`.

- Node 26 and pnpm, as `package.json` names them.
- `@cantilevr/canja-tokens` comes from GitHub Packages: `.npmrc` names the registry, and a token with
  `read:packages` goes in your own `~/.npmrc` as `//npm.pkg.github.com/:_authToken=<token>`.
- `git config core.hooksPath .githooks` once, so format, lint, types and unit tests are checked before
  every commit and commitlint checks every commit message.
- `pnpm install`, then `pnpm exec playwright install chromium` for the end-to-end tests.

| Command | Does |
|---|---|
| `pnpm dev` | The app, at `localhost:3000` |
| `pnpm build`, `pnpm start` | The production build, Next.js's `standalone` output, and its server |
| `pnpm lint`, `pnpm typecheck`, `pnpm format:check` | The checks |
| `pnpm test` | Vitest |
| `pnpm e2e:up`, `pnpm e2e:down` | The API's latest image, with its database and email, in Docker, for the end-to-end tests |
| `pnpm e2e` | Playwright, against the production build and the API (run `pnpm build` and `pnpm e2e:up` first) |

`pnpm e2e:up` pulls the API's latest image from GHCR every time: `docker login ghcr.io` once, with a
`read:packages` token.

The image CI releases (`docs/conventions.md`, Deploys) builds locally too, given a `read:packages`
token exported as `PACKAGES_READ_TOKEN`:

```sh
docker build --secret id=packages_token,env=PACKAGES_READ_TOKEN --build-arg REVISION=$(git rev-parse HEAD) -t canja-cellar .
```
