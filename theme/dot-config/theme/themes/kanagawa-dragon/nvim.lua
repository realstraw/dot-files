-- Every variant reports its name as "kanagawa", so choose them here: Neovim
-- reloads by that name when 'background' changes.
require("kanagawa").setup({ background = { dark = "dragon", light = "lotus" } })
return { dark = "kanagawa", light = "kanagawa" }
