asm=--enable-x86asm
if [[ ${NASM:-1} == 0 ]]; then asm=--disable-x86asm; fi
./configure --target-os=mingw32 --arch=x86_64 --cross-prefix=x86_64-w64-mingw32- \
 --disable-everything --disable-autodetect --disable-network --disable-devices --disable-avdevice --disable-swscale \
 --disable-doc --disable-debug --disable-ffplay --disable-ffprobe $asm --disable-gpl --disable-nonfree \
 --enable-small --enable-static --disable-shared --enable-w32threads --disable-pthreads \
 --extra-cflags='-ffunction-sections -fdata-sections' --extra-ldflags='-static -Wl,--gc-sections,--no-insert-timestamp' \
 --enable-protocol=file --enable-demuxer=wav,mp3,mov,aac,ogg,flac \
 --enable-parser=mpegaudio,aac,flac,opus,vorbis --enable-decoder=mp3float,aac,alac,flac,vorbis,opus,pcm_s16le,pcm_s24le,pcm_s32le,pcm_f32le,pcm_u8 \
 --enable-encoder=pcm_s16le,pcm_s24le,flac,aac --enable-muxer=wav,null,flac,adts,ipod \
 --enable-filter=aresample,aformat,anull,atrim,asetpts,volume,volumedetect,loudnorm,ebur128,afade,pan
