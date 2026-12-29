<div align="center">
  <br />
  <p>
    <a href="https://github.com/discordRT/discord.rt"><img src="https://raw.githubusercontent.com/discordRT/discord.rt/main/assets/banner-rt.png" width="546" alt="discord.rt" /></a>
  </p>
  <br />
</div>

## About

A [discord.rt][discord-rt] bot, ready to build. It answers `!ping` with `pong`, and it is yours to grow from there. The container in this repository installs [Rattle][rattle], its compiler and Bazel, so the same project builds in a [Codespace][codespaces] from Windows, macOS or Linux.

## Start

1. Press **Use this template** and create your repository.
2. In your repository, press **Code**, open the **Codespaces** tab and create a codespace. Pick a machine with 4 cores. The first start installs Rattle.
3. Create an application in the [Developer Portal][developer-portal], add a bot to it, enable the Message Content intent and copy the token.
4. Invite the bot to your server and copy `.env.example` to `.env`:

```sh
cp .env.example .env
```

5. Write the token after `DISCORD_TOKEN=` in `.env`. Git ignores that file, so the token stays out of your repository. Then run the bot:

```sh
set -a && . ./.env && set +a
bazel run //:bot
```

Send `!ping` in a channel the bot can read and it answers `pong`. When the bot cannot go on, it prints the reason: `401: Unauthorized` means the token is wrong, and a missing intent is enabled in the [Developer Portal][developer-portal].

## Files

- `src/main.rt` - The bot
- `MODULE.bazel` - The discord.rt version the bot uses
- `BUILD.bazel` - How the bot is built
- `.env.example` - The shape of the `.env` file that holds your token
- `.devcontainer` - The container and the script that installs Rattle

To move to a newer discord.rt, change the `tag` in `MODULE.bazel` to another [release][releases].

## Without a Codespace

On x86-64 Linux with AVX2, run `bash .devcontainer/setup.sh` once and then build with `bazel`. The script places Rattle in a `rattle` folder next to this one.

## Links

- [discord.rt][discord-rt]
- [Kickstart][kickstart]
- [Examples][examples]
- [discord.rt Discord server][discord]
- [Discord API documentation][discord-api]

## Help

If something is unclear or is not working for you, join our [Discord server][discord] or open an [issue][issues]. Never share a real bot token.

[discord-rt]: https://github.com/discordRT/discord.rt
[rattle]: https://github.com/anthropics/rattle
[codespaces]: https://github.com/features/codespaces
[developer-portal]: https://discord.com/developers/applications
[releases]: https://github.com/discordRT/discord.rt/releases
[kickstart]: https://github.com/discordRT/discord.rt/blob/main/docs/KICKSTART.md
[examples]: https://github.com/discordRT/discord.rt/blob/main/docs/EXAMPLES.md
[discord]: https://discord.gg/dnyfmZaqFa
[discord-api]: https://docs.discord.com/developers
[issues]: https://github.com/discordRT/discord.rt/issues