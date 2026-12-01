// ESLint: this repo's code is Python (ruff in scripts/check.sh). The only JavaScript is .claude/hooks/no-bypass.js,
// a byte-identical copy synced from @pamirascent/code-governance and linted there, so nothing is linted here.
import { defineConfig } from "eslint/config";

export default defineConfig([{ ignores: [".claude/**", "node_modules/**"] }]);
