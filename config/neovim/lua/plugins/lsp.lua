return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      local on_attach = function(_, bufnr)
        local map = function(keys, fn, desc)
          vim.keymap.set("n", keys, fn, { buffer = bufnr, desc = desc, silent = true })
        end

        map("gd", vim.lsp.buf.definition, "Go to definition")
        map("gD", vim.lsp.buf.declaration, "Go to declaration")
        map("gr", vim.lsp.buf.references, "References")
        map("gi", vim.lsp.buf.implementation, "Implementation")
        map("K", vim.lsp.buf.hover, "Hover docs")
        map("<leader>rn", vim.lsp.buf.rename, "Rename")
        map("<leader>ca", vim.lsp.buf.code_action, "Code action")
        map("]d", function() vim.diagnostic.jump({ count = 1 }) end, "Next diagnostic")
        map("[d", function() vim.diagnostic.jump({ count = -1 }) end, "Prev diagnostic")
        map("<leader>dd", function() vim.diagnostic.open_float() end, "Line diagnostic")
      end

      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", {}),
        callback = function(ev)
          on_attach(nil, ev.buf)

          -- Go: built-in LSP completion, pops up after "." (e.g. os.)
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          if client and client.name == "gopls" then
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
          end
        end,
      })

      vim.diagnostic.config({
        virtual_text = { prefix = "●" },
        signs = {
          text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.HINT] = " ",
            [vim.diagnostic.severity.INFO] = " ",
          },
        },
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })

      require("mason-lspconfig").setup({
        ensure_installed = { "gopls", "clangd" },
      })

      local capabilities = vim.lsp.protocol.make_client_capabilities()
      local clangd_caps = vim.tbl_deep_extend("force", {}, capabilities, {
        offsetEncoding = { "utf-16", "utf-32" },
      })

      vim.lsp.config("gopls", {
        capabilities = capabilities,
        settings = {
          gopls = {
            analyses = { unusedparams = true, shadow = true },
            staticcheck = true,
            gofumpt = true,
          },
        },
      })
      vim.lsp.enable("gopls")

      vim.lsp.config("clangd", {
        capabilities = clangd_caps,
        init_options = {
          fallbackFlags = { "-std=c11", "-Wall", "-Wextra" },
        },
      })
      vim.lsp.enable("clangd")
    end,
  },
}
