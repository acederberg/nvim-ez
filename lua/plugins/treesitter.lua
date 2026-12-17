return {
  "nvim-treesitter/nvim-treesitter",
  dependencies = {
    { "nvim-treesitter/nvim-treesitter-textobjects" },
  },
  run = ":TSUpdate",
  config = function()
    local treeSitter = require("nvim-treesitter")
    treeSitter.install({
      "bash",
      "c",
      "comment",
      "cpp",
      "css",
      "dot",
      "embedded_template",
      "go",
      "hcl",
      "html",
      "javascript",
      "jinja",
      "jinja_inline",
      "jsdoc",
      "json",
      "jsx",
      "lua",
      "markdown",
      "markdown_inline",
      "mermaid",
      "python",
      "query",
      "scss",
      "toml",
      "tsx",
      "typescript",
      "vim",
      "yaml",
    })

    -- NOTE(acederberg): I used to configure playground here, but this is now
    --                   built into neovim. It appears that the rest of these
    --                   options are now obsolete.
    --   ,
    --   embedded_template = { enable = true },
    --   highlight = {
    --     enable = true,
    --   },
    --   indent = { enable = true },
    --   textobjects = {
    --     select = {
    --       enable = true,
    --       lookahead = true,
    --     },
    --   },
    --   query_linter = {
    --     enable = true,
    --   },
  end,
}
