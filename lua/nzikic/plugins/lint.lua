local M = {
  'mfussenegger/nvim-lint',
  opts = {
    events = { 'BufWritePost', 'BufReadPost', 'InsertLeave' },
    linters_by_ft = {
      bash = { 'shellcheck' },
      c = { 'clangtidy' },
      cmake = { 'cmake_lint' },
      cpp = { 'clangtidy' },
      go = { 'revive' },
      lua = { 'luacheck' },
      sh = { 'shellcheck' },
    },
  },
  config = function (_, opts)
    local lint = require 'lint'
    lint.linters_by_ft = opts.linters_by_ft

    vim.api.nvim_create_autocmd('BufWritePost', {
      group = vim.api.nvim_create_augroup('nvim-lint', { clear = true }),
      callback = function ()
        lint.try_lint()
      end,
    })
  end,
}

return M
