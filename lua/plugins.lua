require("lazy").setup({
    -- treesitter for proper syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter", build = ":TSUpdate"
    },

    -- language server support
    {
        "neovim/nvim-lspconfig"
    },

    -- fuzzy finder
    {
        "nvim-telescope/telescope.nvim", 
        dependencies = {
            "nvim-lua/plenary.nvim"
        }
    },
    
    -- file exploreer tree thingamabob
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = "nvim-tree/nvim-web-devicons",
        config = function()
            require("nvim-tree").setup({
                sort_by = "name",
                view = { width = 30 },
                renderer = { group_empty = true },
            })
        end,
    },

    -- theme
    {
        "folke/tokyonight.nvim",
        config = function()
            vim.cmd[[colorscheme tokyonight]]
            vim.o.background = "dark"  -- optional, makes colorscheme dark mode
        end,
    },

    -- line at the bottom
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("lualine").setup({
                options = {
                    theme = "tokyonight",  -- or "catppuccin", whatever theme you picked
                    section_separators = { left = "", right = "" },
                    component_separators = { left = "", right = "" },
                    icons_enabled = true,
                },
                sections = {
                    lualine_a = {"mode"},
                    lualine_b = {"branch"},
                    lualine_c = {"filename"},
                    lualine_x = {"encoding", "fileformat", "filetype"},
                    lualine_y = {"progress"},
                    lualine_z = {"location"},
                },
            })
        end,
    },

    -- autopairs because of course this has to be a plugin
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = true,
    },

    -- masonnnnnuhhhhh i think ts is for servers
    {
        "williamboman/mason.nvim",
        build = ":MasonUpdate",
        config = function()
            require("mason").setup()
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        config = function()
            require("mason-lspconfig").setup()
        end,
    },

    -- auto completion heck yeah
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",  -- LSP source
            "hrsh7th/cmp-buffer",    -- buffer words
            "hrsh7th/cmp-path",      -- file paths
            "hrsh7th/cmp-cmdline",   -- command line completion
            "L3MON4D3/LuaSnip",      -- snippet engine
            "saadparwaiz1/cmp_luasnip" -- snippet completion
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-d>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<CR>"] = cmp.mapping.confirm({ select = true }),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "buffer" },
                    { name = "path" },
                }),
            })
        end
    },
})

