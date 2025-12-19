local plenary_path = vim.fn.getcwd() .. '/vendor/plenary.nvim'
vim.opt.runtimepath:append(plenary_path)
vim.opt.runtimepath:append(vim.fn.getcwd())
vim.cmd('runtime plugin/plenary.vim')
