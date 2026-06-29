return {
  "greggh/claude-code.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  config = function()
    require("claude-code").setup({
      -- Claude Code CLI command
      command = "claude",

      -- Window configuration
      window = {
        split_ratio = 0.35,       -- Window size (35% of screen width)
        position = "vertical",    -- Vertical split on the right
        enter_insert = true,      -- Auto-enter insert mode
        hide_numbers = true,      -- Hide line numbers in terminal
      },

      -- Auto-refresh configuration
      refresh = {
        enable = true,
        updatetime = 100,         -- Check for file changes every 100ms
        show_notifications = true,
      },

      -- Keybindings
      keymaps = {
        toggle = {
          normal = "<C-,>",       -- Ctrl+comma in normal mode
          terminal = "<C-,>",     -- Ctrl+comma in terminal mode
        },
      },
    })

    -- Additional custom keybindings for AstroVim
    vim.keymap.set("n", "<leader>cc", "<cmd>ClaudeCode<cr>", { desc = "Toggle Claude Code" })
    vim.keymap.set("n", "<leader>cn", "<cmd>ClaudeCode<cr>", { desc = "New Claude Code conversation" })
    vim.keymap.set("n", "<leader>cr", "<cmd>ClaudeCodeContinue<cr>", { desc = "Continue Claude Code conversation" })
    vim.keymap.set("n", "<leader>cv", "<cmd>ClaudeCodeVerbose<cr>", { desc = "Claude Code verbose mode" })
    vim.keymap.set("n", "<leader>cs", "<cmd>ClaudeCodeResume<cr>", { desc = "Resume Claude Code conversation" })
  end,
}
