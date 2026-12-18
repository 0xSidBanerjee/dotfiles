--- Let the terminal (Ghostty) handle opacity/blur; Neovim uses a clear background.
local M = {}

function M.apply_transparency()
  local groups = {
    "Normal",
    "NormalNC",
    "NormalFloat",
    "SignColumn",
    "LineNr",
    "FoldColumn",
    "EndOfBuffer",
    "CursorLine",
    "CursorLineNr",
    "ColorColumn",
    "StatusLine",
    "StatusLineNC",
    "TabLine",
    "TabLineFill",
    "TabLineSel",
    "WinSeparator",
  }

  for _, name in ipairs(groups) do
    vim.api.nvim_set_hl(0, name, { bg = "none" })
  end

  vim.opt.pumblend = 10
  vim.opt.winblend = 10
end

function M.setup_autocmds()
  vim.api.nvim_create_augroup("UserAppearance", { clear = true })
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = "UserAppearance",
    callback = M.apply_transparency,
  })
end

return M
