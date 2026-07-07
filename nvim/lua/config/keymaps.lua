-- Atajo para activar o desactivar word wrap
vim.keymap.set('n', '<leader>tw', function()
  vim.o.wrap = not vim.o.wrap
  print('Word Wrap ' .. (vim.o.wrap and 'Enabled' or 'Disabled'))
end, { desc = 'Word Wrap' })

-- Desactivar el espacio en normal y visual
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

-- Atajos para usar neovim ignorando mi distribución de teclado
vim.keymap.set('n', 'ü', '[', { remap = true })
vim.keymap.set('n', '+', ']', { remap = true })

-- Atajos de buffers
vim.keymap.set('n', '<leader>bd', vim.cmd.bdelete, { desc = 'Delete Buffer' })

-- Atajos de movimiento
vim.keymap.set('n', '<C-d>', '<C-d>zz', { noremap = true })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { noremap = true })

-- Desactivar coloreado luego de buscar
vim.keymap.set('n', '<Esc>', function()
  vim.cmd('nohl')
end, { desc = 'Hide highlight after searching' })

-- Atajos de diagnosticos
vim.keymap.set('n', '<leader>do', vim.diagnostic.open_float, { desc = 'Open Floating Window' })

-- Toggle tabs
vim.keymap.set('n', '<leader>tt', function()
  vim.o.expandtab = not vim.o.expandtab
  print('Tab Expand ' .. (vim.o.wrap and 'Enabled' or 'Disabled'))
end)
