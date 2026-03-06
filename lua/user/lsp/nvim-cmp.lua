local cmp = require 'cmp';

cmp.setup({
    snippet = {
        expand = function(args)
            vim.fn["vsnip#anonymous"](args.body) -- use vsnip for snippets
        end,
    },

    mapping = {
        ['<Tab>'] = cmp.mapping.select_next_item(),
        ['<S-Tab>'] = cmp.mapping.select_prev_item(),
        ['<CR>'] = cmp.mapping.confirm({ select = true }), -- enter confirms
    },


  sources = {
    { name = 'nvim_lsp', group_index = 1 },
    { name = 'vsnip', group_index = 1 },
    { name = 'path', group_index = 1 },
    { name = 'buffer', group_index = 2 },
  },

});


