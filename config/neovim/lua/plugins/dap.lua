return {
  {
    "mfussenegger/nvim-dap",
    lazy = true,
    dependencies = {
      "nvim-neotest/nvim-nio",
      "rcarriga/nvim-dap-ui",
      "theHamsta/nvim-dap-virtual-text",
      "leoluz/nvim-dap-go",
    },
    keys = {
      {
        "<F5>",
        function()
          if vim.bo.filetype == "c" then
            local c = require("config.c")
            if c.compile_for_debug() then
              require("dap").continue()
            end
          else
            require("dap").continue()
          end
        end,
        desc = "Debug continue",
      },
      { "<F10>", function() require("dap").step_over() end, desc = "Debug step over" },
      { "<F11>", function() require("dap").step_into() end, desc = "Debug step into" },
      { "<F12>", function() require("dap").step_out() end, desc = "Debug step out" },
      { "<F9>", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
      {
        "<leader>dc",
        function()
          if vim.bo.filetype == "c" then
            local c = require("config.c")
            if c.compile_for_debug() then
              require("dap").continue()
            end
          else
            require("dap").continue()
          end
        end,
        desc = "Debug continue",
      },
      { "<leader>du", function() require("dapui").toggle() end, desc = "Debug UI" },
    },
    config = function()
      local dap = require("dap")
      local c = require("config.c")
      require("dapui").setup()
      require("nvim-dap-virtual-text").setup()
      require("dap-go").setup()

      local function codelldb_path()
        local ok, registry = pcall(require, "mason-registry")
        if not ok then
          return nil
        end
        local pkg = registry.get_package("codelldb")
        if not pkg:is_installed() then
          return nil
        end
        return pkg:get_install_path() .. "/extension/adapter/codelldb"
      end

      local adapter = codelldb_path()
      if adapter then
        dap.adapters.codelldb = {
          type = "server",
          port = "${port}",
          executable = {
            command = adapter,
            args = { "--port", "${port}" },
          },
        }

        local c_launch = {
          name = "Launch (gcc, same dir as .c)",
          type = "codelldb",
          request = "launch",
          program = c.dap_program,
          cwd = c.dap_cwd,
          stopOnEntry = false,
        }
        dap.configurations.c = { c_launch }
        dap.configurations.cpp = { vim.tbl_extend("force", {}, c_launch, { name = "Launch C++ (gcc binary)" }) }
      end

      local dapui = require("dapui")
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open({})
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close({})
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close({})
      end
    end,
  },
}
