local theme = require("config.theme")

if theme.profile == "gruvbox" then
  return {
    {
      "ellisonleao/gruvbox.nvim",
      name = "gruvbox",
      lazy = false,
      priority = 1000,
      opts = {
        contrast = "hard",
        bold = true,
        italic = {
          strings = true,
          comments = true,
          operators = false,
        },
        transparent_mode = true,
        integrations = {
          telescope = true,
          which_key = true,
          dap = {
            enable = true,
          },
        },
      },
      config = function()
        vim.o.background = "dark"
        vim.cmd.colorscheme("gruvbox")
        require("config.appearance").apply_transparency()
      end,
    },
  }
end

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = true,
      integrations = {
        telescope = true,
        which_key = true,
        dap = true,
      },
    },
    config = function()
      vim.cmd.colorscheme("catppuccin-mocha")
      require("config.appearance").apply_transparency()
    end,
  },
}
