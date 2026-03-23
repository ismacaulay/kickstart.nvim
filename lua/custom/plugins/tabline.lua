_G.MyTabLine = function()
  local s = ''
  local current_tab = vim.fn.tabpagenr()

  for i = 1, vim.fn.tabpagenr('$') do
    local buflist = vim.fn.tabpagebuflist(i)
    local winnr = vim.fn.tabpagewinnr(i)
    local bufnr = buflist[winnr]

    -- Check if any buffer in this tab is a diffview buffer
    local is_diffview = false
    for _, buf in ipairs(buflist) do
      if vim.bo[buf].filetype:match('^Diffview') then
        is_diffview = true
        break
      end
    end

    local label
    if is_diffview then
      label = 'diffview'
    else
      label = vim.fn.fnamemodify(vim.fn.bufname(bufnr), ':t')
      if label == '' then label = '[No Name]' end
    end

    if i == current_tab then
      s = s .. '%#TabLineSel#'
    else
      s = s .. '%#TabLine#'
    end
    s = s .. ' ' .. label .. ' '
  end

  return s .. '%#TabLineFill#'
end

vim.opt.showtabline = 1 -- only show tabline when 2+ tabs are open
vim.opt.tabline = '%!v:lua.MyTabLine()'

return {}
