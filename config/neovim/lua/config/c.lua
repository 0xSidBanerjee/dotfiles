local M = {}

---@return string|nil bufnr
function M.current_c_file()
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" or not file:match("%.c$") then
    return nil
  end
  return file
end

--- Binary path: same directory as source, name matches stem + `.out`.
---@param file string
function M.out_path(file)
  return vim.fn.fnamemodify(file, ":r") .. ".out"
end

---@param file string
---@param extra string[]|nil extra gcc args (e.g. "-g" for debug)
---@return boolean ok
---@return string|nil outpath
function M.gcc_compile(file, extra)
  extra = extra or {}
  local out = M.out_path(file)
  local cmd = { "gcc", "-Wall", "-Wextra", "-std=c11" }
  vim.list_extend(cmd, extra)
  vim.list_extend(cmd, { file, "-o", out })
  local out_msg = vim.fn.system(cmd)
  if vim.v.shell_error ~= 0 then
    vim.notify("gcc failed:\n" .. out_msg, vim.log.levels.ERROR)
    return false, nil
  end
  return true, out
end

function M.open_terminal(cmd)
  vim.cmd("split | terminal " .. cmd)
  vim.cmd("startinsert")
end

function M.run_terminal()
  local file = M.current_c_file()
  if not file then
    vim.notify("Open a .c file first", vim.log.levels.WARN)
    return
  end
  local out = M.out_path(file)
  local line = string.format(
    "gcc -Wall -Wextra -std=c11 -g %s -o %s && %s",
    vim.fn.shellescape(file),
    vim.fn.shellescape(out),
    vim.fn.shellescape(out)
  )
  M.open_terminal(line)
end

function M.build_terminal()
  local file = M.current_c_file()
  if not file then
    vim.notify("Open a .c file first", vim.log.levels.WARN)
    return
  end
  local out = M.out_path(file)
  local line = string.format(
    "gcc -Wall -Wextra -std=c11 -g %s -o %s",
    vim.fn.shellescape(file),
    vim.fn.shellescape(out)
  )
  M.open_terminal(line)
end

function M.compile_for_debug()
  local file = M.current_c_file()
  if not file then
    vim.notify("Open a .c file first", vim.log.levels.WARN)
    return false
  end
  return M.gcc_compile(file, { "-g" })
end

function M.dap_program()
  local file = M.current_c_file()
  if file then
    return M.out_path(file)
  end
  return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/a.out", "file")
end

function M.dap_cwd()
  local file = M.current_c_file()
  if file and file ~= "" then
    return vim.fn.fnamemodify(file, ":h")
  end
  return vim.fn.getcwd()
end

return M
