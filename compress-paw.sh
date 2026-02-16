
#!/bin/bash

# Set Internal Field Separator to newline only to handle filenames with spaces
IFS=$'\n'

# Find all files tagged with 'pawprnt' using macOS Spotlight metadata
TO_PRINT=$(mdfind "kMDItemUserTags == 'pawprnt'")

for file in $TO_PRINT
do
	echo gs -sDEVICE=pdfwrite \
  	 -dCompatibilityLevel=1.4 \
  	 -dPDFSETTINGS=/screen \
  	 -sPAPERSIZE=letter \
  	 -dFIXEDMEDIA \
  	 -dPDFFitPage \
	 -dNOPAUSE -dBATCH \
	 -sOutputFile="$file.temp" \
	 "$file" && mv "$file.temp" "$file"
	
	echo "Print Ready: $file"

done


