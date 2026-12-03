local sumatra = vim.fs.joinpath(vim.env.LOCALAPPDATA or "", "SumatraPDF", "SumatraPDF.exe")

return {
  {
    "lervag/vimtex",
    lazy = false,
    init = function()
      -- 既定の '-pdf' を渡すと .latexmkrc の $pdf_mode = 3（upLaTeX→dvipdfmx）を上書きしてしまう
      vim.g.vimtex_compiler_latexmk_engines = { _ = "" }
      vim.g.vimtex_compiler_latexmk = { out_dir = "build" }
      -- \alpha → α のような conceal（数式の簡易表示）を無効化
      vim.g.vimtex_syntax_conceal_disable = 1
      -- `a → \alpha のような insert mode マッピングを無効化（補完は texlab に任せる）
      vim.g.vimtex_imaps_enabled = 0

      if vim.uv.fs_stat(sumatra) then
        vim.g.vimtex_view_general_viewer = sumatra
        vim.g.vimtex_view_general_options = "-reuse-instance -forward-search @tex @line @pdf"
      end
    end,
  },
}
