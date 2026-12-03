-- lazy.nvim のプロジェクトローカル spec。このディレクトリで nvim を起動すると読み込まれる
-- （初回は vim.secure による信頼確認が出る）
local sumatra = vim.fs.joinpath(vim.env.LOCALAPPDATA or "", "SumatraPDF", "SumatraPDF.exe")

return {
  {
    "lervag/vimtex",
    -- 遅延ロードすると :VimtexInverseSearch が使えなくなるため即時ロードする（vimtex のドキュメントより）
    lazy = false,
    init = function()
      -- 既定の '-pdf' を渡すと .latexmkrc の $pdf_mode = 3（upLaTeX→dvipdfmx）を上書きしてしまう
      vim.g.vimtex_compiler_latexmk_engines = { _ = "" }
      vim.g.vimtex_compiler_latexmk = { out_dir = "build" }

      if vim.uv.fs_stat(sumatra) then
        vim.g.vimtex_view_general_viewer = sumatra
        vim.g.vimtex_view_general_options = "-reuse-instance -forward-search @tex @line @pdf"
      end
    end,
  },
}
