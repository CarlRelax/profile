return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
  },
  event = "BufReadPre",
  opts = {
    servers = {
      bashls = {},
      lua_ls = {
        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim", "Snacks" },
            },
          },
        },
      },
      -- 根据项目 compile_commands.json 里记录的编译器自动选择 clangd:
      -- Android NDK 工具链 -> NDK clangd; glibc/主机工具链 -> 系统 clangd
      clangd = {
        cmd = (function()
          local sys = "/usr/bin/clangd"
          local ndk = "/opt/android-ndk-r29/toolchains/llvm/prebuilt/linux-x86_64/bin/clangd"
          local ok, head = pcall(function()
            return table.concat(vim.fn.readfile("compile_commands.json", "", 12), "\n")
          end)
          if ok and head:find("android%-ndk", 1, true) and vim.uv.fs_stat(ndk) then
            return { ndk }
          end
          return { sys }
        end)(),
      },
      pyright = {},
      neocmake = {},
    },
  },
  config = function(_, opts)
    local navbuddy = require("nvim-navbuddy")
    local navic = require("nvim-navic")
    local on_attach = function(client, bufnr)
      if client.server_capabilities.documentSymbolProvider then
        navic.attach(client, bufnr)
        navbuddy.attach(client, bufnr)
      end
    end
    for server, config in pairs(opts.servers) do
      vim.lsp.config[server] = vim.tbl_deep_extend("force", config, {
        on_attach = on_attach,
      })
    end
    require("mason").setup()
    vim.diagnostic.config({
      virtual_text = true,
    })

    vim.lsp.enable({ "clangd", "lua_ls", "pyright", "neocmake", "bashls" })
  end,
}
