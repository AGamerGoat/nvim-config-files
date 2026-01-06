vim.lsp.enable('lua_ls')
vim.lsp.enable('jdtls')
vim.lsp.enable('clangd')
vim.lsp.enable('cmake')

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        local opts = { noremap = true, silent = true }

        local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        local buffer = vim.api.nvim_get_current_buf()

        vim.api.nvim_buf_set_keymap(buffer, 'n', '<leader>,m', '<cmd>lua vim.diagnostic.open_float()<CR>', opts)
        vim.api.nvim_buf_set_keymap(buffer, 'n', '<leader>gD', '<cmd>lua vim.lsp.buf.declaration()<CR>', opts)
        vim.api.nvim_buf_set_keymap(buffer, 'n', '<Leader>gd', '<cmd>lua vim.lsp.buf.definition()<CR>', opts)
        vim.api.nvim_buf_set_keymap(buffer, 'n', '<leader>gi', '<cmd>lua vim.lsp.buf.implementation()<CR>', opts)
        vim.api.nvim_buf_set_keymap(buffer, 'n', '<leader>,rn', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
        vim.api.nvim_buf_set_keymap(buffer, 'n', '<leader>,f', '<cmd>lua vim.lsp.buf.format()<CR>', opts)
    end
})

vim.filetype.add({
    extension = {
        tpp = 'cpp', 
    },
})
