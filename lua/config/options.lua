-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50"
vim.opt.scrolloff = 8

-- tree-sitter on Windows defaults to MSVC (cl.exe), which isn't installed; use MinGW gcc
-- (kulala builds its kulala_http parser with it the first time a .http file opens)
if vim.fn.has("win32") == 1 and vim.fn.executable("gcc") == 1 then
  vim.env.CC = "gcc"
end
