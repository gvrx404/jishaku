"""Presentation shared by Jishaku command responses."""

from typing import Any

import discord
from discord.ext import commands


def response_embed(
    bot_user: discord.ClientUser | None,
    content: str | None = None,
    *,
    embed: discord.Embed | None = None,
) -> discord.Embed:
    """Apply the Jishaku theme without mutating a caller's embed."""
    result = embed.copy() if embed is not None else discord.Embed(description=content)
    result.colour = discord.Colour(0x000000)
    if bot_user is not None:
        result.set_thumbnail(url=bot_user.display_avatar.url)
    return result


async def send_response(
    ctx: commands.Context,
    content: str | None = None,
    *,
    embed: discord.Embed | None = None,
    **kwargs: Any,
) -> discord.Message:
    """Send a themed response, forwarding attachments and reply options."""
    return await ctx.send(embed=response_embed(ctx.bot.user, content, embed=embed), **kwargs)
