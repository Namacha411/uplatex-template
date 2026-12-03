$latex = 'uplatex -synctex=1 -halt-on-error -interaction=nonstopmode -file-line-error %O %S';
$bibtex = 'upbibtex %O %B';
$biber = 'biber --bblencoding=utf8 -u -U --output_safechars %O %S';
$makeindex = 'upmendex %O -o %D %S';
$dvipdf = 'dvipdfmx %O -o %D %S';
$pdf_mode = 3;
$out_dir = 'build';

# 学会などから配布された .cls/.sty/.bst は template/ 以下に置く（// でサブディレクトリも検索）
# bibtex は build/ 内で実行されるので相対パスではなく絶対パスで指定する
use Cwd qw(abs_path);
my $template_dir = abs_path('template') . '//';
ensure_path('TEXINPUTS', $template_dir);
ensure_path('BSTINPUTS', $template_dir);
