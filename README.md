# Lemon Solo · Love Options

**V2 是当前的 30 秒单人舞蹈动画。** Blender 渲染三维角色，Core Graphics 绘制城堡和喷泉，FFmpeg 合成画面并保留参考片原声。成片为 720 × 1280 竖屏 MP4，30 fps，共 900 帧。

[查看 Blender 成片](LemonSolo-V2.mp4) · [下载 MP4（约 12 MB）](https://github.com/xinye1174-create/astra6.3sololoveoptions/raw/refs/heads/main/LemonSolo-V2.mp4)

## 运行 V2

仓库沿用开发时的目录名 [v3/](v3/)。这里存放的是第二版 Blender 动画。根目录的 `build.sh` 仍生成第一版。

在 macOS 上安装 Xcode Command Line Tools、Blender 和 FFmpeg。项目在 Blender 5.3.1 和 FFmpeg 9.1 下制作。请在仓库根目录执行以下命令。

```bash
mkdir -p outputs
```

将带 AAC 音轨的 30 秒参考片放在 `outputs/Reference-52-82.mp4`。本项目使用原录屏第 52 至 82 秒，音频需与动作从同一时刻开始。公开的成片包含 30 秒参考片原声。原录屏、单独的音频文件和个人照片均未上传。脚本会覆盖同名输出文件。

```bash
test -f outputs/Reference-52-82.mp4 && bash v3/build.sh
```

输出为 `outputs/LemonSolo-V2.mp4`。如果只想检查人物动作，无需参考片，可在 macOS 终端单独渲染 6 张透明背景的测试帧。

```bash
mkdir -p work/full
TEST=1 blender -b --python-exit-code 1 -P v3/film.py
```

## 制作与数据

| 文件 | 用途 |
| --- | --- |
| [full.txt](v3/full.txt) | 106 个手工标注的关键姿势，含插值终点 |
| [film.py](v3/film.py) | 插值、估算肢体纵深、创建角色并逐帧渲染 |
| [background.m](v3/background.m) | 绘制动态喷泉、城堡和广场 |
| [build.sh](v3/build.sh) | 编译背景程序，启动 Blender，再用 FFmpeg 合成 |

每行记录帧号和 13 对二维坐标，依次为头部、画面左侧的肩肘腕、右侧的肩肘腕、左侧的胯膝踝、右侧的胯膝踝。第 180 帧前按 100 像素宽标注，此后按 145 像素宽标注。脚本统一尺度，第 900 帧仅用作插值边界，实际输出第 0 至 899 帧。

角色为风格化三维模型。片头遮挡、约第 25 至 26 秒的出框动作和部分脚步依靠估计补全，纵深也为近似值。

## V1 历史版本

30 秒单人舞蹈动画习作。根据《Love Options》舞台直拍的部分姿势重新编排，采用原创 128 BPM 伴奏，没有使用原歌曲、视频帧或私人照片。角色和城堡喷泉由 Core Graphics 绘制。非动作捕捉。

在装有 Xcode Command Line Tools 和 Python 3 的 Apple Silicon Mac 上，进入本目录，运行 bash build.sh。需约 250 MB 空闲空间。生成 900 张 JPEG 和 LemonSolo.mov（720 × 1280，30 fps，JPEG 视频与 32 kHz 单声道 PCM）。重复运行会改写同名输出。
