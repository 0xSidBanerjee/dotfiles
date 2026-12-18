--- Theme profile: Catppuccin Mocha everywhere (Mac + Linux).
--- Override anytime: export NVIM_THEME=catppuccin|gruvbox
local M = {}

local function resolve()
  local override = vim.env.NVIM_THEME
  if override and override ~= "" then
    return override:lower()
  end
  return "catppuccin"
end

M.profile = resolve()

if M.profile == "gruvbox" then
  M.colorscheme = "gruvbox"
  M.lazy_colorscheme = { "gruvbox" }
else
  M.profile = "catppuccin"
  M.colorscheme = "catppuccin-mocha"
  M.lazy_colorscheme = { "catppuccin-mocha" }
end

return M
