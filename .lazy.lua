local sumatra = vim.fs.joinpath(vim.env.LOCALAPPDATA or "", "SumatraPDF", "SumatraPDF.exe")

return {
  {
    "lervag/vimtex",
    lazy = false,
    init = function()
      vim.g.vimtex_compiler_latexmk_engines = { _ = "" }      -- 既定の '-pdf' を渡すと .latexmkrc を上書きしてしまう
      vim.g.vimtex_compiler_latexmk = { out_dir = "build" }
      vim.g.vimtex_syntax_conceal_disable = 1                 -- \alpha → α のような 数式の簡易表示を無効化
      vim.g.vimtex_imaps_enabled = 0                          -- `a → \alpha のような insert mode マッピングを無効化

      if vim.uv.fs_stat(sumatra) then
        vim.g.vimtex_view_general_viewer = sumatra
        vim.g.vimtex_view_general_options = "-reuse-instance -forward-search @tex @line @pdf"
      end
    end,
  },
}
