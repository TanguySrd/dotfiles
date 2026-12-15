return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main", -- "master" is frozen and does not support Neovim 0.12+
    lazy = false, -- the main branch does not support lazy-loading
    build = ":TSUpdate",
    dependencies = {
        {
            "windwp/nvim-ts-autotag",
            config = function()
                require("nvim-ts-autotag").setup()
            end,
        },
    },
    config = function()
        local parsers = {
            "java",
            "scala",
            "json",
            "javascript",
            "typescript",
            "tsx",
            "yaml",
            "html",
            "css",
            "scss",
            "prisma",
            "markdown",
            "markdown_inline",
            "svelte",
            "graphql",
            "sql",
            "bash",
            "lua",
            "vim",
            "dockerfile",
            "gitignore",
            "query",
            "vimdoc",
            "c",
        }

        -- install missing parsers (no-op for those already installed; needs the tree-sitter CLI)
        require("nvim-treesitter").install(parsers)

        -- use bash parser for zsh files
        vim.treesitter.language.register("bash", "zsh")

        -- highlighting and indentation are no longer enabled by setup(): start them per buffer
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("tunis_treesitter", { clear = true }),
            callback = function(args)
                local lang = vim.treesitter.language.get_lang(args.match)
                if not lang or not pcall(vim.treesitter.start, args.buf, lang) then
                    return
                end
                if vim.treesitter.query.get(lang, "indents") then
                    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
