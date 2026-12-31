-- Parsers to install (already installed ones are skipped)
require("nvim-treesitter").install({
    "python",
    "javascript",
    "typescript",
    "nix",
    "bash",
    "json",
})

-- Turn on highlighting and indentation for any file that has a parser
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
    callback = function(args)
        if not pcall(vim.treesitter.start, args.buf) then
            return
        end
        local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
        if lang and vim.treesitter.query.get(lang, "indents") then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})
