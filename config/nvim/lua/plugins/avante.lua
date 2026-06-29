-- Avante.nvim - AI code assistant using Claude
-- Chat with Claude directly in Neovim for code help

return {
  "yetone/avante.nvim",
  -- Main Avante plugin
  event = "VeryLazy",
  -- Load plugin lazily to improve startup time
  lazy = false,
  -- Set to false to load immediately
  version = false,
  -- Use the latest version
  build = "make",
  -- Build Avante templates on installation

  opts = {
    -- Avante configuration options
    provider = "claude",
    -- Use Claude as the AI provider

    -- New provider configuration format
    providers = {
      claude = {
        endpoint = "https://api.anthropic.com",
        -- Anthropic API endpoint
        model = "claude-3-5-sonnet-latest",
        -- Claude model to use (latest Sonnet 3.5)
        -- Using "latest" to always get the newest version
        -- Extra request body parameters (new format)
        extra_request_body = {
          max_tokens = 4096,
          -- Maximum tokens in response
          temperature = 0,
          -- Temperature for responses (0 = more focused, 1 = more creative)
        },
      },
    },

    behaviour = {
      auto_suggestions = true,
      -- Enable automatic suggestions
      auto_set_highlight_group = true,
      -- Automatically set highlight groups
      auto_set_keymaps = true,
      -- Automatically set keymaps
      auto_apply_diff_after_generation = false,
      -- Don't auto-apply code changes (you review first)
      support_paste_from_clipboard = false,
      -- Disable clipboard paste support
    },

    mappings = {
      -- Keyboard shortcuts for Avante
      ask = "<leader>aa",
      -- <leader>aa to ask Claude a question
      edit = "<leader>ae",
      -- <leader>ae to edit with Claude's help
      refresh = "<leader>ar",
      -- <leader>ar to refresh
      diff = {
        ours = "co",
        -- Choose your version in diff
        theirs = "ct",
        -- Choose Claude's version in diff
        both = "cb",
        -- Keep both versions
        next = "]x",
        -- Next diff
        prev = "[x",
        -- Previous diff
      },
    },

    windows = {
      wrap = true,
      -- Wrap text in chat window
      width = 30,
      -- Width of sidebar (percentage)
      sidebar_header = {
        align = "center",
        -- Center the header
        rounded = true,
        -- Rounded corners
      },
    },

    hints = {
      enabled = true,
      -- Show helpful hints
    },
  },

  -- Dependencies required by Avante
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    -- Syntax parsing
    "stevearc/dressing.nvim",
    -- Better UI for inputs
    "nvim-lua/plenary.nvim",
    -- Utility functions
    "MunifTanjim/nui.nvim",
    -- UI components

    -- Icons support (optional)
    {
      "nvim-tree/nvim-web-devicons",
      -- File icons
      lazy = true,
    },

    -- Image support (optional, for rendering images)
    {
      "HakonHarnes/img-clip.nvim",
      event = "VeryLazy",
      opts = {
        default = {
          embed_image_as_base64 = false,
          prompt_for_file_name = false,
          drag_and_drop = {
            insert_mode = true,
          },
        },
      },
    },

    -- File picker integration (optional)
    {
      "MeanderingProgrammer/render-markdown.nvim",
      enabled = false, -- disabled: incompatible with nvim 0.12.0 (TSNode:range() removed)
      opts = {
        file_types = { "markdown", "Avante" },
      },
      ft = { "markdown", "Avante" },
    },
  },
}
