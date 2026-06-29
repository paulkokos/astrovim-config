return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {
        -- Python
        "pyright",
        "black",
        "isort",
        -- TypeScript / React (ts_ls installed by astrocommunity typescript pack,
        -- but prettier and eslint need explicit install)
        "prettier",
        "eslint-lsp",
        -- CSS / Tailwind
        "stylelint",
        "tailwindcss-language-server",
        -- JSON / YAML / Docker
        "json-lsp",
        "yaml-language-server",
        "dockerfile-language-server",
        "docker-compose-language-service",
        -- Lua
        "lua-language-server",
        "stylua",
        -- Debug
        "debugpy",
      },
    },
  },
}
