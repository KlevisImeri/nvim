return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "TSUpdate",
      callback = function()
        require("nvim-treesitter.parsers").lean = {
          install_info = {
            url = "https://github.com/Julian/tree-sitter-lean",
            queries = "queries",
          },
        }
      end,
    })

    vim.filetype.add { extension = { lean = "lean" } }

    require("nvim-treesitter").setup {}

    require("nvim-treesitter").install {
      "bash", "c", "cpp", "c_sharp", "css", "html", "java", "javascript", "json",
      "jinja", "jinja_inline", "kotlin", "lean", "lua", "markdown", "toml", "tsx",
      "typescript", "vim", "vimdoc", "go", "rust", "svelte", "tera", "vue",
    }

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        local ok, parser = pcall(vim.treesitter.get_parser, args.buf)
        if ok and parser then
          pcall(vim.treesitter.start)
        end
      end,
    })
  end,
}
