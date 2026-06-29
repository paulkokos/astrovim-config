-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

-- Set font for GUI clients
vim.opt.guifont = "JetBrains Mono:h12"

-- Workaround for nvim 0.12.0 regression: TSNode:range() crashes during
-- markdown injection parsing (embedded code block language detection).
-- Clear the injection query after all plugins load so no parser can use it.
vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    pcall(vim.treesitter.query.set, "markdown", "injections", "")
    pcall(vim.treesitter.query.set, "markdown_inline", "injections", "")
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "markdown" },
  callback = function(args)
    local buf = args.buf
    -- Force aerial to use only its built-in markdown backend (not treesitter).
    pcall(vim.api.nvim_buf_set_var, buf, "aerial_backends", { "markdown" })
    -- Disable vim-illuminate for this buffer after all plugins have attached.
    vim.defer_fn(function()
      if vim.api.nvim_buf_is_valid(buf) then
        pcall(function()
          vim.api.nvim_buf_call(buf, function()
            require("illuminate").pause_buf()
          end)
        end)
      end
    end, 50)
  end,
})
