-- パーサーのインストールディレクトリ等の初期設定（デフォルトのままでOKなら省略可）
require("nvim-treesitter").setup({})

-- ファイルを開いた時に Treesitter のハイライトを有効化する
vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        -- パーサーが未インストールのファイルタイプでエラーにならないよう pcall で保護
        pcall(vim.treesitter.start, args.buf)
    end,
})
