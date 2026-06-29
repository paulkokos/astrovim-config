return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    features = {
      codelens = true,
      inlay_hints = false, -- disabled: nvim 0.12.0 inlay_hint extmark col bug
      semantic_tokens = true,
    },
    formatting = {
      format_on_save = {
        enabled = true,
        ignore_filetypes = { "markdown" },
      },
      -- Let prettier handle JS/TS formatting, not ts_ls
      disabled = { "ts_ls" },
      timeout_ms = 2000,
    },
    config = {
      -- Python: Pyright configured for Django project
      pyright = {
        settings = {
          python = {
            analysis = {
              typeCheckingMode = "basic",
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "openFilesOnly",
              -- Django stubs support
              extraPaths = { "backend" },
            },
            venvPath = ".",
            pythonPath = vim.fn.exepath("python3") or "python3",
          },
        },
      },
      -- Tailwind: cover all React/HTML filetypes
      tailwindcss = {
        filetypes = {
          "html", "css",
          "javascript", "javascriptreact",
          "typescript", "typescriptreact",
        },
        settings = {
          tailwindCSS = {
            experimental = {
              classRegex = {
                { "clsx\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
                { "cn\\(([^)]*)\\)", "(?:'|\"|`)([^']*)(?:'|\"|`)" },
                { "cva\\(([^)]*)\\)", "[\"'`]([^\"'`]*).*?[\"'`]" },
              },
            },
          },
        },
      },
      -- YAML: aware of Docker Compose schema
      yamlls = {
        settings = {
          yaml = {
            schemas = {
              ["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json"] = {
                "docker-compose*.yml",
                "docker-compose*.yaml",
              },
            },
          },
        },
      },
      -- Stylelint: recognize Tailwind directives
      stylelint_lsp = {
        settings = {
          stylelintplus = {
            autoFixOnFormat = true,
          },
        },
      },
    },
    handlers = {
      ruff_lsp = false,      -- pyright handles Python linting
      htmx = false,          -- project uses React, not HTMX
    },
  },
}
