-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Format document
map("n", "<leader>cf", function()
  require("conform").format({
    async = true,
    lsp_format = "fallback",
  })
end, { desc = "Format Document" })

-- LSP hover
map("n", "K", vim.lsp.buf.hover, {
  desc = "Hover Documentation",
})

-- Rename variable/class
map("n", "<leader>cr", vim.lsp.buf.rename, {
  desc = "Rename Symbol",
})
