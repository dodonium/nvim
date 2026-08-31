-- lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

-- plugins
require("lazy").setup({
  {
    "drop-stones/im-switch.nvim",
    event = { "InsertEnter", "CmdlineEnter" },
    opts = {},
  },
  {
    "petertriho/nvim-scrollbar",
    opts = {},
  },
})

-- 日本語文章向け
vim.opt.formatoptions:append({ "m", "M" })
vim.opt.wrap = true
vim.opt.breakindent = true
vim.opt.showbreak = "↪ "
vim.keymap.set("i", "jk", "<Esc>", { noremap = true, silent = true })
