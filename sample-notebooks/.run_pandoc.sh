#!/usr/bin/bash
echo "Genenrating slides_pdf.pdf from slides.md..."
pandoc slides.md -t beamer -o slides_pdf.pdf
echo "Generating slides_html.html..."
pandoc slides.md -t html -o slides_html.html
echo "Generating slides_powerpoint.pptx..."
pandoc slides.md -t pptx -o slides_powerpoint.pptx
