.PHONY: check
check: lint test check-package.json

.PHONY: lint
lint: lint-biome lint-tsc

.PHONY: lint-biome
lint-biome: setup
	bun x --no-install -- biome check

.PHONY: lint-tsc
lint-tsc: setup
	bun x --no-install -- tsc --project .

.PHONY: format
format: setup
	bun x --no-install -- biome check --write

.PHONY: check-package.json
check-package.json: setup
	bun x --no-install -- package.json -- check

.PHONY: test
test: setup
	bun test

.PHONY: setup
setup:
	bun install --frozen-lockfile

RM_RF = bun -e 'process.argv.slice(1).map(p => process.getBuiltinModule("node:fs").rmSync(p, {recursive: true, force: true, maxRetries: 5}))' --

.PHONY: clean
clean:
	${RM_RF} -- ./dist/

.PHONY: reset
reset: clean
	${RM_RF} -- ./node_modules/

.PHONY: publish
publish:
	npm whoami || npm login
	npm publish

.PHONY: prepublishOnly
prepublishOnly: lint clean check
