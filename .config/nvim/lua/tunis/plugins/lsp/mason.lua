return {
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      -- list of servers for mason to install
      ensure_installed = {
        "cssls",
        "emmet_ls",
        "graphql",
        "html",
        "lua_ls",
        "prismals",
        "pyright",
        "sqlls",
        "svelte",
        "tailwindcss",
        "ts_ls",
      },
      -- jdtls is started by nvim-jdtls in ftplugin/java.lua; enabling it here too
      -- would launch a second, conflicting jdtls instance on the same project.
      -- eslint: nvim-lint already runs eslint_d (linting.lua); the eslint LSP
      -- would duplicate its diagnostics and complains in projects without a
      -- local eslint ("Unable to find ESLint library").
      automatic_enable = {
        exclude = { "jdtls", "eslint" },
      },
    },
    dependencies = {
      {
        "williamboman/mason.nvim",
        opts = {
          ui = {
            icons = {
              package_installed = "✓",
              package_pending = "➜",
              package_uninstalled = "✗",
            },
          },
        },
      },
      "neovim/nvim-lspconfig",
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {
        "black", -- python formatter
        "eslint_d",
        "isort", -- python formatter
        "prettier", -- prettier formatter
        "pylint",
        "sql-formatter",
        "stylua", -- lua formatter
        "java-debug-adapter", -- jdtls bundle: debugging, main class discovery
        "java-test", -- jdtls bundle: running JUnit/TestNG tests
      },
    },
    dependencies = {
      "williamboman/mason.nvim",
    },
  },
}
