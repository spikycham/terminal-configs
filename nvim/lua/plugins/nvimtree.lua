return {
    -- mini
    {
        "nvim-mini/mini.nvim",
        version = false,
        lazy = true,
        config = function()
            require("mini.icons").setup({})
            require("mini.icons").mock_nvim_web_devicons()
        end,
    },

    -- nvim tree
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = {
            -- "nvim-tree/nvim-web-devicons",
            "nvim-mini/mini.nvim",
            "christoomey/vim-tmux-navigator",
        },
        cmd = { "NvimTreeToggle", "NvimTreeFocus" },
        keys = {
            { "<leader>f", "<cmd>NvimTreeToggle<CR>", desc = "toggle file tree" },
        },
        opts = {
            view = {
                -- side = "right",
                side = "left",
            },
            filters = {
                git_ignored = false,
            },
            renderer = {
                icons = {
                    glyphs = {
                        folder = {
                            arrow_closed = "+",
                            arrow_open = "-",
                        },
                    },
                    -- web_devicons = {
                    --     file = {
                    --         enable = false,
                    --         color = false,
                    --     },
                    -- },
                },
            },
        },
        config = function(_, opts)
            require("nvim-tree").setup(opts)
            local nvim_tree_dir_color = "#000000"
            -- local nvim_tree_dir_color = "#cccccc"

            local function set_folder_hl()
                local hl_opts = { fg = nvim_tree_dir_color, bold = false }
                vim.api.nvim_set_hl(0, "NvimTreeFolderName", hl_opts)
                vim.api.nvim_set_hl(0, "NvimTreeOpenedFolderName", hl_opts)
                vim.api.nvim_set_hl(0, "NvimTreeEmptyFolderName", hl_opts)
            end

            set_folder_hl()
            vim.api.nvim_create_autocmd("ColorScheme", {
                group = vim.api.nvim_create_augroup("CustomNvimTreeFolderHl", { clear = true }),
                callback = set_folder_hl,
            })
        end,
    },

    -- buffer line
    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
            "nvim-mini/mini.nvim",
        },
        event = "BufAdd",
        config = function()
            require("bufferline").setup({
                options = {
                    mode = "buffers",
                    diagnostics = "nvim_lsp",
                    diagnostics_indicator = function(count, level)
                        -- local icon = level:match("error") and "err" or "war"
                        -- return "" .. icon .. count
                        return "" .. count
                    end,
                    show_buffer_close_icons = true,
                    show_close_icon = true,
                    separator_style = "thin",
                    buffer_close_icon = "󰅖",
                },
            })
            vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", { desc = "next buffer" })
            vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", { desc = "prev buffer" })
        end,
    },
}
