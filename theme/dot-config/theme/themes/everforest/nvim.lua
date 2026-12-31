-- One colorscheme for both modes; it follows 'background', which is already set
-- when this file is read.
vim.g.everforest_background = "hard"
-- Use the background of Ghostty's Everforest Hard themes. That is the plugin's
-- bg_dim, so swap the two to keep popups distinct. In light mode it is also bg2
-- (floats, status line), which moves to the palette's bg4.
if vim.o.background == "dark" then
  vim.g.everforest_colors_override = {
    bg0 = { "#1e2326", "233" },
    bg_dim = { "#272e33", "235" },
  }
else
  vim.g.everforest_colors_override = {
    bg0 = { "#f2efdf", "223" },
    bg_dim = { "#fffbef", "230" },
    bg2 = { "#e8e5d5", "223" },
    -- The stock tints are invisible on this bg0: bg_visual is the selection,
    -- bg_green is Telescope's selected row and added diff lines.
    bg_visual = { "#d3d9a5", "187" },
    bg_green = { "#c5dfb8", "151" },
  }
end
return { dark = "everforest", light = "everforest" }
