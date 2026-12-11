rm -f fedora.img.*
7za a -v$((256 * 7))m -mm=BZip2 -mx=9 fedora.img.7z fedora.img
