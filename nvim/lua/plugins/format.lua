return {
  "stevearc/conform.nvim",
  event = "BufReadPost",
  opts = {},
  config = function()
    require("conform").setup({
      formatters_by_ft = {
        lua = { "stylua" },
        python = {
          -- "isort",
          "black",
        },
        cpp = { "clang-format" },
        cmake = { "gersemi" },
        json = { "prettier" },
        jsonc = { "prettier" },
      },
      format_on_save = false, -- 关闭保存时自动格式化
    })

    -- 手动格式化快捷键：<leader>cf
    vim.keymap.set({ "n", "v" }, "<leader>cf", function()
      require("conform").format({ async = true, lsp_format = "fallback" })
    end, { desc = "Format buffer" })
  end,
}
