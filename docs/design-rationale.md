# Jan Sahayak v3 — Design Rationale

**Janman People's Foundation · Jan Nyaya Abhiyan, Bihar**
Prepared November 2026

---

## The problem with v2

Version 2 had thirteen modules reachable from one home screen, a phone-and-OTP login wall in front of all of them, and text labels on everything. Each of those three decisions is defensible if your user can read. Ours often cannot.

I went through the ICTD and HCI literature on interfaces for non-literate users before changing anything, because this is one of the few areas of interface design where there is a real empirical record going back twenty years and most of it contradicts ordinary app convention. What follows is what the evidence says, and what I did about it.

---

## 1. Audio is the channel. The screen is its partner.

The single most useful result comes from Medhi, Prasad and Toyama's WWW 2007 study — 200 subjects across five Bangalore slums, five visual formats each tested with and without voice, identifying 13 health symptoms.

| Format | No audio | With voice |
|---|---|---|
| Hand-drawn drawing | 5.95 | **9.75** |
| Hand-drawn animation | **7.35** | 9.65 |
| Text | 2.65 | 9.45 |
| Photograph | 5.45 | 9.30 |
| Video | 5.90 | 9.30 |

Read the right-hand column carefully. Once voice is present, every format lands within 0.45 items of every other — including **plain written text, with wholly illiterate subjects**. The visual format barely matters when there is audio. It matters enormously when there is not.

The conclusion is not "add audio to the app." It is that audio is the interface and the graphics are a fallback for when audio is unavailable, muted, or ignored.

**What I built:** every screen speaks on load, without the user asking. Every control can be tapped to hear what it is. A dashed "फिर से सुनिए" (listen again) bar sits in the same position on every screen — Medhi's 2006 subjects consulted help three or four times before acting and described its presence as reassurance. In the prototype this runs on the browser's Hindi speech synthesis so you can actually hear it; in production it must be **recorded human speech**, because a 2025 evaluation of Indian welfare apps found offline TTS "lacked Indian accents or natural prosody."

---

## 2. Speech comes in as a recording, not as recognition

This is the decision I'd most want scrutinised, so here is the reasoning in full.

The obvious way to build a voice-first app in 2026 is speech-to-text. I checked whether that actually works for our users. It does not.

AI4Bharat's IndicConformer — the most widely deployed open Indic ASR model — runs roughly **30% word error rate on Bhojpuri** against about 13% on standard Hindi. The Voice of India benchmark (Josh Talks with AI4Bharat and IIT Madras, 1,200+ districts) names **North Bihar specifically** as showing substantially higher error rates than the national average. Maithili sits around 16%. Magahi and Angika I could find no published figures for at all, which in itself tells you something.

Roughly one word in three wrong, on the languages our users actually speak, in the region we actually work. You cannot put that between a woman describing an assault and the lawyer who needs to hear it.

But the field has a twenty-year-old answer to this that needs no ASR whatsoever. Gram Vaani's Mobile Vaani and CGNet Swara work by keypress navigation plus **recorded voice messages heard by human moderators** — CGNet Swara logged over 70,000 calls in its first 21 months, on feature phones, with no internet. The LibTech study of 546 MGNREGA complainants found about 94% complained verbally and exactly one filed online.

**What I built:** a large press-and-hold microphone. The user speaks for as long as they like; the recording goes to their named District Legal Fellow, who listens. No machine stands between the person and help. The screen says so explicitly: *"जो आप बोलेंगे वो सीधे वकील दीदी सुनेंगी। कोई मशीन नहीं।"*

ASR can still be layered on later as a convenience for the fellow — pre-sorting their queue, say. It must never gate a user's access.

---

## 3. Thirteen modules became three

Every successful deployment in this literature converged independently on the same number. Patel's Avaaj Otalo: "We limited all navigational nodes in the application to two or three options." Medhi's mobile money UI: three functions at the only decision point. Vashistha's Sangeet Swara: three home-menu options, validated at 13,000-caller scale.

There is also a direct measurement of the cost of nesting. Medhi's INTERACT 2013 study compared a flat 7-page list against a 4-level hierarchy with 20 non-literate adults: **25 seconds vs 65.5 seconds** (p<0.001), **100% vs 80% accuracy** (p=0.0077). Linear paging beats hierarchy on both speed and correctness, and it is not close.

**What I built:** the community home screen offers exactly three things.

- **मुझे मदद चाहिए** — I need help
- **मेरा मामला** — my case
- **मुझे जानना है** — I want to know

These are the three reasons a person opens this app. Everything v2 had still exists, but it lives *behind* one of those three, reached by a linear sequence of one-decision screens rather than a menu tree.

Order matters as much as count: in Raza's Polly deployment, the first option in a seven-item menu took 72% of nearly 300,000 selections. "I need help" is first for that reason.

---

## 4. Nothing sits below the fold

Medhi's TOCHI 2011 study found **48 of 90 subjects "did not realize that there were functions 'beneath' what was displayed."** More than half the sample did not know the screen continued.

**What I built:** I computed the vertical budget for every screen against an 788px usable height and confirmed each one fits with slack:

| Screen | Height | Spare |
|---|---|---|
| Entry (who are you) | 587px | +201 |
| Home (3 choices) | 646px | +142 |
| Problem type (4 pictures) | 690px | +98 |
| Speak (microphone) | 624px | +164 |
| Case p1 — next action | 627px | +161 |
| Case p2 — progress | 725px | +63 |
| Case p3 — documents | 723px | +65 |

The case view was the one screen that genuinely held more content than fits. Rather than let it scroll, I split it into three pages with dots and an explicit back/forward pair — which is the pattern the INTERACT study found to win anyway. Page one is just the next thing the person has to do, and the date. That is the single most useful fact in the whole app, and it now has a screen to itself.

---

## 5. The OTP login had to go

This was the most serious problem in v2 and it was mine, so I'll be plain about it.

- Only **39%** of adults have the correct mobile number linked to Aadhaar (Dalberg 2019).
- OTP authentication failed about **18%** of the time in the Delhi PDS study, against ~0.5% for fingerprint.
- In one survey **48% of women did not receive their own OTPs — husbands received them instead** (Sonne 2021).
- In Bihar, women's smartphone ownership is 31.5% against men's 62%; around 80% of women with a phone said it was a hand-me-down from a male relative.

For an app whose users include women in domestic violence matters, routing a one-time password through a handset her husband controls is not an inconvenience. It tells him she is seeking help.

Biometrics are not the escape hatch either — AePS fails about 34% on average with Bihar named among the worst geographies, and manual labourers' fingerprints degrade with the work they do.

**What I built:**

1. **Help works with no login at all.** The button is on the login screen: *"बिना कोड के मदद लें."* You can describe your problem and reach a lawyer without identifying yourself to the system first.
2. Where an account is wanted, it is a **4-digit PIN the user chooses**, entered on a large on-screen keypad. No SMS, no second device, nothing a third party can intercept.
3. Numbers are safe where words are not — this is well supported across the whole corpus. Medhi's subjects could not read English SMS text but "almost all could identify the numbers and what they meant."

I deliberately did **not** add an app lock. Sambasivan's SOUPS 2018 work found app locks *increase* risk on a shared household phone, because a lock advertises that there is something to hide.

---

## 6. Hand-drawn icons, not emoji

v2 used emoji. The evidence says photographs scored **worst of all pictorial types**, and the mechanism Medhi offers is that "semi-abstracted drawings in which only the essential information is depicted" beat "photorealistic imagery that contains extraneous visual features." Emoji are small, photorealistic-ish, and render differently on every device.

**What I built:** inline SVG line art at 3px stroke weight, drawn for this app. Three specific things the research asked for:

- **Motion cues inside static icons.** Without them, "subjects felt the drawings represented objects or locations... rather than the associated action." The help icon has radiating lines from the raised arm; the phone icon has ring lines; the microphone has sound arcs.
- **One action per image, no scenery.** A video of fever that showed an attendant wringing a cloth lost to a photograph showing only the compress — narrative lead-ins "caused confusion amongst the subjects."
- **Explicit direction arrows on the sequence.** The case timeline has a literal ↓ between each stage. Medhi found Muslim participants read a left-to-right clock-face pair in reverse, which she attributes to Urdu's right-to-left direction. For a user base that is substantially Muslim in Seemanchal, this costs nothing to fix and I have fixed it.

One honest caveat: designer intuition about which representation would win matched the data **only 60% of the time** — "better than chance, but not good enough that designer intuition can be relied upon." These icons are my best reading of the evidence. They are not validated. See §9.

---

## 7. Two interfaces, because there are two literacies

You asked for different login for different people, and the research says the split should go much deeper than the login screen.

A Frontline Defender is trained, has sat through modules, and handles eleven cases. A woman opening this app for the first time after being beaten has none of that. Giving them the same interface serves neither.

**What I built:**

- **Entry is a picture choice with no reading required** — a human figure on the left, a shield on the right. The spoken prompt explains it. This is the only screen where both user types meet.
- **Community side:** three choices, huge targets, audio on everything, no typing anywhere, no scrolling on decision screens.
- **Defender side:** dense, conventional, efficient. Five rows with counts and badges, a numeric queue of recordings waiting to be heard. Audio is still available on every control, but the defender is not slowed down by it.

This is also what the field calls the intermediated case. Gupta's 2022 work found **23 of 30 emergent users depended on an intermediary**, and Sambasivan's 2010 study is explicit about the privacy consequence — one participant would not ask a neighbour for help because "she may overhear and spread rumours." Building for the beneficiary alone is a fiction; building the helper in as a first-class role is the honest alternative.

---

## 8. Colour, contrast and the sun

The app will be used outdoors on a cheap phone. Budget Indian-market Android LCDs top out around 340–570 nits and do not improve in auto mode, against roughly 1,400 nits for full tonal fidelity at 100k lux. Under bright ambient light "the low grayscale contents are washed out by the surface reflection" — mid-greys are the first thing to disappear.

**What I built:** near-black (#121212) on near-white (#FFFDF8), 3px strokes everywhere, no thin type, no mid-grey body text, nothing smaller than 13px and most of it far larger.

Two deliberate choices on palette:

- **Red and green are not a semantic pair here.** There is no evidence they read as danger/safe for this population, and 1–6% of Indian males in school studies have an undiagnosed colour-vision deficiency. Red appears in exactly one role — the emergency bar — and it is backed by shape, position, an icon and speech. Document status uses a tick and an exclamation mark, not colour alone. This is WCAG 1.4.1 at Level A, the most mandatory tier.
- **The palette stays away from both saffron and green as dominant colours.** For a Dalit and Muslim user base in Bihar, a saffron-dominant interface reads as a political signal rather than a warm accent. Janman's existing terracotta sits away from both poles, which is a point in its favour, and I kept it.

---

## 9. What this still needs before it ships

I would rather name these than let them be discovered in the field.

1. **Icon comprehension testing.** Designer intuition is 60% accurate. Every icon in this build needs to be shown to actual users in Purnia and Araria and tested for what they think it means, before launch. There is a real hole in the published literature here — nobody has measured hamburger, back-arrow, gear or overflow comprehension with illiterate users — so if you run this properly it is a publishable finding as well as a product input.

2. **Replace browser TTS with recorded human speech,** in Hindi *and* Bhojpuri, Maithili and Urdu. Hindi-only was the documented reason 6 of 15 participants could not use the myScheme app at all.

3. **A first-launch dramatisation, not a tutorial.** Medhi's ICTD 2007 result is startling: a screencast tutorial was "of only marginal benefit," while a five-minute drama showing a peer with the same problem getting an outcome moved task completion from 6% to 100%. Only 39% retained it two hours later, so it must be replayable. The deeper barrier was not literacy but disbelief — "no one understood how the information they were looking for... could possibly be available on a machine."

4. **Don't evaluate with SUS or Likert scales.** A two-person pilot was enough to break that instrument with this population. Use binary questions, and measure task completion, prompts required, and time — the three metrics the whole Medhi corpus runs on, which makes your numbers comparable to published baselines.

5. **Test with women separately.** Women's completion was 60% against men's 88% on Medhi's voice UI, and women took twice as long (p=0.003). A mixed sample will overstate how well this works for the users who need it most.

6. **Freeze the layout once it ships.** Rote positional memory is how this user group navigates: 23 of 34 subjects who could complete a task on their own handset failed on a differently-arranged one. Treat any reordering of the three home choices as a breaking change requiring re-onboarding.

---

## Sources

Core evidence is drawn from the Microsoft Research India text-free UI programme — Medhi, Sagar & Toyama (ICTD 2006); Medhi, Prasad & Toyama (WWW 2007); Medhi & Toyama (ICTD 2007); Medhi et al. (TOCHI 2011); Medhi et al. (INTERACT 2013) — together with Patel et al. (CHI 2009, Avaaj Otalo), Raza et al. (2013, Polly), Vashistha et al. (CHI 2015, Sangeet Swara), Sambasivan et al. (2010; SOUPS 2018), Gupta et al. (2022), LibTech India (2020), Dalberg (2019), Sonne (2021), and the AI4Bharat / Josh Talks Voice of India ASR benchmark.

A full annotated evidence brief with URLs, verification status per source, and flagged gaps sits behind this document and can be supplied on request.
