# Jan Sahayak — जन सहायक

Voice-first legal aid for women in Seemanchal, Bihar.

A widow in Purnia is owed ₹1,100 a month. Most never collect it. Not because
they are ineligible — because the form is in a language they cannot read, at a
counter three hours away, and nobody has told them what they are entitled to,
which papers they need, or what to do when the answer is no.

Jan Sahayak lets her **ask, in her own words, out loud** — then fills the
application by voice and hands her a printed form to carry to the counter.

Built by [Janman People's Foundation](https://janmanindia.org) for Jan Nyaya
Abhiyan, which runs legal fellows across six Bihar districts.

---

## Run it

```bash
docker compose up
```

Then open **http://localhost:8080** — not the machine's LAN address. Chrome
treats `localhost` as a secure origin; on `192.168.x.x` it silently blocks the
microphone, which looks exactly like a broken build.

No API keys. No build step. No network calls.

**On a Mac without Docker:** double-click `run-demo.command`. It serves the file
over `http://localhost` using the Python already on the machine, opens Chrome,
and reuses a server that is already running rather than starting another.

**Do not open `index.html` by double-clicking it.** Chrome blocks `getUserMedia`
and the Web Speech API on `file://`. The app loads but the microphone never
works. It will tell you so on screen if you try.

---

## What it does

**Ask first, apply second.** Nine questions about the widow pension — how much,
who qualifies, which documents, where to file, how long, what if they refuse,
state versus central, money not arriving, how to apply. Each is a spoken
question *and* a button, for when the recogniser fails.

**Then fill the form by voice.** Twelve questions, one at a time, each answer
read back aloud before it is kept. She cannot check a screen she cannot read, so
the app checks with her ear. "फिर से" repeats, "पीछे" goes back, "छोड़िए" skips.

**Eligibility from written rules, not a model.** A pure function over a rules
table you can read in the source. It names the schemes she matches, flags the
documents she is missing, and says plainly when it cannot tell.

**A printed application.** Pre-filled, ready for the RTPS counter — with the
Aadhaar and bank account boxes deliberately left blank.

**The defender hears her voice.** Submissions reach a frontline defender with
the original audio. The machine transcript sits below it, labelled a machine
guess rather than her words.

---

## Three things it refuses to do

**It never asks for Aadhaar or bank account numbers by voice.** She would be
saying them aloud in a courtyard with neighbours present. It asks only whether
she *has* them; the boxes stay blank and are filled at the counter.

**It does not state facts it cannot source.** Aggregator sites give a ₹60,000
income ceiling for the Lakshmibai pension; no government source confirms it, so
the app says a limit applies and to confirm the figure at the counter. No source
gives an RTPS processing time for this service, so it tells her to keep the
receipt and ask. A wrong number turns a woman away at the desk.

**It does not guess at speech it did not understand.** Below a confidence floor
it keeps the audio, says so, and routes to a human. There is no speech model for
Maithili, Surjapuri or Bhojpuri; published Bhojpuri ASR sits near 30% word error
rate. Guessing confidently would be the worst possible failure here.

---

## What is asserted, and on whose authority

| Claim in the app | Source |
|---|---|
| ₹1,100/month, Lakshmibai pension | raised from ₹400, effective July 2025 |
| First appeal: 30 days | Bihar Right to Public Services Act 2011, s.6(1) |
| Second appeal: 60 days | same Act, s.6(3), condonable for sufficient cause |
| IGNWPS: age 40–79, BPL required | NSAP scheme rules |
| PMMVY helpline 1515 | MWCD, replaced 14408 in Nov 2025 |

---

## How it is built

One self-contained `index.html`. No frameworks, no build step, no external
requests. Plain JavaScript, 34 screens, zero inline event handlers.

- **Speech in** — Web Speech API (`hi-IN`), with a press-and-hold mic. The
  recogniser is a network service that often returns the transcript *after* you
  release, so the app waits for the result rather than a fixed timeout.
- **Speech out** — `speechSynthesis`, primed inside the first user gesture
  because Chrome refuses to speak before one. Latin punctuation is stripped
  before synthesis: Hindi voices read `?` and `,` aloud as words.
- **Audio** — `MediaRecorder` runs alongside recognition, so the defender gets
  the real recording regardless of what the transcript says.
- **Storage** — IndexedDB, with an offline queue that sends when the network
  returns. The app says on screen that this is local-only.
- **BHASHINI** — wired as the production ASR path but running against a mock.
  The free tier is proof-of-concept only and a key would have to ship in the file.

---

## Known limits

- Submissions persist in the browser, not on a server. The app says so.
- Field names and order on the printed RTPS form still need checking against a
  live form before any real use.
- Hindi only. Maithili and Surjapuri are spoken by most of the intended users
  and have no recogniser; the record-and-route path exists for exactly that.

---

## Documents

- [`DEMO-SCRIPT.md`](DEMO-SCRIPT.md) — a three-minute walkthrough, every beat tested
- [`docs/design-rationale.md`](docs/design-rationale.md) — why it looks like this, against the low-literacy HCI literature
- [`docs/technical-audit.md`](docs/technical-audit.md) — a line-by-line audit of the earlier build and what it found
- [`docs/deployment-readiness-review.md`](docs/deployment-readiness-review.md) — legal, policy, economic and product review before any field use

---

## Licence

Not yet chosen — see [`LICENSE.md`](LICENSE.md). Please ask before reusing.
