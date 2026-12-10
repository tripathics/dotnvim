-- Compatibility layer for running this config inside VS Code (vscode-neovim).
--
-- vscode-neovim already shims `vim.ui` and `vim.lsp.buf` and provides default
-- mappings for gd/gD/gO/gh/K, so this module only fills the gaps for this
-- config's own mappings. It is loaded exclusively from init.lua when
-- `vim.g.vscode` is set.
--
-- Command IDs are from vscode-neovim 1.19.0 and the VS Code build that ships
-- with it. Keep them in sync when either is updated.

local M = {}

M.enabled = vim.g.vscode ~= nil

local vscode = function() return require 'vscode' end

---@param command string|fun()
local function run(command)
    if type(command) == 'function' then
        command()
    else
        vscode().action(command)
    end
end

---@param mode string|string[]
---@param lhs string
---@param command string|fun()
---@param desc string
local function map(mode, lhs, command, desc)
    vim.keymap.set(mode, lhs, function() run(command) end, { desc = desc })
end

---Update a VS Code setting and report the new state.
---@param name string
---@param label string
local function toggle_config(name, label)
    local enabled = vscode().get_config(name)
    vscode().update_config(name, not enabled, 'global')
    vim.notify(label .. ': ' .. (not enabled and 'Enabled' or 'Disabled'))
end

function M.setup()
    if not M.enabled then
        return
    end

    -- Clipboard is already wired up by vscode-neovim before user config loads
    vim.notify = vscode().notify

    local defs = require('utils.picker').defs

    -- Finders: VS Code's native navigation surfaces
    map('n', defs.buffers.keys, 'workbench.action.showAllEditors', defs.buffers.desc)
    map('n', defs.files.keys, 'workbench.action.quickOpen', defs.files.desc)
    map(
        'n',
        defs.nvim_config_files.keys,
        function() vscode().action('workbench.action.quickOpen', { args = { vim.fn.stdpath 'config' } }) end,
        defs.nvim_config_files.desc
    )
    map('n', defs.git_status.keys, 'workbench.view.scm', defs.git_status.desc)
    map('n', defs.git_commits.keys, 'timeline.focus', defs.git_commits.desc)
    map('n', defs.keymaps.keys, 'workbench.action.openGlobalKeybindings', defs.keymaps.desc)
    map('n', defs.live_grep.keys, 'workbench.action.findInFiles', defs.live_grep.desc)
    map('n', defs.oldfiles.keys, 'workbench.action.openRecent', defs.oldfiles.desc)
    map('n', defs.blines.keys, 'actions.find', defs.blines.desc)
    map('n', defs.builtin.keys, 'workbench.action.showCommands', defs.builtin.desc)
    map('n', defs.resume.keys, 'workbench.action.quickOpen', defs.resume.desc)

    -- Neovim-only finders kept through vim.ui / built-in commands
    map('n', defs.help_tags.keys, function() vim.cmd.help() end, defs.help_tags.desc)
    map('n', defs.registers.keys, function() vim.cmd.registers() end, defs.registers.desc)
    -- defs.undotree has no VS Code equivalent; VS Code's Timeline is not an undo tree

    -- LSP: vscode-neovim already maps gd/gD/gO/gh/K to these commands
    map('n', defs.lsp_references.keys, 'editor.action.referenceSearch.trigger', defs.lsp_references.desc)
    map('n', defs.lsp_implementations.keys, 'editor.action.peekImplementation', defs.lsp_implementations.desc)
    map('n', defs.lsp_definitions.keys, 'editor.action.revealDefinition', defs.lsp_definitions.desc)
    map('n', defs.lsp_declarations.keys, 'editor.action.peekDeclaration', defs.lsp_declarations.desc)
    map('n', defs.lsp_workspace_symbols.keys, 'workbench.action.showAllSymbols', defs.lsp_workspace_symbols.desc)
    map('n', defs.lsp_document_symbols.keys, 'workbench.action.gotoSymbol', defs.lsp_document_symbols.desc)
    map('n', 'grn', 'editor.action.rename', 'LSP: Rename')

    -- Diagnostics
    map('n', '<leader>q', 'workbench.actions.view.problems', 'LSP: Open VS Code Problems')
    map('n', '<leader>td', 'workbench.action.togglePanel', 'Toggle VS Code panel')

    -- Formatting (VS Code formatters / LSP formatting)
    map('n', '<leader>b', 'editor.action.formatDocument', 'Format buffer')
    map('n', '<leader>tb', function() toggle_config('editor.formatOnSave', 'formatOnSave') end, 'Toggle format on save')

    -- Treesitter selection/folding replacements
    map({ 'x', 'o' }, '+', 'editor.action.smartSelect.expand', 'Expand selection')
    map({ 'x', 'o' }, '-', 'editor.action.smartSelect.shrink', 'Shrink selection')
    map('n', 'zc', 'editor.toggleFold', 'Toggle fold')
    map(
        'n',
        '<leader>tc',
        function() toggle_config('editor.stickyScroll.enabled', 'stickyScroll') end,
        'Toggle sticky scroll'
    )

    -- Editor groups. Alt keys need a passthrough in VS Code's keybindings.json,
    -- see the README.
    map('n', '<M-h>', 'workbench.action.navigateLeft', 'Move focus to the left editor group')
    map('n', '<M-l>', 'workbench.action.navigateRight', 'Move focus to the right editor group')
    map('n', '<M-j>', 'workbench.action.navigateDown', 'Move focus to the lower editor group')
    map('n', '<M-k>', 'workbench.action.navigateUp', 'Move focus to the upper editor group')
    map('n', '<M-Up>', 'workbench.action.increaseViewHeight', 'Increase editor group height')
    map('n', '<M-Down>', 'workbench.action.decreaseViewHeight', 'Decrease editor group height')
    map('n', '<M-Left>', 'workbench.action.decreaseViewWidth', 'Decrease editor group width')
    map('n', '<M-Right>', 'workbench.action.increaseViewWidth', 'Increase editor group width')

    -- Misc
    map('n', '<leader>R', 'vscode-neovim.restart', 'Restart Neovim')
    map('n', '<leader>tt', 'workbench.action.createTerminalEditor', 'Open a terminal in a new editor tab')
    map('n', '<leader>ts', 'workbench.action.terminal.toggleTerminal', 'Toggle the terminal panel')
    map('n', '<leader>tw', 'editor.action.toggleWordWrap', 'Toggle word wrap')
    map('n', '<C-w>c', 'workbench.action.closeActiveEditor', 'Close editor')
    map('n', '<bs>', 'markdown.togglePreview', 'Toggle markdown preview')

    -- Git: fugitive replacements
    map('n', '<leader>gs', 'workbench.view.scm', 'Git status')
    map('n', '<leader>gl', 'timeline.focus', 'Git history')
    map('n', '<leader>gL', 'timeline.focus', 'Git history for this file')
    map('n', '<leader>gc', 'timeline.focus', 'Git history for this file')
    map('n', '<leader>gd', 'git.openChange', 'Git diff this file')
    map('n', '<leader>gD', 'git.openHEADFile', 'Git diff against HEAD')

    -- Git: gitsigns replacements. VS Code's gutter provides the signs itself.
    map({ 'n', 'v' }, '[c', 'workbench.action.editor.previousChange', 'Previous git change')
    map({ 'n', 'v' }, ']c', 'workbench.action.editor.nextChange', 'Next git change')
    map('n', '<leader>ht', 'git.blame.toggleEditorDecoration', 'Toggle line blame')
    map('n', '<leader>hb', 'git.blame.toggleStatusBarItem', 'Blame line in status bar')
    map('n', '<leader>hB', 'git.blame.toggleEditorDecoration', 'Blame annotations')
    map('n', '<leader>hp', 'git.openChange', 'Preview hunk')
    map('n', '<leader>hs', 'git.stageSelectedRanges', 'Stage hunk/selection')
    map('n', '<leader>hS', 'git.stageFile', 'Stage file')
    map('n', '<leader>hr', 'git.revertSelectedRanges', 'Reset hunk/selection')
    -- <leader>hR (reset whole buffer) has no safe native equivalent
end

return M
