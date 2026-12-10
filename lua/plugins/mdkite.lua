return {
  'selimacerbas/mdkite.nvim',
  dependencies = { 'selimacerbas/kitehost.nvim' },
  cmd = { 'MdKite' },
  keys = {
    { '<leader>ob', '<cmd>MdKite start<CR>', desc = 'Open markdown preview' },
  },
  ft = { 'markdown' },
  config = function()
    require('mdkite').setup({
      instance_mode = 'multi',
      mermaid_renderer = 'js',
    })
  end,
}
