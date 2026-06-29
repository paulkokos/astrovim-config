return {
  -- blink-cmp-copilot: adds Copilot as a completion source inside blink.cmp
  {
    "giuxtaposition/blink-cmp-copilot",
    dependencies = { "zbirenbaum/copilot.lua" },
    lazy = true,
  },
  -- Configure blink.cmp to include the copilot source
  {
    "Saghen/blink.cmp",
    dependencies = { "giuxtaposition/blink-cmp-copilot" },
    opts = {
      sources = {
        min_keyword_length = 2,
        default = { "lsp", "path", "snippets", "buffer", "copilot" },
        providers = {
          copilot = {
            name = "copilot",
            module = "blink-cmp-copilot",
            score_offset = 100, -- show copilot suggestions at the top
            async = true,
          },
        },
      },
      keymap = {
        ["<Tab>"] = {
          -- 1. navigate blink menu if open
          -- 2. accept copilot ghost text if visible
          -- 3. forward snippet field
          -- 4. fallback to normal Tab
          function(cmp)
            if cmp.is_visible() then
              return cmp.select_next()
            elseif require("copilot.suggestion").is_visible() then
              require("copilot.suggestion").accept()
              return true
            end
          end,
          "snippet_forward",
          "fallback",
        },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        ["<CR>"] = { "accept", "fallback" },
        ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-e>"] = { "hide" },
        ["<C-d>"] = { "scroll_documentation_down", "fallback" },
        ["<C-u>"] = { "scroll_documentation_up", "fallback" },
      },
      fuzzy = {
        prebuilt_binaries = { download = true },
      },
      completion = {
        trigger = {
          show_on_insert_on_trigger_character = true,
          show_after_accept_default = true,
          debounce_ms = 0,      -- show immediately on keystroke
          show_in_snippet = true,
        },
        list = {
          max_items = 10,       -- fewer items = faster rendering
        },
        ghost_text = { enabled = true },
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 500, -- doc popup can afford a slight delay
          treesitter_highlighting = false, -- skip treesitter in docs (nvim 0.12 compat)
        },
        menu = {
          draw = {
            columns = {
              { "label", "label_description", gap = 1 },
              { "kind_icon", "kind", gap = 1 },
              { "source_name" },
            },
          },
        },
      },
    },
  },
}
