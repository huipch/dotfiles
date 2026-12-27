-- Requires the `tree-sitter` CLI on PATH for parser compilation.
-- Homebrew's `tree-sitter` formula only ships the C library, not the CLI.
-- Install the CLI separately, e.g.: `npm install -g tree-sitter-cli`
return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = function() require('nvim-treesitter').update() end,
    config = function()
      require('nvim-treesitter').setup {
        install_dir = vim.fn.stdpath 'data' .. '/site',
      }

      local ensure_installed = {
        'bash',
        'c',
        'cpp',
        'css',
        'diff',
        'dockerfile',
        'go',
        'gomod',
        'gowork',
        'gosum',
        'git_config',
        'gitcommit',
        'git_rebase',
        'gitignore',
        'gitattributes',
        'java',
        'javascript',
        'json',
        'html',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'ninja',
        'python',
        'rst',
        'rust',
        'query',
        'sql',
        'tsx',
        'typescript',
        'vim',
        'vimdoc',
        'yaml',
      }

      require('nvim-treesitter').install(ensure_installed)

      local filetypes = vim.iter(ensure_installed)
        :map(function(lang) return vim.treesitter.language.get_filetypes(lang) end)
        :flatten()
        :totable()

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('user-treesitter', { clear = true }),
        pattern = filetypes,
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
}
