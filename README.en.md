<p align="center"><img src="app/res/drawable-nodpi/ic_launcher.jpg" width="112" alt="Huike app icon"></p>
<h1 align="center">Huike · 回刻</h1>
<p align="center"><a href="README.md">简体中文</a> · <b>English</b></p>
<p align="center"><b>Save the play you just made.</b></p>
<p align="center"><a href="https://github.com/YunsVoid/huike/releases/latest">Download for Android</a> · <a href="#quick-start">Quick start</a> · <a href="https://github.com/YunsVoid/huike/issues">Report an issue</a></p>

Huike is an instant replay recorder for Android 8.0 and later. Start a replay session before a match. When you pull off a great play, tap the floating button to save the moments leading up to it. There’s no need to keep a recording of the whole match or scrub through it afterward.

## Inside the app

![Illustrated walkthrough: start a replay session on the home screen, tap the floating button in game, then open the replay library.](docs/replay-preview.svg)

- **Before the match:** Choose your replay length, resolution, frame rate and audio source in recording settings (录制设置). Tap **Start replay** (开始回录) on the home screen. Once you see **Replay active** (回录中), switch to your game.
- **During play:** Save a replay with a single or double tap, depending on your settings. For a shorter clip, hold the floating button and tap the short-clip control. It saves the last 60 seconds by default without interrupting the session. You can change that length; if the session has just started, only the footage buffered so far is available.
- **After the match:** Open the replay library (回放库) to watch your clips. Select several to export them to your phone’s gallery for editing or sharing. Successfully exported clips move out of the replay library.
- **Game categories:** With usage access enabled, Huike tries to identify which game you were playing when you saved a clip. You can give a game a custom display name for future clips.
- **Appearance:** Choose a background and theme color, switch between glass styles, or adjust the size of the floating button and save notification.

## When replay helps

Instant replay works well for an unexpected win or a game bug that’s hard to reproduce: save it as soon as it happens, while it’s still in the rolling buffer. For a recording of an entire match, use a full-session recorder instead. Screen capture and encoding still use device resources; if gameplay feels less responsive, try a lower resolution or frame rate.

## Quick start

1. Download and install the APK from [GitHub Releases](https://github.com/YunsVoid/huike/releases/latest).
2. Choose your recording settings and start a replay session. Confirm Android’s screen capture prompt.
3. Allow Huike to display over other apps to use the floating button in game. Grant microphone access if you want to record your voice.
4. Play for a few seconds, save a clip, then check its picture and sound in the replay library.

## License

The project’s own code is licensed under [GNU GPL v3.0 only](LICENSE). Third-party assets are subject to their respective licenses.
