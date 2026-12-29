---
title: "Rex Much P"
subtitle: "The P stands for panes"
date: 2026-12-29T13:28:04+02:00
tags: ["tmux", "terminal", "rex", "ai", "claude", "productivity", "open-source"]
description: "After 15 years or so of tmux, I moved to Rex, and spent two days teaching it to behave like tmux. On muscle memory, Claude debugging my terminal from inside my terminal, going closed source, and a small open source plugin with a very silly name."
draft: false
toc: false
image: "/images/rex-much-p/rex-much-p.jpg"
---

### TL;DR

I moved from Ghostty and `tmux` to [Rex](https://www.superlogical.com/rex), then spent two days turning Rex back into `tmux`. Claude did most of the typing, and debugged my terminal from inside my terminal, which is AMAZONG. Rex is closed source, and I have some feelings about that. My [tmuxp](https://github.com/tmux-python/tmuxp) session files came along unchanged, thanks to a small open source plugin called [rex-tmuxp](https://github.com/erikzaadi/rex-tmuxp). Say it out loud.

---

{{< paddedimage "/images/rex-much-p/rex-much-p.gif" "A smug golden dog in a crown, holding session.yml in his mouth. Rex Much P. The P stands for panes." >}}

## My Name Is Erik, and I'm a tmux Addict

The first `tmux` config in my [dotFiles](https://github.com/erikzaadi/dotFiles) is from February 2012, but it started even before that, when I moved over from Terminator (the terminal, not the T-800). I still remember the boost in productivity, it was amazing. `tmux` has been my bread and butter ever since.

In the summer of 2012 I ended [a post about Linux](/2012/08/28/one-year-of-linux/) with "And don't forget to use tmux!".

It didn't get better. I put [my keyboard language in the status bar, as a flag emoji](/2017/06/19/tmux-for-multilangual-cli-addicts/). I bound a key to [fix other people's `tmux`](/2017/02/18/make-remote-tmux-sane-with-a-keystroke/) over ssh. I signed that one "a `tmux` addict".

Terminals came and went: Terminator, Alacritty, kitty, Ghostty. `tmux` stayed.

So what was so broken that I finally moved?

Nothing.

[Dor Meiri](https://dormeiri.com/), one of our amazing team leaders at Port, showed me Rex. I just had to try.

## So, What's Rex?

A terminal app with a multiplexer built in, from the team behind Ghostty, built on Ghostty's core.

{{< paddedimage "/images/rex-much-p/yo-ghost.jpg" "Yo dawg, I heard you like Ghostty, so I left Ghostty for more Ghostty" >}}

Your sessions live on a server, so they survive closing the app, same as `tmux`. There are sessions, tabs and panes, same as `tmux`. The config is Lua, and there's a CLI that can drive all of it. More on that one soon.

And it's smooth AF.

What held me back from things like this used to be Linux. I always picked tools that worked on both Linux and Mac, and Rex has no Linux app yet, only the server. But I can finally admit it: I barely touch Linux nowadays. When I do, it's over ssh, which is super rare, and `tmux` will be there. So will my muscle memory.

## Teaching a T. Rex Old Tricks

The goal was to not run `tmux` inside Rex at all. The prefix stayed `alt+a`, ofc.

The reason for that is uber nerdy: my caps lock is remapped to alt, so `alt+a` is actually `capslock+a`. Two keys, right next to each other, the shortest distance a prefix can get. Amazing for muscle memory, and caps lock finally has a real job. (I DO MY SHOUTING MANUALLY.)

The basics are one line each:

```lua
rex.bind("alt+a>-", "pane.split", { direction = "down" })
rex.bind("alt+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("alt+a>z", "pane.zoom")
rex.bind("alt+a>[", "pane.copy_mode.enter")
```

Easy. Done by lunch, right?

### ALAS

Muscle memory doesn't hand you a list. It waits until you're in the middle of something else, your fingers do a thing, and nothing happens. Only then do you remember the thing existed, and instantly miss it.

My commit messages tell the story:

1. "Rex here we go"
2. "MOAR tmux in Rex"
3. "Even MOAR tmuxish rex"

By now I have last tab and last session (`prefix l` and `prefix L`), cycling layouts with `prefix space`, resizing panes from the keyboard, and a `prefix w` switcher with previews, made of `fzf` in a floating pane. It's all in [my Rex config](https://github.com/erikzaadi/dotFiles/blob/master/config/rex/init.lua).

{{< paddedimage "/images/rex-much-p/switcher.png" "The switcher: sessions and tabs on the left, a live preview of this very post on the right" >}}

The status bar took a detour. Rex doesn't have one to script, so we built a floating strip that opened itself in every tab, with a background watcher and a lock file. A day later all of that was deleted. Now `alt+a m` toggles a strip with my next meeting, wifi, battery, a clock and, yes, the flag emoji from 2017.

{{< paddedimage "/images/rex-much-p/status-strip.png" "The status strip: upcoming meetings, wifi, battery, keyboard language flag and a clock" >}}

Not everything made it. `synchronize-panes` became "type one command into every pane", without the live typing. And I gave up on `space` to start selecting in copy mode. It's `v` now. It's vim'y, I'll live.

## The Terminal That Debugs Itself

You may have noticed the "we" above. Claude Code wrote most of this config. I mostly said things like "hmm, still doesn't work".

That part isn't new. This part is: Rex comes with a skill that teaches agents to use its CLI. Claude can open a tab, split a pane, type into it and read what's on the screen. So it doesn't just write the feature and wish me luck. It opens a throwaway session, tries the thing, looks at the result, fixes it, and cleans up after itself. While still working on the feature.

Take `prefix l`, jump to the last tab. It worked, somewhat. Then it didn't work at all. Claude ran the action in another session while tracing Rex's events, added temporary logging, reloaded, and tried again.

Turned out that Rex's server was switching tabs just fine. The app just wasn't showing it. From where I was sitting, nothing happened. From where Claude was sitting, everything did.

About ten minutes in, my full bug report was: "success!!1".

To be fair, agents could drive `tmux` too. But here it comes in the box, and it's the part I'd miss the most if I went back.

## The Elephant in the Terminal

Rex is free, but it isn't open source. `tmux` is. Ghostty is. I like my tools open, so that stings a bit.

And a terminal isn't just any app. Every command, every ssh session and every secret I accidentally `cat` goes through it. So I read the boring pages:

- **Privacy:** they say there's [no telemetry](https://www.superlogical.com/rex/docs/security/privacy), and list every connection Rex makes. Lovely. One of them is a daily update check that you can't turn off. And with `tmux` I could go and check the code. Here I take their word for it.
- **The license:** it's [revocable, and promises no support or maintenance](https://www.superlogical.com/terms). Open source projects don't promise support either, but nobody can take back the version you have, and anyone can fork it.
- **The future:** they say Rex is [free and always will be](https://www.superlogical.com/updates/rex-available-to-everyone). I hope so, but it's a [funded startup](https://www.superlogical.com/vision), the license is still revocable, and I have no idea what the business model will be.

What makes me OK with it, for now, is the team's open source track record, and that I kept the way out open. My muscle memory is still `tmux` shaped. My `tmux` config is still in the repo. And my sessions are still plain `tmuxp` YAML.

Which brings me to the dog.

## Rex Much P

Back in 2020 I wrote about [how I use `tmuxp`](/2020/02/17/how-to-use-zsh-and-tmuxp-to-speed-up-your-day-to-day-workflow/): one YAML file per type of project, one short command, and all the windows and panes are up. I still work like that, only the panes have changed:

```yaml
session_name: "${OPENSOURCE_APP}"
start_directory: "~/Code/Opensource/mine/${OPENSOURCE_APP}"
shell_command_before: fnm use
windows:
- panes:
    - :e
  window_name: editor
- panes:
  - claude-personal
  - codex
  window_name: all-ze-ais
- panes:
  - npm run dev
  window_name: server
```

I wasn't going to rewrite those for a terminal I'd known for an hour. So we replaced the loader instead of the files, and open sourced it for everyone to use.

[rex-tmuxp](https://github.com/erikzaadi/rex-tmuxp) opens your existing `tmuxp` sessions in Rex, unchanged. There's a picker inside Rex, which asks for any variable the file needs, and a command line version called `rexp`. If the session is already running, it switches to it.

My shortcuts moved in too. `wo`, for work projects, has been with me since that 2020 post, and has since had kids: `owo` for open source projects and `pwo` for presentations. They still work from the shell, but now they're also actions in Rex's command palette:

{{< paddedimage "/images/rex-much-p/owo-palette.png" "Typing owo in the Rex command palette, which finds owo: Open Source Project and wo: Work Project" "50%" >}}

Pick one, and you get a list of the matching projects:

{{< paddedimage "/images/rex-much-p/owo-picker.png" "The owo picker, listing my open source projects" "50%" >}}

Each one is a few lines of Lua, since the plugin lets you open a session file from your own actions:

```lua
rex.action{
  name = "owo",
  title = "owo: Open Source Project…",
  run = function()
    -- names() is a tiny helper that lists directories
    local app = rex.ui.pick{ title = "owo", items = names("$OPENSOURCEDIR/mine/*(-/N)") }
    if app then tmuxp.open("opensource", { OPENSOURCE_APP = app }) end
  end,
}
```

Same YAML as above, no tab completion needed. And yes, I'm aware of what `owo` looks like.

It covers the common parts of `tmuxp`, not all of it. The README has a table of what works, and also ASCII art of a dog.

The picker is called "Open {tmu,re}xp Session…". If you just expanded that in your head, we should be friends.

It's MIT licensed, so at least one part of my new terminal setup is open source. If you have a pile of `tmuxp` files and want to give Rex a go, [fetch](https://github.com/erikzaadi/rex-tmuxp).

## Two Days In

This isn't a verdict. Two days against 15 years or so isn't a fair fight, and I'm sure my fingers have more surprises for me.

But I'm staying for now. It's smooth, Claude can see what I see, and I haven't started `tmux` since.

And if it all goes extinct one day, I still have my YAML.

Either way, I'm keeping my laptop's `tmux` sticker.

Yours truly, Erik, a ~~`tmux`~~ `{tmu,re}x` addict.

P.S. This post was written in a Rex pane, ofc.
