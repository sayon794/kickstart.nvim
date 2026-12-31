local gh = function(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'nvim-lua/plenary.nvim',
  gh 'olimorris/codecompanion.nvim',
  gh 'folke/which-key.nvim',
}

require('codecompanion').setup {
  interactions = {
    chat = {
      adapter = {
        name = 'opencode',
        model = 'opencode-go/glm-5.3-flash',
      },
    },
    inline = {
      adapter = {
        name = 'opencode',
        model = 'opencode-go/glm-5.3-flash',
      },
    },
  },
}

vim.keymap.set({'n', 'v'}, '<leader>cp', '<cmd>CodeCompanion<cr>', { desc = '[C]odeCompanion [P]rompt at cursor/selection' })
vim.keymap.set('n', '<leader>cc', '<cmd>CodeCompanionChat Toggle<cr>', { desc = 'Toggle [C]odeCompanion [C]hat' })

require('which-key').add({'<leader>c', group = '[C]odeCompanion AI', mode = { 'n', 'v' } })
