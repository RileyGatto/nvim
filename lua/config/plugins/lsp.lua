return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    local lsp_servers = { "lua_ls", "bashls", "pyright", "clangd", "omnisharp", "html", "cssls", "ts_ls" }

    vim.diagnostic.config({
      virtual_text = { prefix = "--", spacing = 2 },
      signs = true,
      underline = true,
      update_in_insert = false,
      severity_sort = true,
      float = { border = "rounded", source = true, header = "", prefix = "" },
    })

    -- Defaults applied to every server
    vim.lsp.config("*", {
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })

    vim.api.nvim_create_autocmd("CursorHold", {
      callback = function()
        vim.diagnostic.open_float(nil, { focusable = false })
      end,
    })

    -- Optional keymaps or LSP attach logic
    vim.api.nvim_create_autocmd("LspAttach", {
      callback = function(args)
        -- args.buf is the buffer, args.data.client_id the client
      end,
    })

    -- Installs the servers and calls vim.lsp.enable() for each one
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = lsp_servers,
      automatic_enable = true,
    })
  end,
}
