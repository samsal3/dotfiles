vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.o.tabstop = 8
vim.o.shiftwidth = 8
vim.o.expandtab = true
vim.o.laststatus = 0
vim.o.guicursor = ""
vim.o.termguicolors = true
vim.o.cmdheight = 0

require("vim._core.ui2").enable({
        msg = { target = "msg" },
})

vim.api.nvim_create_autocmd("FileType", {
        pattern = { "c", "cpp" },
        callback = function()
                vim.bo.makeprg = "cmake --build build"
                if vim.fn.has("win32") == 1 then
                        vim.bo.errorformat = "%f(%l\\,%c): %m,%f(%l): %m," .. vim.go.errorformat
                else
                        vim.bo.errorformat = "%Dninja: Entering directory `%f'," .. vim.go.errorformat
                end
        end,
})

vim.pack.add({
        { src = "https://github.com/ibhagwan/fzf-lua" },
        { src = "https://github.com/GustavoPrietoP/doom-themes.nvim" },
        { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
        { src = "https://github.com/nvim-lualine/lualine.nvim" },
        { src = "https://github.com/neovim/nvim-lspconfig" },
        { src = "https://github.com/mason-org/mason.nvim" },
        { src = "https://github.com/mason-org/mason-lspconfig.nvim" },
})

vim.g.gruvbox_contrast_dark = "hard"
vim.g.gruvbox_bold = 0
vim.cmd.colorscheme("doom-gruvbox")

local ts_languages = { "c", "cpp", "lua", "gitcommit" }

local ts_filetypes = {}
for _, lang in ipairs(ts_languages) do
        vim.list_extend(ts_filetypes, vim.treesitter.language.get_filetypes(lang))
end

require("nvim-treesitter").install(ts_languages)

vim.api.nvim_create_autocmd("FileType", {
    desc = "Start treesitter",
    group = vim.api.nvim_create_augroup("start_treesitter", { clear = true }),
    pattern = ts_filetypes,
    callback = function(ev)
        vim.treesitter.start(ev.buf)
    end,
})

require("lualine").setup({
        options = {
                icons_enabled = false,
                theme = "gruvbox",
                component_separators = { left = '|', right = '|' },
                section_separators = { left = '', right = '' },
        }
})

require("mason").setup()

vim.lsp.config("lua_ls", {
        settings = {
                Lua = {
                        runtime = { version = "LuaJIT" },
                        workspace = {
                                checkThirdParty = false,
                                library = { vim.env.VIMRUNTIME },
                        },
                },
        },
})

require("mason-lspconfig").setup({
        ensure_installed = { "clangd", "lua_ls" },
})

vim.diagnostic.config({ virtual_text = true, signs = false })

vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("lsp_attach", { clear = true }),
        callback = function(ev)
                local client = vim.lsp.get_client_by_id(ev.data.client_id)
                if client and client:supports_method("textDocument/completion") then
                        vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
                end
        end,
})

local fzf = require("fzf-lua")
fzf.setup({
        winopts = {
                height = 0.40,
                width  = 1.00,
                row    = 1.00,
                col    = 0.00,
                preview = {
                        layout     = "horizontal",
                        horizontal = "right:50%",
                },
        },
})

vim.keymap.set("n", "<leader>f", fzf.files, { desc = "Find files in project" })
vim.keymap.set("n", "<leader>b", fzf.buffers, { desc = "Open buffers" })

vim.keymap.set("n", "<leader>g", fzf.live_grep, { desc = "Live grep project" })
vim.keymap.set("n", "<leader>w", fzf.grep_cword, { desc = "Grep word under cursor" })
vim.keymap.set("v", "<leader>g", fzf.grep_visual, { desc = "Grep selection" })

vim.keymap.set("n", "<leader>t", fzf.tags, { desc = "Project tags" })
vim.keymap.set("n", "<leader>T", fzf.btags, { desc = "Tags in current buffer" })
vim.keymap.set("n", "<leader>]", fzf.tags_grep_cword, { desc = "Tags matching word under cursor" })

