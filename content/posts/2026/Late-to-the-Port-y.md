---
title: "Late to the Port-y"
subtitle: "Co-presenting as a pull request"
date: 2026-12-01T09:00:00+02:00
tags: ["presentations", "slidev", "ai", "port", "open-source"]
description: "I joined Mor Paz's PortCon 2026 talk when all we had was an idea. We built it in a shared Slidev repo with full-blown CI, and the talk kept sending features back to my presentation skill."
draft: true
toc: false
image: "/images/late-to-the-port-y/fusion-recursion.jpg"
---

### TL;DR

I joined [Mor Paz](https://www.linkedin.com/in/mor-paz) on a [PortCon](https://portcon.port.io/) 2026 talk very late, when all we had was an idea. We built it like software: a shared [Slidev](https://sli.dev) repo, pull requests, a preview per PR. Along the way, the talk kept sending features back to my [presentation skill](https://github.com/erikzaadi/nerdalicous-presentation-skill).

---

{{< paddedimage "/images/late-to-the-port-y/fusion-recursion.jpg" "Yo dawg, we heard you like fusions, so we put a fusion in your fusion" >}}

The talk is called "How We Build Port with Port". It's about how [Port](https://port.io)'s own R&D runs on Porternal, our internal Port. Yes, there is a yo dawg meme. Indeed mandatory.

{{< youtube UbR5VgW8A88 >}}

[PortCon](https://portcon.port.io/) was on November 17 and 18 at SHACK15 in San Francisco. The first commit of our deck is from October 18, a month to the day before the main conference day.

## An Idea and a Skill

When I joined, there was an idea: the short description of the talk on the conference site. That was it.

What I did have was a skill. I'd just published a post about [turning my talks into an agent skill](/2026/10/14/skill-issue-i-turned-my-talks-into-an-agent-skill/), and four days later the first commit of the new deck landed:

> Initial rough skill output

The "rough" is doing honest work there. The very next day's commits rewrote most of it.

## Slides, but Make It CI

A talk with two presenters usually means a Google Slides link and two people politely avoiding the same slide. We had a repo, so we used it like one:

- **Pull requests.** "Narrative coherence pass" is a real PR title.
- **A preview per PR.** Every PR got its own build of the whole deck on GitHub Pages, and a bot comment with the link. `main` was always the current talk.
- **Agents as contributors.** An `AGENTS.md` told them how to work on the deck. 25 of the 102 commits are authored by Cursor or Claude directly.
- **Port MCP for the numbers.** A talk about running R&D on Porternal needs real numbers from Porternal. So the Port MCP server kept feeding us the correct ones (bugs, tasks, deployments, preview environments), and `AGENTS.md` told the agents to look them up instead of guessing. We built a talk about building Port with Port, with Port.
- **A TODO.md** for open story holes and missing data.

That's 102 commits in 30 days. Over-engineered for a slide deck? Ofc. But we gave a talk about every PR getting its own environment, from a deck where every PR got its own environment. Yo dawg.

The commit messages tell the story better than I can:

> Some progress :(
>
> Oh dear take 123123
>
> ZOMG PROGRESS
>
> Gromit it is

We even worked on it with a Grok bot and Claude, not from the Mac, but from the phone. T'was a crazy experience. (If you read [Traffic is the Best Editor](/2026/11/05/traffic-is-the-best-editor/), you saw this coming.)

Working with Morpi is always a blessing. Working in commits? Even BETTAH.

{{< paddedimage "/images/late-to-the-port-y/man-of-culture.jpg" "Ah, I see you're a man of culture as well." >}}

## Who's Talking, Anyway?

We kept changing the speaker turns as the content evolved.

Our notes had handoff lines, as in `Handoff (Erik → Mor)`. But we weren't sure we'd even have speaker notes at the conference itself.

So here's my favorite feature of the whole thing. Look at the top corners:

{{< paddedimage "/images/late-to-the-port-y/handoff-marks.png" "Tiny squares in the top corners, magnified below. Left: me, talking now. Right: Mor, up next." >}}

Left is who's talking now, right is who talks next. Black is me, blue is Mor. A cue for the two of us, not for the audience, and it works even when all you can see is the slide.

The marks are read from the handoff lines in the speaker notes, so there's nothing extra to maintain. Press `h` and they're gone.

The git log has the timeline: a commit called "Dry run at Palo alto", and less than four minutes later, the corner marks. Seventeen minutes after that they were in the skill. The next day they also learned to follow us when we swap mid-slide, click by click.

About that next day. The last two commits to the deck landed on November 17, at 16:32 and 16:33 San Francisco time, the day before the main conference day:

> missing slide-top
>
> Refresh bug-resolution numbers from Mor (25% / 20% / 11%)

The first went straight to `main`, as one does. Its deploy was cancelled 51 seconds later, because the second one landed on top of it. And at 16:45, with the conference already running, I was committing the click by click marks to the skill. Priorities :D

## The Talk That Kept Giving Back

The marks weren't the only thing that went home. Building one real deck under a real deadline turned out to be a great way to find out what the skill was missing. These came back to it, or grew up alongside the deck:

- **Rehearsal video.** The deck as an MP4, narrated by the rehearsal audio, clicks and GIFs included.
- **`ScreenFocus`.** Product screenshots on a slide shrink into mush. This zooms to one region per click and blurs the rest.
- **PR previews for decks.** The skill's hosting notes include the scar tissue from our own Pages deploys colliding when two pushes landed seconds apart.
- **Cloud sessions.** Exporting a deck from an agent that isn't running on your laptop.
- **Slidev's MCP server.** So agents can talk to the running deck instead of guessing.

In [the skill post](/2026/10/14/skill-issue-i-turned-my-talks-into-an-agent-skill/) I wrote that testing a skill on a real deck beats reviewing it, every time. Turns out testing it with a co-presenter beats testing it alone.

## What I Still Don't Have Figured Out

How I managed to pull off this talk while being sick :D

I usually have a proper gist for this section. Not this time.

---

Huge thanks to Mor, the chad to my dad, for being a partner in crime and putting up with my jokes :D

Here's the deck. Right click, *Enter Presenter Mode*, and you get our notes too:

{{< slides how-we-build-port-with-port >}}

The skill is at [github.com/erikzaadi/nerdalicous-presentation-skill](https://github.com/erikzaadi/nerdalicous-presentation-skill). Wild puns may be ported in without approval.
