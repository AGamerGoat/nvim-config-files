return {
    {
        'saghen/blink.cmp',

        dependencies = 'rafamadriz/friendly-snippets',

        version = '1.*',
        build = 'cargo +nightly build --release',

        opts = {
            keymap = {
                preset = 'none',

                ['<C-n>'] = { 'select_next', 'fallback' },
                ['<C-p>'] = { 'select_prev', 'fallback' },

                ['<C-y>'] = { 'select_and_accept' },
                ['<up>'] = { 'scroll_documentation_up' },
                ['<down>'] = { 'scroll_documentation_down' },
            },

            appearance = {
                use_nvim_cmp_as_default = true,
                nerd_font_variant = 'mono'
            },
            signature = { enabled = true },
            documentation = { auto_show = true, auto_show_delay_ms = 500 }
        },

        sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer' }
        },

        fuzzy = { implementation = 'prefer_rust_with_warning' }
    }
}
