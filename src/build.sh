#!/usr/bin/env bash
# 使い方: bash src/build.sh <元のExcelファイル | - (データなし)> [出力HTML]
# 例: bash src/build.sh src/template.xlsx index.html
# src/app.html にライブラリと空のチェック表（template.xlsx）を埋め込んで、1ファイルで動くHTMLを作ります。
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
xlsx="$1"
out="${2:-$here/../職業分野チェック表_編集アプリ.html}"
name="$(basename "$xlsx")"
tmp="$(mktemp -d)"
if [ "$xlsx" = "-" ]; then : > "$tmp/b64"; : > "$tmp/name"; else base64 -w0 "$xlsx" > "$tmp/b64"; printf '%s' "$name" > "$tmp/name"; fi
DATA_OWNER="${DATA_OWNER:-asugo1}" DATA_REPO="${DATA_REPO:-shokugyo-check-data}" HERE="$here" TMP="$tmp" perl -0777 -e '
  sub slurp { local $/; open my $f, "<:raw", $_[0] or die "$_[0]: $!"; my $s = <$f>; close $f; $s }
  my $h = slurp("$ENV{HERE}/app.html");
  my %lib = (EXCELJS=>"exceljs.js", HYPERFORMULA=>"hyperformula.js", JSPDF=>"jspdf.js", HTML2CANVAS=>"html2canvas.js");
  for my $k (keys %lib) { my $js = slurp("$ENV{HERE}/lib/$lib{$k}"); $h =~ s/\/\*__LIB_${k}__\*\//$js/ or die "no $k" ; }
  my $b = slurp("$ENV{TMP}/b64"); $h =~ s/__XLSX_B64__/$b/;
  my $n = slurp("$ENV{TMP}/name"); $h =~ s/__XLSX_NAME__/$n/;
  $h =~ s/__DATA_OWNER__/$ENV{DATA_OWNER}/; $h =~ s/__DATA_REPO__/$ENV{DATA_REPO}/;
  binmode STDOUT, ":raw"; print $h;
' > "$out"
rm -rf "$tmp"
ls -la "$out"
