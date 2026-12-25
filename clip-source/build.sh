set -e
HERE=$PWD      # run in this folder, on Linux with gcc-mingw-w64-x86-64-posix and nasm
tar xf libvpx_1.14.0.orig.tar.xz; tar xf ffmpeg_7.1.1.orig.tar.xz; ls -d */
P=$HERE/out; V=$(ls -d libvpx*/ | head -1)
cd $V; CROSS=x86_64-w64-mingw32- ./configure --target=x86_64-win64-gcc --prefix=$P --disable-examples --disable-tools --disable-docs --disable-unit-tests --disable-vp9 --disable-vp8-decoder --enable-static --disable-shared > $HERE/vpx.log 2>&1
make -j4 install >> $HERE/vpx.log 2>&1; echo vpx ok
cd ../$(cd ..; ls -d [fF][fF]mpeg*/ | head -1)
PKG_CONFIG_LIBDIR=$P/lib/pkgconfig ./configure --arch=x86_64 --target-os=mingw32 --cross-prefix=x86_64-w64-mingw32- --pkg-config=pkg-config --pkg-config-flags=--static --prefix=$P \
 --extra-cflags=-I$P/include --extra-ldflags="-L$P/lib -static" --disable-everything --disable-autodetect --disable-doc --disable-ffplay --disable-ffprobe --disable-network --disable-avdevice --disable-debug --enable-small \
 --enable-mediafoundation --enable-libvpx --enable-w32threads \
 --enable-demuxer=avi --enable-decoder=mjpeg,pcm_s16le --enable-parser=mjpeg --enable-encoder=h264_mf,aac,libvpx_vp8,opus --enable-muxer=mp4,webm --enable-protocol=file,pipe \
 --enable-filter=transpose,scale,format,fade,afade,trim,atrim,setpts,asetpts,aresample,aformat,anull,null,fps,crop --enable-bsf=h264_mp4toannexb,extract_extradata,vp9_superframe,aac_adtstoasc > $HERE/ff.log 2>&1
make -j4 ffmpeg.exe >> $HERE/ff.log 2>&1; x86_64-w64-mingw32-strip ffmpeg.exe; ls -la ffmpeg.exe; cp ffmpeg.exe $HERE/clip.exe
