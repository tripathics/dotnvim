--- Shim for the `elin` runtime that scry.nvim's transpiled Lua expects but which
--- is not published as a plugin (https://codeberg.org/vi6jm/elin is private).
---
--- scry's `refresh!` requires `elin.static` and compares option values against
--- its `clear`/`default`/`inv` sentinels. Leaving them absent makes every
--- comparison false, which falls through to the normal `mode` branch in
--- `lua/scry/markdown.lua`, so the behaviour is unchanged.
--- Drop this file once upstream guards that require.
return {}
