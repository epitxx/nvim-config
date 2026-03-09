vim.keymap.set("n", "<leader>e", "<Cmd>Explore<CR>")

vim.keymap.set("n", "<leader><leader>s", ":source $MYVIMRC<CR>")
vim.keymap.set("n", "<leader><leader>x", ":source %<CR>")
vim.keymap.set("n", "<leader>x", ":.lua<CR>")
vim.keymap.set("v", "<leader>x", ":lua<CR>")

vim.keymap.set("x", "<leader>p", "\"_dP")
vim.keymap.set("n", "vil", "^v$h")

vim.keymap.set("n", "gp", "`[v`]")
vim.keymap.set("i", "jk", "<esc>", { noremap = true })
vim.keymap.set("i", "<C-h>", "<left>", { noremap = true })
vim.keymap.set("i", "<C-j>", "<down>", { noremap = true })
vim.keymap.set("i", "<C-k>", "<up>", { noremap = true })
vim.keymap.set("i", "<C-l>", "<right>", { noremap = true })
vim.keymap.set("i", "<C-u>", "<CR>", { noremap = true })
vim.keymap.set("i", "<C-o>", "<backspace>", { noremap = true })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
-- vim.keymap.set("i"y "\"", "\"\"<left>")
-- vim.keymap.set("i", "\'", "\'\'<left>")
-- vim.keymap.set("i", "(", "()<left>")
-- vim.keymap.set("i", "[", "[]<left>")
-- vim.keymap.set("i", "{", "{}<left>")


local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>fd', builtin.diagnostics, { desc = 'Telescope diagnostics' })
vim.keymap.set('n', '<leader>fc', function()
	builtin.find_files { cwd = vim.fn.stdpath("config") }
end)
