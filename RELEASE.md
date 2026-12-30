# ffmpeg-lite 8.1.4

首个版本。基于 FFmpeg 8.1.4 的 Windows x64 音频工具，只保留本地音频转换，单个程序，不需要安装。

## 功能

- 读取 WAV、FLAC、MP3、M4A、AAC、Ogg Vorbis、Opus。
- 输出 WAV、FLAC、AAC、M4A。
- 调整采样率、声道和音量，测量响度并做响度标准化，裁剪和淡入淡出。
- 程序名为 ffmpeg-lite.exe，不会替换系统里已有的 ffmpeg。

不包含视频、联网、录音和播放功能，需要时请使用完整版 FFmpeg。生成 Wwise 的 WEM 文件需要自行安装 Wwise。

## 相对 FFmpeg 的改动

只改了 configure 里的两处依赖选择，去掉命令行程序强制带上的视频滤镜和 MOV 封装的 VP9 过滤器。音频处理代码没有改动。改动见源码包里的 audio-only.patch。

## 下载

- ffmpeg-lite-8.1.4-windows-x64.zip：程序、说明和许可。一般用户只需要这个。
- ffmpeg-lite-8.1.4-sources.tar.gz：FFmpeg 完整源码、补丁和构建脚本。
- relink.tar.gz：重新链接所需的文件，方法见 README.md。
- SHA256SUMS：以上文件的校验值。

按 LGPL 2.1 或更高版本发布。本构建由 ModCraft 维护，不是 FFmpeg 官方发行版。
