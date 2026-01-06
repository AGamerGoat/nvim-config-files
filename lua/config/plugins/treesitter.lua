return {
    {
        'nvim-treesitter/nvim-treesitter',
        lazy = false, 
        build = ':TSUpdate', 
        config = function() 
            require('nvim-treesitter.configs').setup = {
                ensure_installed = { 'c', 'cpp', 'lua', 'markdown', 'java', 'javascript', 'html', 'typescript', 'css' },

                auto_install = true,
                highlight = { 
                    enable = true,
                    additional_vim_regex_highlighting = false
                }
            }
        end
    }
}
