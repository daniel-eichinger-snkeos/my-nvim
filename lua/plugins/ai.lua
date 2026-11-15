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
      keymap = {
        editor = {
          ['<leader>og'] = false,
          ['<leader>ac'] = { 'toggle', desc = '[A]I Chat' },
          ['<leader>od'] = false,
          ['<leader>ad'] = { 'diff_open', desc = '[A]I [D]iff' },
        },
      },
    },
  },
}
