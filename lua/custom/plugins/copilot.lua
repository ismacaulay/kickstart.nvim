-- GitHub Copilot for inline completions
return {
  'github/copilot.vim',
  event = 'InsertEnter',
  config = function()
    -- Disable by default for all filetypes
    vim.g.copilot_filetypes = {
      ['*'] = false,
      -- Enable for specific languages
      typescript = true,
      typescriptreact = true,
      javascript = true,
      javascriptreact = true,
      python = true,
    }

    vim.keymap.set('i', '<C-J>', 'copilot#Accept("\\<CR>")', { expr = true, replace_keycodes = false })
    vim.g.copilot_no_tab_map = true
  end,
}
