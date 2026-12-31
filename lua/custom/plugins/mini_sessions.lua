local gh = function(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'nvim-mini/mini.nvim' }

require('mini.sessions').setup {
  autoread = true,  -- restore session on startup
  autowrite = false, -- write session on exit (default: true)
  file = '.session.vim',
}

-- [[ Session keymaps ]]
-- Save: update the active session, or create a local one if none is active yet
vim.keymap.set('n', '<leader>ms', function()
if vim.v.this_session ~= '' then
  require('mini.sessions').write(nil, { force = true })
else
  require('mini.sessions').write(require('mini.sessions').config.file)
end
end, { desc = '[S]ave session' })

vim.keymap.set('n', '<leader>mr', function() require('mini.sessions').read() end, { desc = '[R]estore session' })
vim.keymap.set('n', '<leader>mq', function() require('mini.sessions').delete() end, { desc = '[D]elete session' })

vim.pack.add { gh 'folke/which-key.nvim' }
require('which-key').add({'<leader>m', group = '[M]ini Sessions', mode = { 'n' } })
