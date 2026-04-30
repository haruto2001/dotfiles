return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    signs = {
      add = { text = "+" },
      change = { text = "~" },
      delete = { text = "_" },
      topdelete = { text = "‾" },
      changedelete = { text = "~" },
    },
    on_attach = function(bufnr)
      local gs = require("gitsigns")
      local opts = { buffer = bufnr }
      vim.keymap.set("n", "]c", function() gs.next_hunk() end, opts)
      vim.keymap.set("n", "[c", function() gs.prev_hunk() end, opts)
      vim.keymap.set("n", "<leader>hs", gs.stage_hunk, opts)
      vim.keymap.set("n", "<leader>hr", gs.reset_hunk, opts)
      vim.keymap.set("n", "<leader>hb", function() gs.blame_line({ full = true }) end, opts)
    end,
  },
}
