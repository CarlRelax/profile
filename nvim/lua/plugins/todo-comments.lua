return {
  -- Highlight todo, notes, etc in comments
  -- FIX: FIXME: ISSUE: BUG: FIXIT:
  -- TODO:
  -- NOTE: INFO:
  -- HACK:
  -- WARN: WARNING: XXX:
  -- PERF: OPTIM: PERFORMANCE: OPTIMIZE:
  -- TEST: TESTING: PASSED:
  "folke/todo-comments.nvim",
  event = "VimEnter",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = { signs = true },
  keys = {
    {
      "<leader>xt",
      function()
        local bufs = {}
        for _, b in ipairs(vim.api.nvim_list_bufs()) do
          if vim.bo[b].buflisted then
            bufs[b] = true
          end
        end
        require("trouble").toggle({
          mode = "todo",
          filter = function(items)
            local keep, drop = {}, {}
            for _, item in ipairs(items) do
              if item.buf ~= nil and bufs[item.buf] then
                keep[#keep + 1] = item
              else
                drop[#drop + 1] = item
              end
            end
            return keep, drop
          end,
        })
      end,
      desc = "Todo in Open Buffers (Trouble)",
    },
  },
}
