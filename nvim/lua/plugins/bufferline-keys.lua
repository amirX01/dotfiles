return {
  {
    "akinsho/bufferline.nvim",
    keys = function()
      local keys = {}
      for i = 1, 9 do
        table.insert(keys, {
          "<leader>" .. i,
          "<cmd>BufferLineGoToBuffer " .. i .. "<CR>",
          mode = "n",
          desc = "Go to buffer " .. i,
        })
      end
      return keys
    end,
  },
}
