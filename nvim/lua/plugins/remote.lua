return {
  {
    "amitds1997/remote-nvim.nvim",
    version = "*", -- استفاده از آخرین ورژن ریلیز شده
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-telescope/telescope.nvim", -- برای انتخاب هوشمند بین سرورها
    },
    config = true, -- این خودش به صورت خودکار .setup() رو اجرا می‌کنه
  },
}
