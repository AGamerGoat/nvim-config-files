return {
    {
        'nvim-telescope/telescope.nvim', 
        dependencies = {'nvim-lua/plenary.nvim'},

        keys = {
            {
                '<leader>pf', 
                function() require('telescope.builtin').find_files() end,
                desc = "Telescope Find Files"
            },
            {
                '<leader>pg',
                function() require('telescope.builtin').live_grep() end,
                desc = "Telescope live grep"
            }
        }, 
    }
}
