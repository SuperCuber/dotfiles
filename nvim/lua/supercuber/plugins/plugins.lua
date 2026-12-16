vim.g.dispatch_no_maps = 1

return {
    -- Languages
    'tpope/vim-dispatch',
    'radenling/vim-dispatch-neovim',
    { 'Olical/conjure',          ft = { "clojure" } },
    { 'clojure-vim/vim-jack-in', ft = { "clojure" } },

    -- Motions
    'tpope/vim-repeat',
    {
        'kylechui/nvim-surround',
        config = function() require('nvim-surround').setup {} end
    },
    'wellle/targets.vim',
    'AndrewRadev/splitjoin.vim',

    -- Bells & Whistles
    'tpope/vim-eunuch',
    'tpope/vim-unimpaired',
    'psliwka/vim-smoothie',
    'github/copilot.vim',

    {
        "coder/claudecode.nvim",
        dependencies = { "folke/snacks.nvim" },
        config = true,
        cmd = { "ClaudeCode", "ClaudeCodeFocus" },
        keys = {
            { "<leader>a", nil, desc = "AI/Claude Code" },
            { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
            { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
            { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
            { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
            {
                "<leader>as",
                "<cmd>ClaudeCodeTreeAdd<cr>",
                desc = "Add file",
                ft = { "NvimTree", "neo-tree", "oil", "minifiles" },
            },
        },
    }
}
