-- One colorscheme for both modes; it follows 'background'. The require makes a
-- missing plugin fall back to Nord.
require("solarized").setup({
  -- The stock light selection and Telescope's selected row barely show against
  -- the page, so use the plugin's stronger greys.
  on_highlights = function()
    if vim.o.background == "dark" then
      return { TelescopeSelection = { fg = "#eee8d5", bg = "#2c4e56", bold = true } }
    end
    return {
      Visual = { fg = "#073642", bg = "#cccdc2" },
      TelescopeSelection = { fg = "#073642", bg = "#cccdc2", bold = true },
    }
  end,
})
return { dark = "solarized", light = "solarized" }
