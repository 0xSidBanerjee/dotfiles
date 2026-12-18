local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohls<cr>", { desc = "Clear search highlight", silent = true })

-- Quick save / quit
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

local function go_package_dir()
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" then
    return vim.fn.getcwd()
  end
  return vim.fn.fnamemodify(file, ":h")
end

map("n", "<leader>gr", function()
  local dir = go_package_dir()
  local file = vim.api.nvim_buf_get_name(0)
  if file:match("%.go$") then
    vim.cmd("split | terminal go run " .. vim.fn.shellescape(file))
  else
    vim.cmd("split | terminal cd " .. vim.fn.shellescape(dir) .. " && go run .")
  end
  vim.cmd("startinsert")
end, { desc = "Go run file" })

map("n", "<leader>gt", function()
  local dir = go_package_dir()
  vim.cmd("split | terminal cd " .. vim.fn.shellescape(dir) .. " && go test -v ./...")
  vim.cmd("startinsert")
end, { desc = "Go test package" })

map("n", "<leader>gb", function()
  local dir = go_package_dir()
  vim.cmd("split | terminal cd " .. vim.fn.shellescape(dir) .. " && go build -o /tmp/go-learn-build .")
  vim.cmd("startinsert")
end, { desc = "Go build package" })

local c = require("config.c")

map("n", "<leader>cr", c.run_terminal, { desc = "C run (gcc)" })
map("n", "<leader>cb", c.build_terminal, { desc = "C build (gcc)" })
