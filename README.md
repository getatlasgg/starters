# Atlas starters

Images that run a Discord bot as an Atlas app. Pick a starter when you create
the app, upload your bot to `/app` on the app's Files page, and the bot
restarts with it.

| Starter | Image | Upload |
| --- | --- | --- |
| Discord.js | `ghcr.io/getatlasgg/starter-discord-js` | your project folder with `package.json` |
| JDA | `ghcr.io/getatlasgg/starter-jda` | one runnable jar |
| discord.py | `ghcr.io/getatlasgg/starter-discord-py` | your project folder with `main.py` |

Until `/app` holds a bot, the container waits and says what it is waiting
for. Discord.js installs the dependencies from `package.json` on every start
and runs `npm start`, or `node .` without a start script. discord.py keeps a
virtual environment in `/app/.venv`, installs `requirements.txt` and runs
`main.py`. JDA runs the only jar in `/app`; set `JAVA_OPTS` for extra flags.

Every push to `main` and a weekly rebuild publish the images for amd64 and
arm64.
