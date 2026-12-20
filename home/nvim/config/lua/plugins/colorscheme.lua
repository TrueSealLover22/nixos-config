return {
-- install gruvbox with transparency enabled
{
  "ellisonleao/gruvbox.nvim",
  priority = 1000,
  opts = {
    transparent_mode = true,
  },
},

-- tell LazyVim to use it
{
  "LazyVim/LazyVim",
  opts = {
    colorscheme = "gruvbox",
  },
},
}
