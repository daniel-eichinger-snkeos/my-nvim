return {
  {
    'sudo-tee/opencode.nvim',
    dependencies = {
      'nvim-telescope/telescope.nvim',
      'saghen/blink.cmp',
      {
        'MeanderingProgrammer/render-markdown.nvim',
        opts = {
          anti_conceal = { enabled = false },
          file_types = { 'markdown', 'opencode_output' },
        },
        ft = { 'markdown', 'opencode_output' },
      },
    },
    opts = {
      ui = {
        window_width = 0.70, -- fraction of editor width
        zoom_width = 0.8, -- fraction of editor width when zoomed
      },
      keymap = {
        editor = {
          ['<leader>og'] = false,
          ['<leader>ac'] = { 'toggle', desc = '[A]I Chat' },
          ['<leader>od'] = false,
          ['<leader>ad'] = { 'diff_open', desc = '[A]I [D]iff' },
        },
        input_window = {
          ['<M-m>'] = false,
          ['<S-Tab>'] = { 'switch_mode', mode = { 'n', 'i' }, defer_to_completion = true, desc = 'Switch agent mode' },
          ['<C-a>'] = { 'mention', mode = { 'n', 'i' }, desc = 'Open mention picker' },
        },
      },
    },
  },
}
