vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'typescript', 'typescriptreact', 'tsx' },
  callback = function()
    vim.treesitter.start()
  end,
})
