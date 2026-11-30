-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
  pattern = "settings.json",
  callback = function(event)
    local path = vim.api.nvim_buf_get_name(event.buf)
    local settings = vim.fn.expand("~/.claude/settings.json")
    if path == settings or vim.fn.resolve(path) == vim.fn.resolve(settings) then
      vim.b[event.buf].autoformat = false
    end
  end,
})
