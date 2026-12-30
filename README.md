# ffmpeg-lite

ffmpeg-lite 为 ModCraft 声音工坊用户和需要批量转换本地音频的开发者提供小型工具。相比完整版 FFmpeg，它只保留常用音频格式和滤镜，省去视频、联网和设备采集功能。

面向 Windows x64 的独立音频命令行工具，基于 [FFmpeg 8.1.4](https://ffmpeg.org/releases/ffmpeg-8.1.4.tar.xz)。仅启用本地音频转换，不会替换系统的 ffmpeg。上游 FFmpeg 及其贡献者拥有相应版权。本构建由 ModCraft 维护，非 FFmpeg 官方发行版。

```powershell
.\ffmpeg-lite.exe -i input.mp3 -ar 48000 -ac 2 -c:a pcm_s16le output.wav
.\ffmpeg-lite.exe -i input.wav -af volumedetect -f null -
```

输入 WAV、FLAC、MP3、M4A、AAC、Ogg Vorbis、Opus。输出 WAV、FLAC、AAC 和 M4A。Wwise 编码器、游戏文件和播放器均不包含在内。

## 从源码构建

在此目录运行以下命令。Windows 使用 Docker Desktop Linux 容器和 PowerShell。首次运行需联网拉取镜像及 Debian 包。源码包、签名和公钥从同一版 Release 的 sources 包解出，或执行 fetch.sh。签名指纹来自 [FFmpeg 官网](https://ffmpeg.org/download.html)。脚本在临时目录验证签名和 SHA-256，原始源档不变。

```powershell
$image = 'rust@sha256:d8efef4176c256ac3b3a94cb964ce570e37906df5a818b4e8a0993a886b5932f'
docker run --rm -v "${PWD}:/kit" -w /kit $image bash -c 'bash deps.sh && bash fetch.sh && bash build.sh'
docker run --rm -v "${PWD}:/kit" -w /kit $image bash -c 'bash deps.sh && bash test-relink.sh'
```

工具链为 MinGW-w64 GCC 14.2.0 POSIX、binutils 2.44、NASM 2.16.03。默认开启 NASM。使用 NASM=0 可对照无汇编版本。完整配置见 configure.sh。2026-12-30 修改了上游 configure 的依赖选择，移除 CLI 强制选入的视频滤镜及 MOV 的 VP9 过滤器，见 audio-only.patch。脚本通过 SOURCE_DATE_EPOCH 固定 PE 时间戳。可执行文件在 dist/ffmpeg-lite.exe。

## 重新链接

解开 dist/relink.tar.gz，在解压目录运行 bash /kit/relink.sh，即可用原 CLI 对象和静态库重建未签名程序。修改时用相同源码、补丁和 configure.sh 重建所需的库，把生成的 .a 替换到对应 lib 目录后再运行 relink.sh。test-relink.sh 先比较原程序，再修改 av_version_info 的返回值并替换 libavutil.a，以证明使用了新库。测试修改只在临时目录生效。请从自己选择的目录运行修改后的程序，不覆盖其他软件的安装。

## 许可

本包基于 FFmpeg，按 [LGPL 2.1 或更高版本](LICENSE) 提供，允许修改、重新链接和为调试修改而逆向。构建脚本、补丁按同一许可提供。工具链许可与声明见 MINGW-NOTICES.txt 和 GCC-NOTICES.txt。下载二进制时请同时查看同版本的源码包、重链接材料和校验文件。

## 获取同版本源码和重链接材料

[8.1.4 发布页](https://github.com/modcraft-team/ffmpeg-lite/releases/tag/v8.1.4) 提供 [完整源码与构建脚本](https://github.com/modcraft-team/ffmpeg-lite/releases/download/v8.1.4/ffmpeg-lite-8.1.4-sources.tar.gz)、[重链接材料](https://github.com/modcraft-team/ffmpeg-lite/releases/download/v8.1.4/relink.tar.gz) 和 [SHA256SUMS](https://github.com/modcraft-team/ffmpeg-lite/releases/download/v8.1.4/SHA256SUMS)。请使用与二进制同一发布页的文件。
