Vendored 7-Zip source (ext/7zip) and Windows binaries (lib/seven_zip_ruby)

The gem builds 7z.so on Unix from the official 7-Zip source, vendored in
ext/7zip as a subset of the upstream release:

  - C/ (entire directory)
  - CPP/Common, CPP/Windows
  - CPP/7zip/{Archive,Common,Compress,Crypto}
  - CPP/7zip/Bundles/Format7zF
  - CPP/7zip/*.mak, *.h, *.txt
  - COPYING and DOC/readme.txt

The current vendored version is 7-Zip 25.01. On Unix, ext/7zip/extconf.rb
builds CPP/7zip/Bundles/Format7zF with "make -f makefile.gcc" and installs
the resulting _o/7z.so into lib/seven_zip_ruby/7z.so. On Windows the
extension loads the prebuilt official 7z.dll / 7z64.dll shipped in
lib/seven_zip_ruby.

To refresh the vendored source to a new 7-Zip release:

  1. Download the official source archive, e.g.
     https://www.7-zip.org/a/7z2501-src.tar.xz, into this directory.
  2. Delete the old contents of ext/7zip (except extconf.rb).
  3. Run: bash extract.sh
