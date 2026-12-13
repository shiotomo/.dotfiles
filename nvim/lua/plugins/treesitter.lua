return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local ts = require("nvim-treesitter")

		-- 各言語のパーサー自動インストール
		ts.install({
			"astro",
			"css",
			"dockerfile",
			"git_rebase",
			"gitcommit",
			"gitignore",
			"go",
			"gomod",
			"gosum",
			"gowork",
			"hcl",
			"java",
			"javascript",
			"json",
			"json5",
			"jsonnet",
			"kotlin",
			"lua",
			"markdown",
			"markdown_inline",
			"mermaid",
			"prisma", -- 必要であればPrismaなどもここに追加できます
			"python",
			"rust",
			"svelte",
			"terraform",
			"tsx",
			"typescript",
			"vim",
			"vimdoc",
		})

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true }),
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if lang and args.match ~= "noice" and args.match ~= "notify"
					and vim.treesitter.language.add(lang) then
					vim.treesitter.start(args.buf, lang)
				end
			end,
		})
	end,
}
