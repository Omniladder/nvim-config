-- variables
local telescope = require('telescope.builtin')
local map = vim.keymap.set;
local harpoon = require("harpoon")

-- Set Leader Key

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Default Nvim Keybindings
    map("n", "<leader>tt", ":tabnew<CR>", {noremap = true, silent = true})
    map("n", "<leader>ew", "<cmd>set wrap!<CR>", {
        noremap = true,
        silent = true,
        desc = "Toggle line wrapping",
    })
    map("n", "<leader>et", function()
        vim.notify(vim.fn.expand("%:p"))
    end, { desc = "Show current file path" })
    map("n", "<leader>ey", function()
        vim.fn.setreg("+", vim.fn.expand("%:p"))
        vim.notify("Copied current file path")
    end, { desc = "Yank current file path" })
    map("n", "<leader>ec", "<cmd>set cursorline!<CR>", {
        noremap = true,
        silent = true,
        desc = "Toggle cursorline",
    })

    -- Moving tabs
    map("n", "<leader><Left>", ":tabprev<CR>", {noremap = true, silent = true})
    map("n", "<leader><Right>", ":tabnext<CR>", {noremap = true, silent = true})

    -- Move between splits in terminal mode
    map("t", "<C-h>", [[<C-\><C-n><C-w>h]])
    map("t", "<C-j>", [[<C-\><C-n><C-w>j]])
    map("t", "<C-k>", [[<C-\><C-n><C-w>k]])
    map("t", "<C-l>", [[<C-\><C-n><C-w>l]])

    -- Use tmux navigation in normal mode
    vim.g.tmux_navigator_no_mappings = 1
    vim.keymap.set("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>")
    vim.keymap.set("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>")
    vim.keymap.set("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>")
    vim.keymap.set("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>")

    -- Folding
    vim.api.nvim_set_keymap('n', '<leader>z', 'za', { noremap = true, silent = true, desc = 'Close fold' })

    -- Resize splits
    map("n", "<C-Up>", ":resize +2<CR>")
    map("n", "<C-Down>", ":resize -2<CR>")
    map("n", "<C-Left>", ":vertical resize -2<CR>")
    map("n", "<C-Right>", ":vertical resize +2<CR>")

-- Telescope/Search Keybindings

map('n', '<leader>ff', require('search').open, { desc = 'Telescope find files' })
map('n', '<leader>fy', telescope.find_files, { desc = 'Telescope find files' })
map('n', '<leader>fg', telescope.live_grep, { desc = 'Telescope live grep' })
map('n', '<leader>fb', telescope.buffers, { desc = 'Telescope buffers' })
map('n', '<leader>fh', telescope.help_tags, { desc = 'Telescope help tags' })

-- Themery
map('n', '<leader>1', ":Themery<CR>",{ desc = 'Open Themery Menu' })

-- Mason / LSP
map('n', '<leader>`', ":Mason<CR>", { desc = "Opens Mason GUI"})
map('n', '<leader>gD', "<cmd>lua vim.lsp.buf.declaration()<CR>", { desc = "Goes to declaration " })
map('n', '<leader>gd', "<cmd>lua vim.lsp.buf.definition()<CR>", { desc = "Goes to definition " })
map('n', '<leader>gt', "<cmd>lua vim.lsp.buf.type_definition()<CR>", { desc = "Goes to type definition" })
map('n', '<leader>k', "<cmd>lua vim.lsp.buf.hover()<CR>", { desc = "Describes Term" })
map('n', '<leader>d', "<cmd>lua vim.diagnostic.open_float()<CR>", { desc = "Shows Error" })
map('n', ']d', vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map('n', '[d', vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map('n', '<leader>q', vim.diagnostic.setloclist, { desc = "List diagnostics" })
map("n", "<leader>gi", "<cmd>lua vim.lsp.buf.implementation()<CR>", {desc = "Goes to implementation"})
map("n", "<leader>gr", "<cmd>lua vim.lsp.buf.references()<CR>", {desc = "Goes to references"})

-- Neotree Keymaps
map('n', '<leader>ce', ':Neotree filesystem reveal left<CR>', {desc = "Opens Neo Tree"})
map('n', '<leader>cc', ":Neotree close<CR>", {desc = "Closes Neo Tree"})

-- Prettier
map('n', '<leader>pp', ":Prettier<CR>", {desc = "Runs Prettier"})

-- Bufferline

map("n", "<Tab>", ":tabnext<CR>", { desc = "Next tab" })
map("n", "<S-Tab>", ":tabprevious<CR>", { desc = "Previous tab" })


-- Harpoon
map("n", "<leader>a", function() harpoon:list():add() end, {desc = "Add page to harpoon list"});
map("n", "<leader>h<up>", function() harpoon:list():next() end, {desc = "Go to next harpoon pin"});
map("n", "<leader>h<down>", function() harpoon:list():prev() end ,{desc = "Go to previous harpoon pin"});
map("n", "<leader>hh", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, {desc = "Open Harpoon GUI"})

-- Toggle Term
map("n", "<leader>Th", ":ToggleTerm direction=horizontal<CR>", { desc = "Horizontal Terminal" })
map("n", "<leader>Tv", ":ToggleTerm size=50 direction=vertical<CR>", { desc = "Vertical Terminal" })
map("n", "<leader>Tf", ":ToggleTerm direction=float<CR>", { desc = "Floating Terminal" })
map("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })



-- Persistence
map("n", "<leader>sl", ":lua require('persistence').load()<CR>", { noremap = true, silent = true })
map("n", "<leader>sd", ":lua require('persistence').stop()<CR>", { noremap = true, silent = true }) 
map("n", "<leader>ss", ":lua require('persistence').save()<CR>", { noremap = true, silent = true })

-- Config reload
local config_dir = vim.fn.stdpath("config")

-- Re-source the current config file, or the whole config if not in one.
local function source_config()
    local file = vim.fn.expand("%:p")
    if file:find(config_dir, 1, true) == 1 and file:match("%.lua$") then
        vim.cmd("source " .. vim.fn.fnameescape(file))
        vim.notify("Sourced " .. vim.fn.expand("%:t"))
    else
        vim.cmd("source " .. vim.fn.fnameescape(vim.env.MYVIMRC or vim.fn.stdpath("config") .. "/init.lua"))
        vim.notify("Sourced init.lua")
    end
end

map("n", "<leader>so", source_config, { desc = "Source current config file (or init.lua)" })

-- Auto-source config files on save
vim.api.nvim_create_autocmd("BufWritePost", {
    group = vim.api.nvim_create_augroup("UserAutoSourceConfig", { clear = true }),
    pattern = { config_dir .. "/*.lua", config_dir .. "/lua/**/*.lua" },
    callback = function(args)
        vim.cmd("source " .. vim.fn.fnameescape(args.file))
        vim.notify("Auto-sourced " .. vim.fn.fnamemodify(args.file, ":t"))
    end,
})
