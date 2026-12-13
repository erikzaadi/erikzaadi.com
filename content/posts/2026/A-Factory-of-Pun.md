---
title: "A Factory of Pun"
subtitle: "Ten-acious by design"
date: 2026-12-13T10:00:00+02:00
tags: ["ai", "software-factory", "port", "dnd", "side-projects", "open-source"]
description: "Software factories are my day job and my favorite talk topic. When Claude Duet came out, I built a tiny one for my kid's open source D&D app: four merged PRs on day one, plenty of puns, and a lot of me typing \"run the factory\"."
draft: false
image: "/images/a-factory-of-pun/factory-of-pun.jpg"
toc: false
---

### TL;DR

At [Port](https://port.io) we're all in on software factories. When [Claude Duet](https://claude.com/blog/claude-duet) came out, I wanted a personal one too, for the D&D app I built with my kid. Ideas go in, small issues come out, I add an `approved` label, and a routine turns the issue into a PR. The first feature redesigned itself four times before a line of code got written, the first run fell flat on its face, and then it shipped four PRs in an hour. As long as I kept typing "run the factory". Ofc.

---

{{< paddedimage "/images/a-factory-of-pun/factory-of-pun.jpg" "A dad and a kid inspecting a tiny desktop factory line carrying D&D dice and issue cards" >}}

## Occupational Hazard

I've been on a bit of a software factory kick. I've talked about it [a lot](/slides/), EVEN ALOT: demystifying software factories at the AI Agents Community meetup with [Daniel Sinai](https://sinai.blog/), the agentic SDLC platform at DevOpsDays Lima, and how we build Port with Port at PortCon.

The day job doesn't help. I work at Port, and Port is all about software factories too. We just [announced Factory Lines](https://www.port.io/blog/announcing-factory-lines-in-port): work items move through stages, workers (agents, workflows or people) handle each stage, and checkpoints between stages decide what moves on. Or, the way we put it: a playbook the agent can't skip.

So yes, factories are kind of my thing. This post isn't another talk, though.

When [Claude Duet](https://claude.com/blog/claude-duet) came out, I wanted to feel it from the other side: no platform team, no org-wide guardrails, just me, a side project and an assistant I text from my phone. A factory of one. Well, a factory of pun, as you'll see.

## The Raw Material

The side project is [dnd-fam-ftw](https://github.com/erikzaadi/dnd-fam-ftw), the AI dungeon master I built because [my kid didn't want to DM](/2026/04/08/my-kid-didnt-want-to-dm-so-i-built-one/), and then [kept upgrading](/2026/06/01/the-ai-dm-gets-an-upgrade-what-happened-after-the-first-session/).

It's free to play, [open source](https://github.com/erikzaadi/dnd-fam-ftw) (AGPL), and tuned for short family evenings. Pick heroes, play a story, done before bedtime. No DM required, no prep, no one stuck reading the rulebook. If you've got a party but no dungeon master, [roll for initiative here](https://dnd-fam-ftw.erikzaadi.com): sign-up is just your email, and the GET ME ROLLIN' button does the rest.

And because I can't stop over-engineering: there's a hands-free car mode with voice, you can play from Claude, Codex or Cursor over MCP (the server stays the DM, your assistant just rolls with it), and there are easter eggs. I'm not telling you where.

After a chat with my kid, the next big ask was obvious: heroes should grow over time.

## The Line

The plan was a proper factory line:

1. **Idea in:** I text an idea, usually half-formed, usually from the couch.
2. **Issues out:** Claude reads the code and drafts small issues, one PR each, with a "done when" line.
3. **Checkpoint:** nothing gets built until I add the `approved` label. That label is the only gate, and it's mine.
4. **Build:** a scheduled routine, Sunday to Thursday at 8:45 and 16:45, picks up approved issues and opens PRs. CI runs on GitHub Actions.
5. **Review:** I merge, or I don't.

Translated to Port speak: issues are the work items, the label is a human approval checkpoint, and the coding task is the worker. Squint and it's a factory line.

Spoiler: I ended up squinting a lot.

## Ten Minutes, Four Redesigns

The fun part happened before any code. The first draft for hero progression was the textbook version: XP, levels, more stats.

Then the redesigns started, all by text:

- **Long-lived sessions only.** We want to keep the casual dads, ahem, casual.
- **Not stats, gear.** Stats capped at 5 plus level-ups means someone rolls 20 every turn. Gear with quirks like +2 fire damage hits damage, not the roll, and plugs into the resistances enemies already have.
- **Not gear, traits.** Class and race are free text in the app, so the AI offers three traits that fit the hero, and the backend keeps the numbers honest.
- **At least one trait helps the team.** Healing, buffs, upgrading a teammate's item. The game is about collaborating, so the level-up offers should be too.
- **Level gates from DM Prep.** You gotta be at least level 3 to enter the mansion. The door just won't budge until you're ready.

That came out as a parent issue and four small ones, plus two more for the DM Prep tie-in. GitHub calls [#5](https://github.com/erikzaadi/dnd-fam-ftw/issues/5) the parent issue, but let's be honest: the kid raised it, so the parent with the issue is me. Oh, and max level needed an EXTREMELY PUNNY NAME. Out of Big Ten Energy, Legend-dairy, Ten Outta Ten and Ten-acious, the kid and I agree: Ten-acious wins hands down.

{{< paddedimage "/images/a-factory-of-pun/level-up.gif" "Scott Pilgrim leveling up with a flaming sword" >}}

## First Run, First Faceplant

I labeled #1 `approved` and hit run.

Nothing. The scheduled run couldn't reach the repo, because the repo was attached to the channel's coding tasks, not to the routine. Fixed that. Second try: scheduled runs can't start coding tasks at all. The factory had a gap exactly where the worker was supposed to stand.

So the schedule got demoted to a daily 8:46 reminder, and the factory's real trigger became me, texting "run the factory". Which is, funnily enough, a takeover: the agent got stuck, a human stepped in. We built takeovers into Factory Lines on purpose. I just didn't expect to *be* the trigger by 10 AM on day one.

## Run the Factory. Run the Factory. Run the Factory.

Once it ran, it actually ran. In about an hour:

- **#1 split itself.** The first run looked at [#1](https://github.com/erikzaadi/dnd-fam-ftw/issues/1), decided it would land well over 300 lines, and split it into four sub-issues ([#8](https://github.com/erikzaadi/dnd-fam-ftw/issues/8) to [#11](https://github.com/erikzaadi/dnd-fam-ftw/issues/11)) instead of writing one giant PR. A parent issue with child issues with grandchild issues. The parent issue jokes write themselves.
- **Four PRs, all merged:** [storing level and XP](https://github.com/erikzaadi/dnd-fam-ftw/pull/12), [awarding XP](https://github.com/erikzaadi/dnd-fam-ftw/pull/13) (25 per fight, 75 per finale, 100 per chapter), [keeping levels when heroes get imported](https://github.com/erikzaadi/dnd-fam-ftw/pull/14), and [the XP bar in the character popup](https://github.com/erikzaadi/dnd-fam-ftw/pull/15). All green.
- **One false alarm.** I was sure we weren't running tests on PRs and asked for a quick fix before merging. Turns out CI was there all along. No shame needed, says my assistant. Some shame remains.

And every step of it was me. Approve #8, "run the factory". Approve #9, "run the factory". Wait for CI, "run the factory". I typed that phrase so many times it's now a reflex.

{{< paddedimage "/images/a-factory-of-pun/factories-everywhere.png" "Buzz Lightyear showing Woody: software factories everywhere" >}}

## The Merge Button Problem

Then I wanted the obvious next station: approve a PR on GitHub, and the factory rebases and merges it.

Nope. The factory opens PRs with my own GitHub token, so every PR is technically mine, and GitHub won't let me approve my own PR. On top of that, main had no branch protection, so nothing would have stopped a red PR from merging anyway.

The workaround is, you guessed it, another manual step: a `merge-ok` label, or me typing "merge #13". Branch protection goes on my "when I'm back on my Mac" list, next to regenerating the README screenshots, which the factory couldn't do from where it runs either.

## What I Learned So Far

**The checkpoint was the best part.** All the real design work, the gear to traits to team support saga, happened before the `approved` label. The cheapest PR is the one you redesign in chat.

**Small issues pay off.** The factory splitting #1 on its own was the moment it felt like a factory and not a chatbot with git access. Small PRs also mean reviewing from a phone is actually possible.

**But wow, it's manual.** Triggers, approvals, merges, branch protection, screenshots: every station between "idea" and "merged" needed me to push the button. It's less a factory line and more a very enthusiastic intern I text "go" to. I genuinely miss the Port magic: triggers that fire on their own, checkpoints that know who approved what, and a merge gate that isn't a label I made up at 10:55.

Would this have taken way less time to set up in Port? Ofc. But I can't always pamper myself. I wanted to feel the pain we're solving, so I could really see the value we're bringing. Bonus perk: this factory line is open source. [PRs welcome](https://github.com/erikzaadi/dnd-fam-ftw). The cool kids' factories, like [Astro's](https://blog.cloudflare.com/astro-issue-triage/) and [the AI SDK's](https://vercel.com/blog/building-a-software-factory-for-ai-sdk), say [PR not welcome](https://latent.space/p/pr-not-welcome). Mine is too small to be picky. Just know that the `approved` label is mine.

And if code isn't your thing, [come play](https://dnd-fam-ftw.erikzaadi.com). Ten-acious is coming down the line, and the factory is always hiring. Well, adventurers. The pay is in XP, and the puns come out of the box.

P.S. This post came off the same kind of line: drafted with [Claude Duet](https://claude.com/blog/claude-duet) in a chat, puns and all, and only pushed to git when I wanted a preview. That part was super smooth. No "run the blog" required.
