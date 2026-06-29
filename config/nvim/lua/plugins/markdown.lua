-- Workaround for nvim 0.12.0: TSNode methods (range, type, etc.) changed API.
-- Disable treesitter-based features for markdown to prevent crashes.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.highlight = opts.highlight or {}
      opts.highlight.disable = opts.highlight.disable or {}
      if type(opts.highlight.disable) == "table" then
        vim.list_extend(opts.highlight.disable, { "markdown", "markdown_inline" })
      end
      return opts
    end,
  },
  {
    "stevearc/aerial.nvim",
    -- Pin to 3.1.0+ which fixes deprecated iter_matches({all=false}) crash on nvim 0.12
    commit = "645d108a5242ec7b378cbe643eb6d04d4223f034",
  },
  {
    "RRethy/vim-illuminate",
    opts = function(_, opts)
      local orig = opts.should_enable
      opts.should_enable = function(bufnr)
        if vim.bo[bufnr].filetype == "markdown" then return false end
        return orig and orig(bufnr) or true
      end
      return opts
    end,
  },
}
