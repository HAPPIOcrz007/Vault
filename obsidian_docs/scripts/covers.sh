 #!/bin/bash             
mkdir -p attch

for f in *; do
  case "$f" in
    *.pdf)
      pdftoppm "$f" "attch/${f%.*}" -jpeg -f 1 -singlefile
      ;;
    *.epub)
      ebook-convert "$f" "${f%.*}.pdf"
      pdftoppm "${f%.*}.pdf" "attch/${f%.*}" -jpeg -f 1 -singlefile
      ;;
    *.djvu)
      ddjvu -format=ppm -page=1 "$f" "attch/${f%.*}.ppm"
      convert "attch/${f%.*}.ppm" "attch/${f%.*}.jpg"
      rm "attch/${f%.*}.ppm"
      ;;
  esac
done

