return {
  {
    "isakbm/gitgraph.nvim",
    dependencies = { "sindrets/diffview.nvim" },
    keys = {
      {
        "<leader>gl",
        function()
          require("gitgraph").draw({}, { all = true, max_count = 5000 })
        end,
        desc = "GitGraph - Full Featured Graph",
      },
    },
    opts = {
      symbols = {
        merge_commit = "",
        commit = "",
        merge_commit_end = "",
        commit_end = "",

        -- این بخش برای اون منحنی‌های قشنگه
        G_left = "╮",
        G_right = "╭",
        G_bottom = "╯",
        G_top = "╰",
        G_vertical = "│",
        G_horizontal = "─",
      },
      format = {
        timestamp = "%H:%M:%S %d-%m-%Y",
        fields = { "hash", "timestamp", "author", "branch_name", "tag" },
      },
      hooks = {
        -- وقتی روی یک کامیت اینتر بزنی، Diffview باز میشه تا تغییرات رو ببینی
        on_click_commit = function(commit)
          vim.cmd("DiffviewOpen " .. commit.hash .. "^!")
        end,
      },
    },
  },
}
