# jsonify_rails_example

Example Rails 8.1 app (Ruby 4.0) for the scrapify gem: `app/models/pizza.rb`
scrapes a pizza menu page, and `config/routes.rb` mounts a `Jsonify` Rack app
to serve it as JSON at `/pizzas` and `/pizzas/:id`. Part of APIfy
(github.com/sathish316/scrapify).

## Commands

```sh
bin/setup --skip-server   # bundle install, npm install, prepare the database
bin/dev                   # Rails server plus esbuild watch, http://localhost:3000/pizzas
bin/rails test            # builds the TypeScript bundle, then runs the tests
npm run typecheck         # tsc on app/javascript
npm run build             # esbuild -> app/assets/builds/application.js
```

## Layout

- `app/models/pizza.rb`: the scrapify model
- `config/routes.rb`: Jsonify routes for index and show
- `app/javascript/application.ts`: front-end TypeScript, bundled by esbuild (jsbundling-rails)
- `test/`: Rails tests

## Conventions

- `app/assets/builds/` is build output; change `app/javascript/` instead.
- In production set `SECRET_KEY_BASE` and run `bin/rails assets:precompile`, which builds the bundle.

<!-- agentic-engineering:skills:start (managed by apify-commons/agentic-engineering-setup.sh) -->
## Agent skills

Skills live in `.agents/skills`, and `.claude/skills` is a symlink to it.
`.agents/skills.yaml` lists them: the pstack skills (start with `poteto-mode`,
which picks the right workflow for a task), the `pdlc-*` product development
skills, and `ponytail-review` for reviewing a change before a PR.

The skills come from git repos pinned as submodules in `.agents/skills-repos`,
which `git clone --recurse-submodules` leaves out. After cloning, and after editing `.agents/skills.yaml`, run
`.agents/install-skills.sh`. Don't edit files under `.agents/skills-repos`:
change a source's `ref` in `.agents/skills.yaml` instead. A skill made for this
repo alone goes in `.agents/skills/<name>/SKILL.md` as a normal folder.
Skills that need per-repo settings (the `pdlc-*` skills) keep them under
`config:` in `.agents/skills.yaml`, which is committed.
<!-- agentic-engineering:skills:end -->
