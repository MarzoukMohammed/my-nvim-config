-- NOTE: THIS WILL BE MY OWN KEY BINDS

-- vim.keymap.set("n", "<leader>e", vim.cmd.Ex, { desc = "open file [E]xplorer." })
vim.keymap.set("n", "<leader>e", ":Neotree<CR>", { desc = "open file [E]xplorer." })
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "gC", "<gc>")

--- this to close what you openned

-- this for moving in v mode
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- stay in the middel when searching
vim.keymap.set("n", "n", "nzz")
vim.keymap.set("n", "N", "Nzz")
vim.keymap.set("n", "J", "mzJ`z")

-- past without loosing the old yanked
vim.keymap.set("x", "<leader>p", '"_dP')

vim.keymap.set("i", "jj", "<Esc>")
-- vim.keymap.set("i", "(", "()<Left>")
-- vim.keymap.set("i", "{", "{}<Left>")
-- vim.keymap.set("i", "[", "[]<Left>")

-- vim.keymap.set("i", ")", function()
-- 	local col, line = vim.fn.col("."), vim.fn.getline(".")
-- 	if line:sub(col, col) == ")" then
-- 		return "<Right>"
-- 	else
-- 		return ")"
-- 	end
-- end, { expr = true })
--
-- vim.keymap.set("i", "}", function()
-- 	local col, line = vim.fn.col("."), vim.fn.getline(".")
-- 	if line:sub(col, col) == "}" then
-- 		return "<Right>"
-- 	else
-- 		return "}"
-- 	end
-- end, { expr = true })
--
-- vim.keymap.set("i", "]", function()
-- 	local col, line = vim.fn.col("."), vim.fn.getline(".")
-- 	if line:sub(col, col) == "]" then
-- 		return "<Right>"
-- 	else
-- 		return "]"
-- 	end
-- end, { expr = true })
--
-- vim.keymap.set("i", "'", function()
-- 	local col = vim.fn.col(".")
-- 	local line = vim.fn.getline(".")
-- 	if line:sub(col, col) == "'" then
-- 		return "<Right>"
-- 	else
-- 		return "''<Left>"
-- 	end
-- end, { expr = true })
--
-- vim.keymap.set("i", "`", function()
-- 	local col = vim.fn.col(".")
-- 	local line = vim.fn.getline(".")
-- 	if line:sub(col, col) == "`" then
-- 		return "<Right>"
-- 	else
-- 		return "``<Left>"
-- 	end
-- end, { expr = true })
--
-- vim.keymap.set("i", '"', function()
-- 	local col = vim.fn.col(".")
-- 	local line = vim.fn.getline(".")
-- 	if line:sub(col, col) == '"' then
-- 		return "<Right>"
-- 	else
-- 		return '""<Left>'
-- 	end
-- end, { expr = true })

-- replace in all file the that the ""cursor is in.
vim.keymap.set(
	"n",
	"<leader>r",
	":%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>",
	{ desc = "Replace all instances in current buffer" }
)

local function useCtrlT()
	print("use gt and gT")
end
vim.keymap.set("n", "<leader>j", useCtrlT)
vim.keymap.set("n", "<leader>l", useCtrlT)
vim.keymap.set("n", "<C-t>", ":tabnew<CR>:Ex<CR>", { desc = "Make new tab" })
vim.keymap.set("n", "<leader>w", ":tabclose<CR>", { desc = "Close current tab" })

vim.cmd.colorscheme("tokyonight-night") -- setting the default theme
vim.api.nvim_create_autocmd("FileType", {
	pattern = "php",
	callback = function()
		vim.bo.commentstring = "// %s"
	end,
})
