return function()
	local file = vim.fn.expand("%")
	local ext = vim.fn.expand("%:e")
	local cmd

	if ext == "py" then
		cmd = "python3 " .. file
	elseif ext == "cpp" then
		cmd = "g++ " .. file .. " -o output && ./output"
	elseif ext == "c" then
		cmd = "gcc " .. file .. " -o output && ./output"
	elseif ext == "java" then
		cmd = "java " .. file
	else
		print("Unsupported file type > " .. ext)
		return
	end

	vim.cmd("15split")
	vim.cmd("terminal " .. cmd)

	-- press q to close the terminal window
	vim.keymap.set("n", "a", "<cmd>bd!<CR>", { buffer = true, silent = true })
end
