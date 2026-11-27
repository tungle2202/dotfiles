return {
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")

      -- Khai báo gdb là một "adapter"
      dap.adapters.gdb = {
        type = "executable",
        command = "gdb",
        args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
      }

      local gdb_configs = {
        {
          name = "GDB: Launch",
          type = "gdb",
          request = "launch",
          program = function()
            return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
          end,
          cwd = "${workspaceFolder}",
          stopAtBeginningOfMainSubprogram = false,
        },
        {
          name = "GDB: Launch (with parameters)",
          type = "gdb",
          request = "launch",
          program = function()
            return vim.fn.input("Executable: ", vim.fn.getcwd() .. "/", "file")
          end,
          args = function()
            return vim.split(vim.fn.input("Args: "), " ", { trimempty = true })
          end,
          cwd = "${workspaceFolder}",
        },
      }

      -- Thêm vào (không ghi đè cấu hình codelldb của LazyVim nếu có)
      for _, lang in ipairs({ "c", "cpp", "rust" }) do
        dap.configurations[lang] = dap.configurations[lang] or {}
        vim.list_extend(dap.configurations[lang], gdb_configs)
      end
    end,
  },
}
