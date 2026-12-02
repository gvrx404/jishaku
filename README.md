<div align="center">
  <img src=".github/assets/jishaku_logo.svg" alt="" width="72">
  <h1>Custom Jishaku</h1>
  <p>Owner-only development tools for discord.py bots, with black embeds and your bot's avatar.</p>
  <p><a href="https://github.com/gvrx404">gvrx404</a> · <a href="LICENSE">MIT License</a></p>
</div>

## What’s custom

Jishaku replies use a pure black embed color (`0x000000`) and the running bot’s current profile picture as the thumbnail. The styling carries through to paginator updates, tracebacks and replies with attachments.

## Install

Use the same Python environment that runs your bot.

```sh
git clone https://github.com/gvrx404/jishaku.git
cd jishaku
python -m pip install -e .
```

Load the extension inside your bot’s existing `setup_hook`.

```python
await bot.load_extension("jishaku")
```

With a `-` prefix, try `-jsk` for status or `-jsk ping` to check latency. The extension uses the bot’s configured prefix, and access is limited to its owner.

## Commands

| Command | Purpose |
| --- | --- |
| `jsk` | Show bot and runtime status |
| `jsk ping` | Measure Discord API and gateway latency |
| `jsk tasks` | List active Jishaku tasks |
| `jsk cancel` | Cancel active tasks |
| `jsk source <command>` | Inspect a bot command’s source |
| `jsk load` / `jsk unload` | Manage bot extensions |

See the [upstream documentation](https://jishaku.readthedocs.io/) for the full command reference.

## Push this checkout

On Windows, double-click [push.bat](push.bat) to commit the project’s current changes and push to `main` in [gvrx404/jishaku](https://github.com/gvrx404/jishaku). The GitHub repository must exist, and Git may prompt you to sign in on the first push. For a new upload, create an empty repository to avoid an initial history conflict.

## Credits

Based on [Jishaku by Devon (scarletcafe) R](https://github.com/scarletcafe/jishaku). Custom embed styling maintained by [gvrx404](https://github.com/gvrx404).
