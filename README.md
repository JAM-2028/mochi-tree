# Mochi Christmas Tree · 奶龙暗夜星空圣诞树

一个可以转着看的 3D 奶龙圣诞树网页。本仓库基于 [xjsbx8/mochi-tree](https://github.com/xjsbx8/mochi-tree)（MIT）二次创作，做成**浪漫暗夜星空版**：黑蓝夜空、星云漂浮、相框里挂着真照片、大片雪花飘落、奶龙会左右摇摆加翻身。

## 直接玩

1. 下载 / clone 本仓库
2. 双击 `start-windows.bat`（macOS / Linux 用 `bash start.sh`）
3. 浏览器会打开 `night.html`，跟着开屏动画进去就行

> 必须用本地 http 服务打开，直接双击 `night.html`（`file://`）浏览器不允许读同目录文件，会白屏。

## 两个入口

| 入口 | 说明 |
| --- | --- |
| `night.html` | 推荐。浪漫暗夜星空版，改动全部生效 |
| `index.html` | 上游原版单文件（570KB，完整可直接跑），未经改动 |

`night.html` 不另存一份大文件，而是在浏览器里把 `index.html` + `tools/night_ops.txt`（行级改动清单）合成出星空版，所以仓库里始终只有一份源码，改哪里一目了然。

## 操作

- 拖拽 / SWAY 滑条：转视角
- 滚轮：缩放
- 按 `1` 树形、`2` 爱心、`3` 散开、`4` 星云、`5` 涡旋
- 左下角调色盘切换配色

## 相比上游改了什么

- 背景换成暗夜星空黑（`#05070f`），去掉墙面拱肋纹样和地面光斑
- 加一盏从头顶打下的暖柔光（SpotLight），夜空有光柱感
- 雪花从 500 片加到 820 片，尺寸、透明度都加大
- 星云形态的四个相框换成真实照片（改动地址在 `photos.js`，换成你自己的图只要改这个文件）
- 奶龙：左右摇摆幅度加大 + 周期性翻身——小幅翻滚
- 五形态（树 / 爱心 / 散开 / 星云 / 涡旋）镜头拉远，能看到全貌
- 配色偏向香槟金 + 藕粉 + 暗蓝的浪漫调

## 换成自己的照片

编辑 `photos.js`，把四个地址换成你自己的图片直链（或把图片放进仓库、写成 `photos/p1.jpg` 这种相对路径）：

```js
window.MOCHI_PHOTOS = [
  "photos/p1.jpg",
  "photos/p2.jpg",
  "photos/p3.jpg",
  "photos/p4.jpg"
];
```

## 目录

```
index.html            上游原版单文件（Three.js 场景全在里面）
night.html            暗夜星空版入口
photos.js             四个相框里的照片
start-windows.bat     Windows 一键启动
start.sh              macOS / Linux 启动
tools/night_ops.txt   行级改动清单（night.html 靠它合成星空版）
```

## 致谢 & 许可

上游：[xjsbx8/mochi-tree](https://github.com/xjsbx8/mochi-tree)，MIT License。本仓库同样以 MIT 发布，见 `LICENSE`。
