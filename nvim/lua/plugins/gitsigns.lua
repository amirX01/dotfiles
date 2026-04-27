return {
  "lewis6991/gitsigns.nvim",
  opts = {
    current_line_blame = true, -- فعال کردن نمایش نام نویسنده
    current_line_blame_opts = {
      virt_text = true,
      virt_text_pos = "eol", -- انتهای خط نشون بده
      delay = 500, -- بعد از نیم ثانیه مکث روی خط ظاهر بشه
    },
    current_line_blame_formatter = "󰊢 <author>, <author_time:%Y-%m-%d> • <summary>",
  },
}
