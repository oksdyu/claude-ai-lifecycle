# reddit: what people say about claude.ai (r/ClaudeAI, Dec 2025 → Dec 2026)

method: old.reddit search on r/ClaudeAI, top of the last year, 14 queries (switching, new users, cancel, limits, memory, refusals, daily use), then top comments of 12 threads. points / comments as of 2026-12-09.
caveat: r/ClaudeAI skews to coders and power users; quiet free users who left aren't here. Threads end with an auto TL;DR the mods' bot writes; quoted where it summarizes the room.

## 1. limits are the switcher's first shock
- "Dear Anthropic: the ChatGPT refugees are here. Here's why they'll leave again." 1,804 pts / 487 comments, 2026-03-19, [/r/ClaudeAI/comments/1rxle6k/](https://old.reddit.com/r/ClaudeAI/comments/1rxle6k/)
  - "Most of us don't fully understand tokens yet ... we have ZERO knowledge about 'tokens'"; doubled-usage promo hid the real limits; "Max at $100 is ... an $80 cliff with nothing in between"
  - top reply (233): "If you came for chatting, use haiku or sonnet. Why burn Opus"
- "Get ready for barrage of complaints from new users" 553 / 128, 2026-03-01, [/r/ClaudeAI/comments/1rhzfne/](https://old.reddit.com/r/ClaudeAI/comments/1rhzfne/)
  - predicted: hourly and weekly limits, Opus burns tokens, "how do connectors work?", "how to set up work environment"
  - 324 pts: "Hating on weekly limit is 1000% valid"; 147 pts: "how do I generate images? why is the voice mode so weird? ... ChatGPT designed itself to be the better consumer interface"
  - 18 pts: "ChatGPT's 'unlimited messages' creates very different usage patterns than Claude's metered approach"
- TechRadar, Mar 9, 2026: "For new users, it's a shock" (Kyle Balmer); a few Opus exchanges can use the day's allowance

## 2. the limit is treated as a budget, and the reset as an event
- "Asked Claude to waste my remaining usage before weekly reset" 4,882 / 274, 2026-09-19, [/r/ClaudeAI/comments/1wkqszd/](https://old.reddit.com/r/ClaudeAI/comments/1wkqszd/) ("Didn't want the last of my $20 to go to waste")
- "As soon as I hit 90% of the limit" 2,478 / 81, "me and claude 30 mins before hitting the 100% limit" 2,256 / 72, "Claude watching me write code manually after I hit the daily limit" 4,984 / 104
- "Hit your Claude session limit?" 3,648 / 189, 2026-06-21, [/r/ClaudeAI/comments/1ubj3fw/](https://old.reddit.com/r/ClaudeAI/comments/1ubj3fw/): the "hack" is a summary prompt "so that ChatGPT can understand it". Users carry context out to a competitor at the limit. replies: "/handoff"; "Keeping chats go on and on is self destructive to your tokens"; "I'll get the £20/month gpt instead to go with my £20/month claude"

## 3. capability discovery happens on reddit, not in the product
- "Just got Claude Pro and I'm genuinely blown away. What should I know?" 740 / 159, 2026-08-09, [/r/ClaudeAI/comments/1vjf7qc/](https://old.reddit.com/r/ClaudeAI/comments/1vjf7qc/)
  - TL;DR: "Stop treating Claude like a chatbot ... Projects are King"; skills; memory on
  - 44 pts: "Trying to build an ultimate setup is the quickest way to get overwhelmed ... move your workflow one by one from ChatGPT"
- "Am I the only one who can't go back to ChatGPT" 268 / 81, [/r/ClaudeAI/comments/1pmcxb9/](https://old.reddit.com/r/ClaudeAI/comments/1pmcxb9/): "Have you discovered artifacts yet? Tell it to build you a website"; "Voice to text is the only place it's lacking severely"
- "Claude completely changed my life, and I'm not even a programmer" 1,543 / 267, [/r/ClaudeAI/comments/1r557rb/](https://old.reddit.com/r/ClaudeAI/comments/1r557rb/): "the logo and interface made me think it was for shopping or something trivial"

## 4. model changes break workflows people built
- "An open letter to Anthropic" 4,166 / 613, 2026-04-22, [/r/ClaudeAI/comments/1ss8h1x/](https://old.reddit.com/r/ClaudeAI/comments/1ss8h1x/): Max 20x user on 4.6 → 4.7; 448 pts "changing models on me like this jeopardizes thousands of hours of work ... my livelihood"; 462 pts "4.7 made up an entire chapter"
- "The golden age is over" 3,881 / 648, "Anthropic: Stop shipping. Seriously." 3,152 / 386, nerf threads (2,254; 2,181; 2,061 "It's time to cancel your subscriptions")

## 5. over-caution ends a use case and sends people elsewhere
- "I'm close to cancelling my max subscription due to the safety classifier" 839 / 190, 2026-10-30, [/r/ClaudeAI/comments/1xjmtad/](https://old.reddit.com/r/ClaudeAI/comments/1xjmtad/)
  - right-to-repair firmware, microbiology (60 pts), a dead cat feeder (60 pts: "will be switching to another provider"); 28 + 23 pts: moved to Qwen / Kimi for that task
  - "it behaves different every time"

## 6. the stickiest stories are personal systems
- "Claude changed the way I eat: 9+ kg down" 1,544 / 194, [/r/ClaudeAI/comments/1vo7klb/](https://old.reddit.com/r/ClaudeAI/comments/1vo7klb/): recipes in Drive, plan in Calendar, shopping lists; "the useful part ... writing down the rules I'd otherwise keep renegotiating with myself"; replies: weightlifting PRs (161), kitchen inventory app (25)
- "Over two years and with no programming background, I used Claude to build my brother a game library" 3,816 / 129, "Whoever created the ADHD skill god bless you" 2,950 / 456, "I fed 14 years of daily journals into Claude Code" 2,021 / 267
- 65 pts (refugee thread): Claude "doesn't pearl clutch" on personal topics

## 7. billing and support trust
- "Anthropic cancelled the wrong org, kept ~$3,900" 483 / 136, "service errors consume our paid limits — and they won't compensate" 2,034 / 338

## what it changes in v2 (inference)
- limit wall test: add "what a token is, in one line" + which model burns less, at the first limit hit, for switchers (source = ChatGPT import or signup survey). metric: messages/week 14 days after first hit
- fresh chat with summary at ~70%: users already do this by hand, and some carry the summary to ChatGPT. keeps the handoff inside Claude. metric: share of limit-hit users active on Claude next day
- reset moment as a positive cue: people plan around the weekly reset ("waste my remaining usage"). push "your week resets tomorrow, X% left" to underusing payers. metric: active days/week, 60-day retention (test t28 in v1)
- mid-tier gap ($20 → $100): demand signal for extra usage packs on Pro; test extra-usage bundle at the wall vs Max upsell
- capability discovery: what reddit veterans tell newcomers (projects, memory, artifacts, skills) = the welcome-page card set; one per session, by job
- personal-systems cluster (meals, fitness, journaling, family) with Drive / Calendar connectors = the daily habit loop; supports the evening "what can I cook" card + connector prompt
- model launches: keep the previous model selectable for 30+ days for paying users with active projects; message them before the switch. metric: paid churn 30 days after a launch
- over-caution: log refusal → task abandoned → other provider; diagnostic test already in v2 section 10
