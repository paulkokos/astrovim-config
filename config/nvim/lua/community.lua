-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

---@type LazySpec
return {
  "AstroNvim/astrocommunity",
  -- Import language packs for HTML, CSS, and JavaScript
  { import = "astrocommunity.pack.html-css" },
  { import = "astrocommunity.pack.typescript" }, -- Includes JavaScript support
  -- import/override with your plugins folder
}
