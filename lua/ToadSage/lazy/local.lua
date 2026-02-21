local local_plugins = {

    {
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = function()
            local harpoon = require("harpoon")

            -- Initialize harpoon
            harpoon:setup()

            -- Keymaps to add current file to harpoon
            vim.keymap.set("n", "<leader>A", function()
                harpoon:list():prepend()
            end, { desc = "Harpoon: Prepend current file" })

            vim.keymap.set("n", "<leader>a", function()
                harpoon:list():add()
            end, { desc = "Harpoon: Add current file" })

            -- Toggle the harpoon quick menu
            vim.keymap.set("n", "<C-e>", function()
                harpoon.ui:toggle_quick_menu(harpoon:list())
            end, { desc = "Harpoon: Toggle quick menu" })

            -- Keymaps to select specific harpoon files
            vim.keymap.set("n", "<C-h>", function()
                harpoon:list():select(1)
            end, { desc = "Harpoon: Select slot 1" })

            vim.keymap.set("n", "<C-t>", function()
                harpoon:list():select(2)
            end, { desc = "Harpoon: Select slot 2" })

            vim.keymap.set("n", "<C-n>", function()
                harpoon:list():select(3)
            end, { desc = "Harpoon: Select slot 3" })

            vim.keymap.set("n", "<C-s>", function()
                harpoon:list():select(4)
            end, { desc = "Harpoon: Select slot 4" })

            -- Keymaps to replace files in harpoon list
            vim.keymap.set("n", "<leader><C-h>", function()
                harpoon:list():replace_at(1)
            end, { desc = "Harpoon: Replace slot 1" })

            vim.keymap.set("n", "<leader><C-t>", function()
                harpoon:list():replace_at(2)
            end, { desc = "Harpoon: Replace slot 2" })

            vim.keymap.set("n", "<leader><C-n>", function()
                harpoon:list():replace_at(3)
            end, { desc = "Harpoon: Replace slot 3" })

            vim.keymap.set("n", "<leader><C-s>", function()
                harpoon:list():replace_at(4)
            end, { desc = "Harpoon: Replace slot 4" })
        end,
    },

    {
        "sphamba/smear-cursor.nvim",
        opts = {
            smear_between_buffers = true,
            smear_between_neighbor_lines = true,
            scroll_buffer_space = true,
            stiffness = 0.8,
            trailing_stiffness = 0.2,
            trailing_exponent = 5,
            damping = 0.6,
            gradient_exponent = 0,
            --
            -- cursor_color = "#ff4000",
            -- particles_enabled = true,
            -- stiffness = 0.5,
            -- trailing_stiffness = 0.2,
            -- trailing_exponent = 5,
            -- damping = 0.6,
            -- gradient_exponent = 0,
            -- gamma = 1,
            -- never_draw_over_target = true, -- if you want to actually see under the cursor
            -- hide_target_hack = true,       -- same
            -- particle_spread = 1,
            -- particles_per_second = 300,
            -- particles_per_length = 80,
            -- particle_max_lifetime = 800,
            -- particle_max_initial_velocity = 20,
            -- particle_velocity_from_cursor = 0.5,
            -- particle_damping = 0.15,
            -- particle_gravity = -50,
            -- min_distance_emit_particles = 0,
        },
    },
}

-- ============================================================
-- 💤 Optional / Experimental Plugins (commented out)
-- ============================================================

-- local disabled_plugins = {

-- 	-- 🗂️ Oil.nvim (File Explorer)
-- 	{
-- 		"stevearc/oil.nvim",
-- 		enabled = false,
-- 		---@module 'oil'
-- 		---@type oil.SetupOpts
-- 		opts = {},
-- 		dependencies = {
-- 			{ "echasnovski/mini.icons", opts = {} },
-- 		},
-- 	},

-- {
-- 	"ThePrimeagen/vim-apm",
-- 	config = function() end,
-- },
--
-- {
-- 	"ThePrimeagen/vim-with-me",
-- 	config = function() end,
-- },
--

-- 	-- ✨ Smear Cursor (smooth cursor trail effect)
-- {
-- 	"sphamba/smear-cursor.nvim",
-- 	opts = {
-- 		smear_between_buffers = true,
-- 		smear_between_neighbor_lines = true,
-- 		scroll_buffer_space = true,
-- 		legacy_computing_symbols_support = false,
-- 		smear_insert_mode = true,
--
--        cursor_color = "#ff4000",
--        particles_enabled = true,
--        particle_max_num = 200,
--        stiffness = 0.5,
--        trailing_stiffness = 0.2,
--        trailing_exponent = 5,
--        damping = 0.6,
--        gradient_exponent = 0,
--
-- 	},
-- },
-- }

return local_plugins
