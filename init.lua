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

-- leader key
vim.g.mapleader = " "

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
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      local builtin = require("telescope.builtin")

      -- 以前開いたファイル
      vim.keymap.set("n", "<leader>fr", builtin.oldfiles,
        { desc = "Recent files" })

      -- 現在のディレクトリ以下からファイル名検索
      vim.keymap.set("n", "<leader>ff", builtin.find_files,
        { desc = "Find files" })

      -- ファイル内容を全文検索
      vim.keymap.set("n", "<leader>fg", builtin.live_grep,
        { desc = "Live grep" })

      -- 現在開いているバッファ
      vim.keymap.set("n", "<leader>fb", builtin.buffers,
        { desc = "Buffers" })
    end,
  },
})

-- 日本語文章向け
vim.opt.formatoptions:append({ "m", "M" })
vim.opt.wrap = true
vim.opt.breakindent = true
vim.opt.showbreak = "↪ "
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("i", "jk", "<Esc>", { noremap = true, silent = true })
vim.keymap.set("i", "kj", "<Esc>", { noremap = true, silent = true })
