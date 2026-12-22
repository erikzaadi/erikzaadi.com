---
title: "Factory Reset"
subtitle: "From \"run the factory\" to 237 pull requests"
date: 2026-12-21T15:00:00+02:00
tags: ["ai", "software-factory", "port", "dnd", "side-projects", "open-source", "mcp"]
description: "Nine days after A Factory of Pun, the factory runs without me typing \"run the factory\": a GitHub Action, four harnesses sharing one AGENTS.md, risk-based auto-merge, a family QA night, and D&D in Hebrew and Swedish over MCP."
draft: false
image: "/images/factory-reset/issues-burnup.png"
toc: false
---

### TL;DR

[Last time](/2026/12/13/a-factory-of-pun/) my software factory had exactly one trigger: me, typing "run the factory". Nine days later it has a GitHub Action, a queue, four harnesses taking issues the same way, risk labels that decide what merges by itself, and a draft release that writes the changelog. 238 issues, 237 pull requests, 14 releases, zero open PRs. The family did a QA night, the kid wrote his hero in Hebrew, and it turns out MCP is the cheapest i18n I've ever shipped. Factory reset, ofc.

---

{{< paddedimage "/images/factory-reset/issues-burnup.png" "GitHub issue burn-up chart: flat until December 12, then climbing to about 238 issues by December 21" >}}

## Previously, on A Factory of Pun

Quick recap: I built a tiny factory line for [dnd-fam-ftw](https://dnd-fam-ftw.erikzaadi.com), the AI dungeon master I made with my kid. Ideas in, small issues out, an `approved` label as the only gate, and then... me. The scheduled run couldn't start coding tasks, so the factory's real trigger was a guy on a couch typing "run the factory" over and over.

The post ended with a list of manual stations: triggers, approvals, merges, branch protection, screenshots. Every station needed me to push the button.

So naturally I spent the next week firing myself. From the trigger, anyway.

## The Numbers

Nine days, give or take:

- **238 issues** opened since December 12, one of them still open.
- **237 pull requests** closed, 226 of them merged, **0 open**.
- **242 items** in Done on the project board.
- **14 releases**, from v0.4.11 to v0.16.0.

{{< paddedimage "/images/factory-reset/prs-closed.png" "GitHub pull requests: 0 open, 237 closed" "50%" >}}

{{< paddedimage "/images/factory-reset/board-done.png" "The project board's Done column with 242 items" "50%" >}}

Look at that burn-up chart again. The green line (open) and the purple line (done) barely come apart. Issues didn't pile up waiting for me. They got built about as fast as I could think them up, which says more about the factory than about my thinking speed. Then there's a flat bit around December 18 to 20. That's the weekend, the family game night and me, sleeping. Even factories need a lights-off shift.

## Firing Myself (as the Trigger)

The fix for "scheduled runs can't start coding tasks" was to stop asking a chat to be a scheduler, and move the factory to where the code lives: a [Claude Factory GitHub Action](https://github.com/erikzaadi/dnd-fam-ftw/blob/main/.github/workflows/claude-factory.yml). It landed on December 13, the same afternoon the first post went up.

How it works now:

1. **Approve:** I move an issue to Todo on the board. That's the only gate, and it's still mine. The `approved` label still works too, but by now it's legacy.
2. **Queue:** the workflow adds a `factory-queued` label. Only my approvals count, and an issue moved out of Todo leaves the queue.
3. **Build:** one build at a time, oldest approval first. Claude reads the issue, builds it on a branch and opens a PR with `Closes #N`. It never merges, tags or deploys.
4. **Next:** a successful build kicks off the next one, and a picker runs every 15 minutes as a backup.
5. **Ping:** Pushover tells me when a build starts, fails, or a PR is ready.

No API key lives in the repo. The Action uses Anthropic workload identity federation: the run's GitHub OIDC token gets exchanged for access, so there's no secret to leak, rotate or forget about. The repo variables are just IDs.

And because the repo is public, the factory is a bit paranoid on purpose. Anyone can comment on an issue, so the factory reads the issue plus *my* comments only. It can't touch the files that decide what npm runs (package.json, lockfiles, .npmrc). Issues that touch workflows, deploy scripts, terraform or settings get a `no-factory` label and are built by hand. A factory that happily builds whatever a stranger wrote in a comment is not a factory, it's a supply chain incident with extra steps.

## First Run, Second Faceplant

{{< paddedimage "/images/factory-reset/facepalm.png" "A big green orc in dark armor and an elven wizard side by side, both doing a dramatic facepalm" >}}

Remember the first faceplant? Here's the sequel.

On day one, the factory stopped building. Not a bug, not a flaky test: the Anthropic account ran out of credits. I had about 4 dollars in there, and they emptied FAST. Turns out a factory that actually runs, actually spends.

The fix is one of my favorite bits of the workflow. A build that fails on credits puts its issue back in the queue and pauses the factory with a `factory-paused` label. While paused, every run first makes a tiny one-turn test request with no tools. When that works, it removes the label and builds as usual. Top up credits, and the factory resumes itself within 15 minutes. Pushover says once when it pauses and once when it resumes, not every 15 minutes. Ask me how I know that matters.

{{< paddedimage "/images/factory-reset/insert-coin.gif" "Arcade screen flashing: Game over, insert coins to continue" "50%" >}}

## One Repo, Four Harnesses

Here's the part I didn't plan: the Action ended up building only 20 of the merged PRs. Most of the work came from everywhere else.

- **Claude Duet threads**, from my phone. "Take all under 214." "Please take 376, 3 to 4 sub-issues at a time." "Merge on green."
- **Claude Code** on my Mac, for anything that needed my machine.
- **Codex**, for a few issues, because I wanted to see how it handles the same repo.
- **The Claude Factory Action**, for the queue.

Four harnesses on one repo is a great way to build the same thing twice. So the repo got an [AGENTS.md](https://github.com/erikzaadi/dnd-fam-ftw/blob/main/AGENTS.md) with one "Taking an issue" section that every harness follows:

1. **Check it:** closed, assigned, already has a PR, or queued for the factory? Stop.
2. **Claim it:** move it to In progress before writing code, and add a runner label: `runner:factory`, `runner:duet`, `runner:claude-code`, `runner:codex`.
3. **Build it** small: past about 300 lines, stop and suggest sub-issues.
4. **Run the checks**, open the PR with `Closes #N`, and let the board follow the PR.

The runner labels are just a record of who did what. Since the convention started on December 16, Duet claimed 35 issues, Claude Code 29, Codex 24 and the Action 13.

My favorite moment: a Codex PR failed two backend tests. Claude Code on my Mac looked at it, wrote a handover note (what failed, what it ruled out, what to run next, what not to touch), and I pasted it into Duet on my phone. Duet reran the job, confirmed it was a slow runner, merged the PR and filed an issue to make the two tests sturdier. Which the factory then built. Three harnesses, one bug, zero of them stepping on each other. That's the whole point of a convention.

So who gets what? For the dnd app, Claude Code has been my main harness so far. Codex gets the jobs that are more about OpenAI API interactions, like the image models. And Duet gets anything I don't need an open computer for. And maxxing on the tokens, ofc.

## Risk Labels: The Merge Button Problem, Solved-ish

Last time I couldn't approve my own PRs, and main had no branch protection. Both got fixed, just not the way I expected.

Main now has a "Merge to main" ruleset that requires Lint and Test to pass. And every PR gets a risk label computed from its diff by a [small script](https://github.com/erikzaadi/dnd-fam-ftw/blob/main/scripts/risk-level.sh):

| Level | Typical changes | Without me |
| --- | --- | --- |
| Low | frontend, copy, docs, tests | merges by itself on green |
| Medium | game logic, AI prompts, new routes or MCP tools | waits for me |
| High | persistence, migrations, sign-in, OAuth, package.json, workflows, deploy, terraform | waits for me |

A new table or column is high no matter where it lives, more than about 300 lines bumps it a level, and a PR from a fork always waits. The builder may raise a level, only I may lower it. A `hold` label stops anything.

The first draft wanted an extra token for GitHub's auto-merge, and I wasn't comfortable adding one. So a small job merges green low-risk PRs itself with the built-in Actions token. Catch: merges made with that token don't trigger other workflows, so the first bot-merged PR merged fine and left its issue open. Fixed the same evening: the job now closes the issue, checks its parent and deletes the branch itself.

In Port speak: the risk label is the checkpoint, and the checkpoint knows what it's guarding. I said last time I missed "a merge gate that isn't a label I made up at 10:55". It's still a label. But at least the label is computed now.

## The Changelog Writes Itself

Releases were the other manual station. Now every merged PR adds itself to a running draft release, grouped by parent issue, features and CI apart. When I'm happy, I publish the draft, and that's the release. The changelog is a side effect of the factory doing its job, which is the best kind of changelog: the one nobody had to remember to write.

## PRs Welcome (For Real This Time)

I said PRs welcome last time. Then I looked at the repo with a stranger's eyes and realized "welcome" needed some furniture. So:

- **[CONTRIBUTING.md](https://github.com/erikzaadi/dnd-fam-ftw/blob/main/CONTRIBUTING.md)** that says what the project is, and what it's not trying to become.
- **`npm run dev:mock`:** play locally with no API key and no cost, with canned narration.
- **A "Taking an issue" for people:** comment, wait for me to assign it, so nobody (person or AI agent) builds the same thing twice.
- **A code of conduct, a security policy** with private vulnerability reports, Dependabot, least-privilege tokens and pinned actions in every workflow.
- **Outside contributors get thanked** in the release notes, automatically.
- **An issue refiner:** I add `needs-refining` to a vague issue, and it drafts a proper one in a comment for me to copy from.

The fun part: every one of those went through the factory too. The factory built its own front door.

Outside contributors so far: zero. Which means the thank-you job has never run. Be the first, I dare you.

{{< paddedimage "/images/factory-reset/build-it.gif" "Field of Dreams: a man alone in a cornfield, with the caption: If you build it he will come" >}}

Did I over-engineer the welcome mat before a single guest showed up? Ofc I did. The front door has a risk label, a code of conduct and an automated thank-you note, and the doorbell has never rung.

## QA Night at Home

Then came the real test: the family.

The kid, the missus and I sat down to start a long-lived campaign. I created it from Duet over MCP: a jungle planet called Marmorek, ancient temples, a trader, a riddler and three fights. The party:

- **[TheCrimsonsShadow](https://dnd-fam-ftw.erikzaadi.com/hero/aTj75wCGvI5AnNPsQ2v2Wd51gTsHXjBQbvB--EkZPH0):** the kid's hero, a blue goblin trickster, 89 cm tall, born on the sun but always cold on other planets. He can fly, but only over trash cans. His dog Shake Shack was born on an ice planet but is always hot.
- **[Kerfufalawach](https://dnd-fam-ftw.erikzaadi.com/hero/hqGrUMlEpbaQGAPtmbbSA5yDNEtfTxQaKZ57YWLVbv8):** the missus, an elven wizard-scientist who can make a perfect tone, except she forgot how.
- **[Pundemic](https://dnd-fam-ftw.erikzaadi.com/hero/_zeeftmTPQHosIZe9XYa39z3lhtiyduM24C_mVlwfXE):** me, an orc. Dad puns are his class feature.
- **[Skippy](https://dnd-fam-ftw.erikzaadi.com/hero/obzGezWX4QM91OEF9KcVUlEyL-cxaBjDosLyfqG2lDY):** our real-life cat, energetic, chaotic, red-haired, and somehow the party healer.

The kid described his hero in Hebrew, and that went straight into the campaign. No translation step, no form. Hold that thought.

We played on the TV, and the feedback came in hot:

- **Too much text.** Turns should be 2 to 3 sentences in easy English, with a grand verbose mode, off by default.
- **Stop asking.** The question at the end of every narration got old fast.
- **Typing effect,** that keeps pace with the voice.
- **No continuity.** This one annoyed the kid the most. Every scene picture was its own little world: a new place, new light, and heroes that looked nothing like their own portraits from one turn to the next.
- **No pictures at all.** The MCP created the campaign text-only by default, and turning pictures on later didn't paint the heroes.

Twelve minutes later that was 10 issues, plus 5 more for sharing an adventure before it's finished. And every one of them was closed before the night was over:

- **Narration:** short and plain by default, a "grand narration" switch for when you want the epic version, no question at the end of every turn, and new text typed out on screen in step with the voice.
- **One look per hero:** each hero gets one fixed look, used for the portrait and for every scene picture, and the portraits go along as reference pictures.
- **The place stays the place:** each scene picture carries the location and the light over from the last one, so the temple doesn't turn into a beach between two turns.
- **The right hero in the picture:** the scene shows the hero who just acted, not the one who's up next.
- **Missing portraits:** turning pictures on halfway now paints the heroes who never got one.

The kid filed the bug report by sighing loudly at the TV. The factory had the fix merged before his bedtime. Okay, slightly after.

Earlier that evening, before we even sat down, I'd had one more idea: let a party member be played by the AI, so a family of three can still bring a tank. That idea came in at 6:33 PM and was a parent with 7 sub-issues a few minutes later. By 10:17 PM every one of them had merged on green: an AI hero takes its own turn after a 5 second countdown, on the website, in car mode and in the terminal, and saying "go" makes it act right away. And no, those hours weren't CI. We were busy with the D&D night, dinner and a movie, and the factory just kept going in between.

That's the loop I wanted from the start: play, complain, file, build, play again. The kid is the product manager, he just doesn't know it yet.

Want to see how it's going? [Follow Marmorek's Lost Temples](https://dnd-fam-ftw.erikzaadi.com/story/GHANHZoRo6ONUTtuMTW45i-M5J0svjQHqrhR9pBPgps) while we play it.

{{< paddedimage "/images/factory-reset/qa-night.png" "A family on a couch, seen from behind, playing a fantasy game on a TV with a blue goblin, an orc, an elf and a red cat on screen" >}}

## MCP: The Gate to i18n

Back to that Hebrew.

[dnd-fam-ftw](https://dnd-fam-ftw.erikzaadi.com) is an English app. I can read Hebrew and Swedish, and my kid writes in Hebrew, but I've never built i18n into it and I wasn't planning to. Translation is a rabbit hole: every string, every prompt, every right-to-left layout bug.

But over MCP, the game server is the DM and the assistant is just the narrator's voice. The server sends each turn's story as plain text, and the client retells it to the player. So I asked Duet to read the latest turn back in Hebrew and Swedish. It did, hero names and dice intact, and the story didn't move.

{{< paddedimage "/images/factory-reset/three-languages.jpg" "A game turn where TheCrimsonsShadow's spell backfires, read back in Hebrew and Swedish" >}}

Hebrew and Swedish, straight from the assistant. The hero names stay in English, which is exactly what you want when the kid yells his goblin's name at the TV.

The server didn't change. Zero strings translated, zero RTL bugs. The kid can describe his goblin in Hebrew, the server keeps the game honest in English, and his assistant tells him the story in Hebrew. MCP turned out to be a gate: the server owns the rules, the client owns the language.

Two small catches:

- **The server says "present server narration faithfully".** A careful client may read that as "stick to English". One line that allows translation, with names and rolls kept as they are, fixes that.
- **Voice is turn by turn.** Each turn arrives whole, so a live voice session pauses a beat while it translates. Close to real time, not real time.

Getting there meant connecting more clients. ChatGPT needed a small sign-in fix on my side first (it signs in a bit differently from the others), and then both ChatGPT and Gemini played the game just fine. It worked great.

**Update, the next morning:** I tried a voice-only session with ChatGPT as the host, hands-free, stuck in traffic. Fifteen turns, no screen. The dice stayed the server's: Putwick's critical fire bolt was a real 19. And the narration voice got really excited and into it, especially around each roll, building up to the success or the fail. It was truly EPIC.

{{< paddedimage "/images/factory-reset/epic-critical.gif" "Comic Book Guy from The Simpsons" >}}

I started in Hebrew, switched to English, then asked for Swedish (in Hebrew, mid-sentence), then went back to English, and the game never lost track of a single hit point. I even had it ask the DM for the enemy's weak points.

{{< paddedimage "/images/factory-reset/voice-orb.gif" "Star Trek crew talking to the ship computer" >}}

Why have a traffic jam when you can have a dungeon jam?

{{< paddedimage "/images/factory-reset/morning-traffic.gif" "Heavy morning traffic on a highway" >}}

Next up is an MCP Apps turn card: narration, dice, HP bars and action buttons drawn right inside the chat, so it feels like a game and not a transcript.

## What I Learned (Round Two)

**The bottleneck moved.** Last time the bottleneck was triggering. Now it's deciding: which issues to approve, which risk levels to trust, what the kid actually meant by "too random". That's where I want to be.

**Conventions beat harnesses.** [AGENTS.md](https://github.com/erikzaadi/dnd-fam-ftw/blob/main/AGENTS.md) did more for this factory than any single tool. Once "taking an issue" meant the same thing everywhere, it stopped mattering which assistant took it.

**Make the safe path the automatic path.** Low risk merges by itself, high risk waits for me, credits running out pauses instead of failing. Every guardrail I added made the factory faster, not slower, because I stopped babysitting it.

**Still not fully lights-out.** Workflows, deploy scripts, terraform and new packages stay `no-factory`. Releases are mine to publish. I'm fine with that: those are the checkpoints that should have a human on them.

Would this have been easier in Port? HELLZ YEAH. But building it by hand taught me exactly why Factory Lines has checkpoints, risk and takeovers as first-class things. I hit every one of them on a side project in nine days.

So yeah, [come play](https://dnd-fam-ftw.erikzaadi.com), in English, Hebrew, Swedish OR KLINGON. Your assistant does the talking, the server does the dice. And if you want to be the factory's first outside contributor, [the door is open](https://github.com/erikzaadi/dnd-fam-ftw/blob/main/CONTRIBUTING.md). Moving cards to Todo is still my job, though.

P.S. Same as last time: this post was drafted in [Claude Duet](https://claude.com/blog/claude-duet), from the same chats that built the features. No "run the blog" required. Again.
