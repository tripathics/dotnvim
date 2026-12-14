--- Shim for the `elin` runtime that scry.nvim's transpiled Lua expects but which
--- is not published as a plugin (https://codeberg.org/vi6jm/elin is private).
---
--- scry calls `elin.ftplugin.track-map()` unguarded from
--- `lua/scry/markdown.lua` (attach!), so loading it fails with
--- "module 'elin.ftplugin' not found" without this shim. Tracking is only
--- bookkeeping for elin's own lazy-loading, so no-ops are safe.
--- Drop this file once upstream guards those requires (like it does elsewhere).
local M = {}

M['track-map'] = function(_mode, _lhs, _rhs) end
M['track-cmd'] = function(_name) end
M['track-opt'] = function(_name) end

return M
