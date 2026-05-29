#!/usr/bin/env bash
# Converts all Open Source North 2026 session summaries from Markdown to PDF.
#
# Dependencies (choose one):
#   Option A (pandoc + wkhtmltopdf):  brew install pandoc wkhtmltopdf
#   Option B (pandoc + pdflatex):     brew install pandoc mactex   (large download)
#   Option C (md-to-pdf via npx):     npx md-to-pdf (no install needed)
#
# The script auto-detects which tool is available and uses it.
# Output PDFs are written to summaries/pdf/

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INPUT_DIR="$SCRIPT_DIR/summaries"
OUTPUT_DIR="$INPUT_DIR/pdf"

mkdir -p "$OUTPUT_DIR"

# ── Tool detection ────────────────────────────────────────────────────────────

detect_converter() {
  if command -v pandoc &>/dev/null; then
    if command -v wkhtmltopdf &>/dev/null; then
      echo "pandoc-html"
    elif command -v xelatex &>/dev/null || command -v pdflatex &>/dev/null; then
      echo "pandoc-latex"
    else
      echo "pandoc-html"   # pandoc will try its best without a PDF engine
    fi
  elif command -v npx &>/dev/null; then
    echo "md-to-pdf"
  else
    echo "none"
  fi
}

CONVERTER=$(detect_converter)

if [[ "$CONVERTER" == "none" ]]; then
  cat <<'EOF'
No supported Markdown-to-PDF converter found. Install one of:

  Option A (recommended):
    brew install pandoc wkhtmltopdf

  Option B (full LaTeX):
    brew install pandoc mactex

  Option C (Node.js, no install required):
    npx md-to-pdf --help   # will auto-install on first use

Then re-run this script.
EOF
  exit 1
fi

echo "Using converter: $CONVERTER"
echo "Input:  $INPUT_DIR"
echo "Output: $OUTPUT_DIR"
echo ""

# ── CSS for pandoc HTML→PDF ───────────────────────────────────────────────────

PANDOC_CSS=$(mktemp /tmp/osn-pdf-XXXXXX.css)
cat > "$PANDOC_CSS" <<'ENDCSS'
body {
  font-family: -apple-system, "Segoe UI", Helvetica, Arial, sans-serif;
  font-size: 11pt;
  line-height: 1.6;
  max-width: 800px;
  margin: 0 auto;
  padding: 2em;
  color: #1a1a1a;
}
h1 { font-size: 1.8em; border-bottom: 2px solid #2563eb; padding-bottom: 0.3em; color: #1e3a5f; }
h2 { font-size: 1.3em; border-bottom: 1px solid #d1d5db; padding-bottom: 0.2em; color: #1e3a5f; margin-top: 1.8em; }
h3 { font-size: 1.1em; color: #374151; margin-top: 1.4em; }
blockquote { border-left: 4px solid #2563eb; padding-left: 1em; color: #4b5563; font-style: italic; margin: 1em 0; }
code { background: #f3f4f6; padding: 0.1em 0.3em; border-radius: 3px; font-size: 0.9em; }
pre { background: #f3f4f6; padding: 1em; border-radius: 6px; overflow-x: auto; }
table { border-collapse: collapse; width: 100%; margin: 1em 0; }
th { background: #1e3a5f; color: white; padding: 0.5em 0.75em; text-align: left; }
td { padding: 0.4em 0.75em; border-bottom: 1px solid #e5e7eb; }
tr:nth-child(even) td { background: #f9fafb; }
ul, ol { padding-left: 1.5em; }
li { margin-bottom: 0.2em; }
hr { border: none; border-top: 1px solid #e5e7eb; margin: 2em 0; }
a { color: #2563eb; }
ENDCSS

# ── Conversion loop ───────────────────────────────────────────────────────────

SUCCESS=0
FAIL=0

for md_file in "$INPUT_DIR"/*.md; do
  [[ -f "$md_file" ]] || continue

  filename=$(basename "$md_file" .md)
  output_pdf="$OUTPUT_DIR/$filename.pdf"

  echo -n "  Converting: $filename.md → $filename.pdf ... "

  case "$CONVERTER" in

    pandoc-html)
      pandoc "$md_file" \
        --from markdown \
        --to html5 \
        --css "$PANDOC_CSS" \
        --standalone \
        --pdf-engine=wkhtmltopdf \
        --pdf-engine-opt="--enable-local-file-access" \
        --pdf-engine-opt="--margin-top=15mm" \
        --pdf-engine-opt="--margin-bottom=15mm" \
        --pdf-engine-opt="--margin-left=15mm" \
        --pdf-engine-opt="--margin-right=15mm" \
        --pdf-engine-opt="--footer-right=[page]/[toPage]" \
        --pdf-engine-opt="--footer-font-size=9" \
        --metadata title="" \
        -o "$output_pdf" 2>/dev/null \
        && { echo "OK"; ((SUCCESS++)); } \
        || { echo "FAILED"; ((FAIL++)); }
      ;;

    pandoc-latex)
      pandoc "$md_file" \
        --from markdown \
        --to pdf \
        --pdf-engine=xelatex \
        -V geometry:margin=1.2in \
        -V fontsize=11pt \
        -V colorlinks=true \
        -V linkcolor=blue \
        -o "$output_pdf" 2>/dev/null \
        && { echo "OK"; ((SUCCESS++)); } \
        || { echo "FAILED"; ((FAIL++)); }
      ;;

    md-to-pdf)
      npx --yes md-to-pdf \
        --config-file /dev/null \
        --launch-options '{"args":["--no-sandbox"]}' \
        "$md_file" 2>/dev/null \
        && mv "${md_file%.md}.pdf" "$output_pdf" \
        && { echo "OK"; ((SUCCESS++)); } \
        || { echo "FAILED"; ((FAIL++)); }
      ;;
  esac
done

# ── Cleanup ───────────────────────────────────────────────────────────────────

rm -f "$PANDOC_CSS"

echo ""
echo "Done. $SUCCESS converted, $FAIL failed."
echo "PDFs written to: $OUTPUT_DIR"

if (( SUCCESS > 0 )); then
  echo ""
  echo "Files:"
  ls -lh "$OUTPUT_DIR"/*.pdf 2>/dev/null || true
fi

exit $(( FAIL > 0 ? 1 : 0 ))
