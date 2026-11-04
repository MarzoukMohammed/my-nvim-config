local ok, jdtls = pcall(require, "jdtls")
if not ok then
	vim.notify("nvim-jdtls not found", vim.log.levels.WARN)
	print("jdtls not found")
	print(vim.fn.stdpath("data"))
	return
end

local config = {
	cmd = { vim.fn.stdpath("data") .. "/mason/bin/jdtls" },
	root_dir = vim.fs.dirname(vim.fs.find({ "pom.xml", "build.gradle", ".git" }, { upward = true })[1]),
}
jdtls.start_or_attach(config)
