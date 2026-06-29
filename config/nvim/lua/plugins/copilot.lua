-- GitHub Copilot - Lua version
-- Better integration with AstroNvim's completion engine (nvim-cmp)

return {
  "zbirenbaum/copilot.lua",
  -- Lua-based Copilot (better than copilot.vim for AstroNvim)
  cmd = "Copilot",
  -- Load on :Copilot command
  event = "InsertEnter",
  -- Load when entering insert mode

  opts = {
    panel = {
      enabled = true,
      -- Enable Copilot panel (can be toggled)
      auto_refresh = false,
      -- Don't auto refresh
      keymap = {
        jump_prev = "[[",
        -- Jump to previous suggestion
        jump_next = "]]",
        -- Jump to next suggestion
        accept = "<CR>",
        -- Accept suggestion with Enter
        refresh = "gr",
        -- Refresh suggestions
        open = "<M-CR>",
        -- Open panel with Alt+Enter
      },
      layout = {
        position = "bottom",
        -- Panel at bottom
        ratio = 0.4,
        -- 40% of screen height
      },
    },
    suggestion = {
      enabled = true,
      auto_trigger = true,
      debounce = 75,
      keymap = {
        accept = false, -- handled by blink.cmp Tab keymap below
        next = "<M-]>",
        prev = "<M-[>",
        dismiss = "<C-e>",
      },
    },
    filetypes = {
      yaml = true,
      markdown = true,
      help = false,
      gitcommit = false,
      gitrebase = false,
      hgcommit = false,
      svn = false,
      cvs = false,
      ["."] = false,
      -- Disable for dotfiles
      javascript = true,
      typescript = true,
      html = true,
      css = true,
    },
    copilot_node_command = "node",
    -- Path to Node.js
    server_opts_overrides = {},
  },
}
