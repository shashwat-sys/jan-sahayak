# Jan Sahayak — 3-minute demo script

Scaler × Wispr Flow, Build for Bharat, Round 2.
Built around one scheme end to end: the Bihar widow pension.
Every beat below has been executed against `index.html`. 53 of 53 pass.

---

## It is running right now

**`http://localhost:8081`** — not 8080. An older server is still holding 8080.

To clean that up: the old Terminal window has a **Terminate** dialog waiting.
Click it and close the window. After that, `run-demo.command` goes back to 8080.

The server now reads `index.html` fresh on every request, so an edit shows up on
a plain reload — no restart.

### Before you hit record

1. Confirm no strip appears at the top of the app. If one does, it names what is
   wrong. Yours was clean when I last checked: secure origin, mic present, both
   `Lekha` and `Google हिन्दी` voices installed.
2. Say one throwaway sentence into the assistant so Chrome loads its recogniser.
3. Record the phone frame only. Portrait crop.
4. Let the app finish speaking before pressing the mic again. Talking over it
   looks like a bug.

**If recognition misfires mid-take, do not restart.** Every question on screen is
also a button, and every form question has **लिखकर बताइए**. Tap and carry on.

---

## The spine of the demo

She does not fill a form she does not understand. She **asks first, applies second.**
That is the whole argument, and it is what the three minutes should show.

---

## The script

Narration is English voiceover. Hindi in **bold** is what you say into the mic.

---

### 0:00 – 0:10 · Cold open

**On screen** — the role screen. Two photographs, no text fields.

> Seemanchal, north Bihar. A widow here is owed eleven hundred rupees a month.
> Most never collect it. The block office is three hours away, and nobody has told
> her what she is entitled to, what papers she needs, or what to do when they say no.

---

### 0:10 – 0:20 · No OTP, no literacy test

**Do** — tap **मुझे मदद चाहिए**. Pause on the line *"ओ टी पी नहीं आएगा"*.
Then tap **बिना कोड के मदद लें**.

> No OTP. Nearly half the women we work with do not control the phone their number
> is registered to, so an OTP locks out exactly the people in danger. A code she
> picks herself, or nothing at all.

---

### 0:20 – 0:32 · She asks before she commits

**Do** — tap **विधवा पेंशन**. Let the page settle.

**On screen** — the whole scheme on one page, and nine questions as buttons.

> This is the part most benefit apps skip. Before any form, here is the scheme —
> both pensions, the five documents, where it is filed, and what the law gives her
> if they refuse. Nine questions she can tap, or she can just ask.

---

### 0:32 – 0:48 · The question that decides everything

**Do** — hold the round red mic and say:

> **कितना पैसा मिलेगा**

It answers aloud: eleven hundred rupees a month, paid into her own account, and
that the rate can change so confirm it at the counter.

> She asked in her own words and got an answer, not a form. And note the last line
> — it tells her the figure can change and to check. It is not pretending to be
> the government.

---

### 0:48 – 1:05 · The lawyer's answer

**Do** — hold the mic and say:

> **अगर मना कर दें तो क्या करूँ**

**On screen and aloud** — the appeal windows.

> Here is what a legal aid organisation builds that a scheme portal does not.
> Refusal is not the end. Under the Bihar Right to Public Services Act, the first
> appeal is thirty days, the second is sixty.
>
> And the line that matters most — *get the refusal in writing*. Without that
> paper the appeal is very hard. That is the sentence a lawyer says and a portal
> never does.

**Optional if you have room** — tap **कौन से कागज़ चाहिए?** for the five documents.

---

### 1:05 – 1:18 · Now she applies

**Do** — tap **बोलकर अर्जी भरिए**.

**On screen** — "सवाल 1 / 12" and a progress bar.

**Do** — hold the mic:

> **कमला देवी**

It reads back: *"आपका नाम — कमला देवी। सही है?"* Tap **हाँ, सही है**.

**Do** — question 2: **रामदेव पासवान** → **हाँ, सही है**.

> One question at a time, and every answer read back before it is kept. She cannot
> check a screen she cannot read, so it checks with her ear.

---

### 1:18 – 1:35 · Her age, as she would say it

**Do** — hold the mic:

> **छियालीस**

**On screen** — it shows **46**.

> She said the word, not the digits. Hindi has a separate word for every number to
> a hundred. The app carries all of them, with the spellings the recogniser
> actually returns.

**Do** — tap **हाँ, सही है**. At question 4, say **फिर से** — it repeats. Then say
**पीछे** — it goes back to question 3.

**Do** — re-answer: **छियालीस** → confirm. Then **दो साल पहले** → confirm.

---

### 1:35 – 1:52 · Skip, and what it refuses to ask

**Do** — village and district by voice, confirming each:

> **सिपाही टोला, कसबा** → confirm
> **पूर्णिया** → confirm

At the caste question, point at *"बताना ज़रूरी नहीं"*, then say **छोड़िए**.

**Do** — ration card: **हाँ** → confirm → follow-up → **लाल कार्ड** → confirm.
Bank: **हाँ** → confirm. Aadhaar: **हाँ** → confirm.

> It asked whether she *has* an Aadhaar card and a bank account. It never asks for
> the numbers. She would be saying them out loud in a courtyard with neighbours
> present. Those two boxes stay blank and are filled at the counter.

**Do** — death certificate: **नहीं** → confirm. Mobile: **छोड़िए**.

---

### 1:52 – 2:08 · Eligibility from written rules

**On screen** — the result.

> Two schemes matched. The Lakshmibai state pension, and the central IGNWPS
> because she is over forty with a ration card.
>
> No model decided this. It is a pure function over a rules table you can read in
> the source. And it is honest about the gap — no death certificate, so that is
> flagged as the one thing between her and the money.

---

### 2:08 – 2:22 · The paper she carries

**Do** — tap **📄 भरी हुई अर्जी देखिए**. Scroll it. Tap **🖨 छापिए / PDF**.

> A pre-filled Bihar social security pension form. Aadhaar and bank account
> deliberately empty, with a line on the page saying why.
>
> She walks into the block office holding a completed form instead of a blank one.

---

### 2:22 – 2:32 · It leaves her phone

**Do** — back, then **वकील दीदी को भेजिए**.

> No signal, it queues and goes on its own when the network returns.

---

### 2:32 – 2:52 · The defender hears her voice

**Do** — back arrow → **logout** → **मैं डिफेंडर हूँ** → code is pre-filled →
**अंदर जाइए** → **इनबॉक्स** → open the top item → press **▶** for three seconds.

> Sunita, the frontline defender in Purnia, does not read a summary. She hears the
> woman's own voice.
>
> Below it the machine transcript — labelled a machine guess, not her words,
> because there is no speech model for Maithili or Surjapuri and a lawyer acting on
> a wrong name does real damage. The audio is the record. The text is a routing aid.
>
> And underneath, the full application with the eligibility finding, ready to print.

---

### 2:52 – 3:00 · Close

> One HTML file. No API keys. `docker compose up` and it runs.
>
> Jan Sahayak. Built for the women Janman already works with, in Purnia, Araria,
> Kishanganj and Katihar.

---

## 90-second cut

Keep: cold open → **कितना पैसा मिलेगा** → **अगर मना कर दें तो** → two read-backs →
**छियालीस** → the Aadhaar refusal → eligibility result → defender hears her voice.

Drop: the OTP explanation, फिर से / पीछे, the caste question, the printable form.

---

## What she can ask, and what it answers

All nine are tappable buttons as well as spoken questions. Each answer is written
text from the rules table, never model output.

| Question | Answer turns on |
|---|---|
| कितना पैसा मिलेगा? | ₹1,100/month, into her own account, rate can change |
| कौन ले सकती है? | 18+ for state; 40–79 and BPL for central |
| कौन से कागज़ चाहिए? | the five documents; apply anyway if one is missing |
| कहाँ जमा करनी है? | RTPS counter at the block office, or online |
| कितने दिन लगेंगे? | keep the receipt; ask at the counter; delay gives an appeal |
| मना कर दें तो? | 30-day and 60-day appeals; get the refusal in writing |
| राज्य और केंद्र में फ़र्क? | both payable together; becomes old-age pension at 80 |
| पैसा नहीं आ रहा | three things to check before going back |
| अर्जी कैसे दूँ? | starts the voice-guided application |

Tested: 19 of 19 phrasings route to the right answer. Four serious cases —
domestic violence, immediate danger, land grab, bereavement — still reach their own
topic rather than being swallowed by the pension Q&A.

---

## Two things deliberately not said

The app will not state these, and neither should you on camera.

- **The income ceiling.** Aggregator sites say ₹60,000. No government source I could
  find confirms it. The app says a limit applies and to confirm the figure at the
  counter. A wrong number turns a woman away at the desk.
- **How many days the pension takes.** No source gives an RTPS limit for this
  service. The app tells her to keep the receipt, ask at the counter, and treat
  delay as grounds for appeal.

The appeal windows *are* asserted — 30 and 60 days, Bihar Right to Public Services
Act 2011, s.6(1) and s.6(3), from the Act on the state's own appeal portal.

---

## Fallbacks

| Problem | On camera |
|---|---|
| Recognition returns nonsense | Tap the question button instead. Designed behaviour. |
| Mic denied | Reload and allow. The app names the problem on screen. |
| No Hindi voice | Falls back to the default voice. Subtitles are on screen. |
| Everything fails | `http://localhost:8081/?demo=1` → straight to the eligibility result, marked DEMO on every screen. |

---

## If a judge asks about limits

- Submissions persist in the browser's IndexedDB, not a server. The app says so.
- BHASHINI is wired as the production ASR path but runs against a mock — the free
  tier is proof-of-concept only and a key would have to ship in the file.
- Field names and order on the printed form still need checking against a live RTPS
  form before any real use.
- Below a confidence floor the app refuses to guess, keeps the audio and routes to
  a human. Not in this script, but it works, and it is worth showing if a judge
  pushes on what happens when the recogniser fails.

Sources for the figures: [Bihar RTPS Act 2011](https://rtpsappeal.bihar.gov.in/files/AppealRTPS_v2_en.pdf) ·
[₹1,100 revision](https://haqbihar.in/lakshmibai-widow-pension/)
