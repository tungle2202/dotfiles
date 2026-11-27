return {
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = function()
                require("catppuccin").load()
            end,

            defaults = {
                autocmds = true,
                keymaps = true,

            },
            -- Icon cho nvim-dap (màu định nghĩa trong lua/plugins/ui.lua)
            icons = {
                dap = {
                    Breakpoint          = { "● ", "DapBreakpoint" },
                    BreakpointCondition = { "◆ ", "DapBreakpointCondition" },
                    BreakpointRejected  = { "○ ", "DapBreakpointRejected" },
                    LogPoint            = { "◉ ", "DapLogPoint" },
                },
            },
            news = {
                lazyvim = false,
                neovim = false,
            },
        }
    }
}
