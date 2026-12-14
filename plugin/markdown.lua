if vim.g.vscode then
    return
end

local add = require('utils.pack').add

---Scry renders over the whole buffer and sets its own conceal options. LSP
---hovers, signature help and completion docs are floating windows whose
---markdown nvim already renders itself, so never toggle scry from one.
---@return boolean
local function in_float() return vim.api.nvim_win_get_config(0).relative ~= '' end

add {
    {
        src = 'vi6jm/scry.nvim',
        name = 'scry',
        git_host = 'codeberg',
        config = function()
            -- codecompanion has no parser of its own; scry parses fenced blocks
            vim.treesitter.language.register('markdown', 'codecompanion')
            require('scry').setup {
                enable = false,
                filetype = { 'markdown', 'codecompanion' },
            }
        end,
        keys = {
            {
                '<bs>',
                function()
                    if in_float() then
                        return
                    end
                    vim.cmd 'Scry toggle'

                    -- Scry only clears its extmarks when disabled, leaving the
                    -- buffer concealled (and syntax hidden) with no render
                    local opts = require('scry')['buf-opts'][vim.api.nvim_get_current_buf()]
                    if opts and not opts.enable then
                        vim.wo.conceallevel = vim.go.conceallevel
                        vim.wo.concealcursor = vim.go.concealcursor
                    end
                end,
                desc = 'Toggle scry markdown render',
            },
        },
    },
    {
        src = 'iamcco/markdown-preview.nvim',
        events = { 'FileType' },
        pattern = 'markdown',
        config = function()
            vim.api.nvim_create_user_command(
                'MarkdownPreviewBuild',
                function() vim.fn['mkdp#util#install']() end,
                { desc = 'Install Markdown Preview' }
            )
        end,
    },
}
