return {
  "stevearc/oil.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    -- تنظیمات کلیدها داخل خود پنجره Oil
    keymaps = {
      ["<Esc>"] = "actions.close", -- بستن با اسکیپ
      ["q"] = "actions.close",     -- بستن با q
    },
  },
  -- تنظیم شورت‌کات برای باز کردن به صورت شناور
  keys = {
    { "-", "<cmd>lua require('oil').toggle_float()<CR>", desc = "Open Oil in Float" }
  }
}

