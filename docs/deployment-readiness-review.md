# Jan Sahayak — Deployment Readiness Review

**Reviewed for:** Janman People's Foundation · Jan Nyaya Abhiyan, Bihar
**Review panel:** senior lawyer · policy professional · development studies · development economics & research · product and engineering
**Date:** 25 November 2026
**Artefacts reviewed:** `jan-sahayak-community.tsx` (472 lines), `Jan-Sahayak-Prototype.html` (v2), `Jan-Sahayak-v3-VoiceFirst.html`, design rationale, flow diagram

---

## Verdict

**Not deployable. The design is good; there is no product underneath it.**

That sounds harsh, so let me be precise about what it means. The interface work is genuinely strong and evidence-led. But three things sit between it and a live deployment in Purnia, and only one of them is engineering:

1. **There is no backend.** The app's storage layer calls `window.storage`, which is a Claude-artifact API that does not exist in any browser. Its AI call is an unauthenticated `fetch` to `api.anthropic.com`. Neither works outside the sandbox. Nothing a user types or says is persisted anywhere real.

2. **The app currently makes a confidentiality promise it cannot legally keep.** Every intake screen tells the user her words go only to her lawyer. Under POCSO s.19 that is not true, and under BSA s.132 a PLV conversation is almost certainly not privileged at all.

3. **The binding constraint on access to justice in these six districts is not information. It is lawyer-hours.** Six District Legal Fellows. An app that raises demand without raising supply lengthens a queue; it does not deliver justice.

Item 3 is the one I would want the leadership to sit with longest, because it is the only one that cannot be fixed by writing code or a policy.

**Realistic timeline to a defensible pilot: 6–9 months.** A smaller, honest pilot is possible in 10–12 weeks (see Staged Plan).

---

# 1. Legal review

## 1.1 BLOCKING — the app makes a promise it cannot keep

This is the most serious finding in the review and it is in the current build:

| File | String shown to the user |
|---|---|
| `v3-VoiceFirst.html` | *"आपकी आवाज़ सिर्फ़ आपकी वकील सुनेंगी। किसी और को नहीं जाएगी।"* |
| `Prototype.html` | *"Only shared with your assigned lawyer or social worker."* |
| `Prototype.html` | *"केवल आपके वकील / सामाजिक कार्यकर्ता के साथ।"* |

Three independent legal problems with this:

**(a) POCSO s.19 may compel disclosure.** The duty binds *"any person … who has knowledge that such an offence has been committed."* There is no professional carve-out. If a woman describes abuse of her daughter in that recording, Janman must report it to the SJPU or local police whether or not she consents.

**(b) The PLV who hears it is probably not covered by privilege.** BSA s.132(3) extends privilege to *"interpreters, and the clerks or employees of advocates"* — a PLV on Janman's payroll is not an employee of the advocate. In *In Re: Summoning Advocates* **2025 INSC 1275** (31 Oct 2025) the Supreme Court held even salaried **in-house counsel** fall outside s.132 because they are not advocates practising under the Advocates Act. A non-lawyer volunteer falls outside it *a fortiori*.

**(c) Privilege does not resist production anyway.** The same judgment reiterates that privilege *"does not apply to production of documents"*. A production order served on Janman's server is not answered by invoking s.132.

**Fix:** rewrite the string before any real user sees it. Something closer to:

> *"आपकी बात आपकी वकील और जनमन की टीम सुनेगी। कुछ बातें — जैसे किसी बच्चे के साथ गलत काम — कानून के मुताबिक पुलिस को बतानी पड़ती हैं। यह हम आपको पहले बता रहे हैं।"*
>
> (Your lawyer and the Janman team will hear this. Some things — such as harm to a child — must by law be told to the police. We are telling you this beforehand.)

The MWCD Model Guidelines under POCSO s.39 put this as an affirmative duty, not a courtesy: confidentiality may yield to legal obligation *"and the child should be so advised."* Consent obtained without this disclosure is not informed consent under DPDP s.6(1), and independently it is not ethical.

## 1.2 BLOCKING — POCSO protocol must exist before a minor can reach the app

- **s.21(1):** failure to report — up to **6 months**, or fine, or both.
- **s.21(2):** a person *in charge of a company or institution* who fails to report in respect of a subordinate — up to **one year and with fine**. The fine is mandatory, not alternative. **This is personal criminal exposure for the Executive Director and district coordinators.**
- **Internal escalation is not compliance.** In *AAA v. Linda Sema*, **2026 INSC 675** (9 July 2026), liability attaches to *the individual who received the disclosure*. Routing a child's disclosure into a supervisor queue leaves the receiving PLV exposed under s.21(1) and adds s.21(2) exposure for her supervisor.
- **s.19(7)** gives immunity for good-faith reporting — this is the PLV's protection and should be in the training.
- **Build for anonymised-but-reported, never withheld.** In *X v. Principal Secretary*, (2022) 10 SCC 1 at paras 80–81, the Supreme Court permitted an RMP to withhold the minor's *identity* in a s.19 report — but the report still had to be made. Anonymisation, not exemption, is the judicially approved route.

> ⚠️ *AAA v. Linda Sema* and the 2026 constitutional challenges post-date reliable verification in this review. **Have counsel pull the copies before relying on them.**

## 1.3 BLOCKING — one intake flow for four risk profiles is a design error

The four matter types carry materially different legal duties, and the app treats them identically:

| Matter type | Janman's duty | Confidentiality position |
|---|---|---|
| **POCSO / child** | Mandatory report, criminal penalty for failure | Must be overridden; tell the user first |
| **SC/ST (PoA)** | **No reporting duty on an NGO** (s.4 binds public servants only) | No statutory protection for your files either |
| **Domestic violence** | None | Ordinary confidentiality; high protection risk |
| **Land / scheme** | None | Lowest sensitivity |

The v3 problem-type picker already branches four ways. Branch the *legal handling* at the same point, not just the routing.

One affirmative point worth using: **SC/ST (PoA) s.15A(12)** gives victims and dependants the right to take assistance from NGOs, social workers or advocates. That is statutory backing for Janman's role in atrocity matters.

## 1.4 DPDP Act — you have time, but not as much as the date suggests

**Final DPDP Rules 2025 were notified 13 November 2025 (G.S.R. 846(E)).** Commencement is tranched. The substantive obligations — notice (s.5), consent (s.6), security (s.8), children (s.9), rights (ss.11–14), **and every penalty** — come into force at the eighteen-month mark, i.e. **13 May 2027**. The Data Protection Board has no appointed members as of late 2026.

**So no DPDP obligation binds Janman today. That is not a reason to relax, for two reasons.**

**First, the old regime is still live.** DPDP s.44(2), which repeals IT Act s.43A and the SPDI Rules 2011, is itself in the eighteen-month tranche. So **s.43A and the SPDI Rules 2011 govern until May 2027**. More sharply, **IT Act s.72A — disclosure in breach of a lawful contract — carries up to 3 years' imprisonment and ₹5 lakh, and applies now.** That is personal criminal exposure for a fellow or PLV who leaks a case file.

**Second, the May 2027 numbers are large.** Failure to take reasonable security safeguards (s.8(5)): **up to ₹250 crore**. Breach notification failure: **₹200 crore**. Children's data: **₹200 crore**.

**What the Rules will require (Rule 6(1)):** encryption/obfuscation/masking, access control, access logging with one-year retention, backups, and processor contracts. Encryption is phrased as *"such as"* — strictly an illustration, not a mandate. For voice recordings of domestic violence, treat it as mandatory and do not let anyone argue the "such as" down.

**Two things to watch:**

- **Rule 8(3) imposes a one-year minimum retention** of personal data, traffic data and logs. This pulls against s.8(7)'s duty to erase when the purpose is served. **For your users this is a protection risk, not a compliance detail** — a survivor's deletion request may not be fully grantable for twelve months. Do not promise deletion in the consent script that you cannot deliver.
- **Breach notification has no de minimis.** Every breach is reportable to the Board "without delay" then in full within **72 hours**, and to every affected Data Principal "without delay". Note that telling a DV survivor her recording may have leaked is itself a protection event. **The runbook needs a safety analysis, not just a filing procedure.**

**No data localisation applies.** s.16 is a negative-list model and no country has been notified. Foreign cloud and a foreign AI API are not prohibited — but s.8(2) requires a *"valid contract"* with every processor. **Click-through AI vendor terms are not an adequate contract for processing DV testimony.**

**Consent for a non-literate user: the law is silent.** Neither the Act nor the Rules prescribe a medium, require writing, or expressly permit oral consent. There is no accessibility provision anywhere in either instrument. Recorded verbal consent is permissible in principle under s.6(1)'s "clear affirmative action" — but **s.6(10) puts the entire burden of proof on Janman**. Your architecture must generate durable proof of the notice *as delivered* and the consent *as given*.

**On languages:** Hindi, Urdu, Maithili, Bengali, Santhali and Nepali are Eighth Schedule languages. **Bhojpuri, Magahi, Angika and Bajjika are not** — there is no statutory entitlement to notice in them, and they are the first languages of most of your users. Compliance and informed consent are not the same thing here.

## 1.5 Children's data — the exemption that does apply

DPDP s.9(1) requires verifiable parental consent before processing a child's data. In many POCSO cases the abuser is the parent. The resolution is **Rule 12 + Fourth Schedule Part B item 1**, which lifts ss.9(1) and 9(3) for processing *"in the interests of a child, under any law for the time being in force"*. Discharging the POCSO s.19 duty is squarely that.

Read the limits precisely:
- The lift covers **capturing and transmitting the disclosure to the SJPU/police only** — not retaining the recording for months, assigning a lawyer, or running AI triage over it.
- **s.9(2) is never lifted** by any exemption. The absolute bar on processing *"likely to cause detrimental effect on the well-being of a child"* survives everything. An identifiable child's abuse narrative on an under-secured server is squarely within it.

**Age verification is an unsolved problem in the law.** Nothing in the Act or Rules tells you how to determine age. For anonymous voice intake you will often not know if the speaker is 17 or 19. Adopt a conservative default: route ambiguous-age sexual-offence disclosures through the POCSO pathway, and do not open a consent-based case file until age is established.

## 1.6 Other statutes the build currently ignores

- **JJ Act s.74** — prohibits disclosing the identity of a child victim or witness in *"any … audio-visual media or other forms of communication"*. Up to **6 months or ₹2 lakh**. That phrase is broad enough to capture a donor report, a published case study, a training deck or a database export. **Your M&E and fundraising outputs are in scope.**
- **BCI Rule 17** (Chapter II, Part VI) — an advocate shall not breach the obligations imposed by what is now BSA s.132. Note the rule still cites the repealed IEA s.126; no updating amendment was located. It contains no carve-out for statutory reporting, so it does not resolve the POCSO conflict — it displaces it onto the evidence statute.
- **BSA numbering trap:** privilege is **s.132**, not s.126. BSA s.126 is *"Competency of husband and wife as witnesses"*. Any training deck or consent script citing "s.126" is wrong.

## 1.7 Questions only Indian counsel can settle

1. Does DPDP **s.17(1)(a)** (processing to enforce a legal right or claim) cover a *third party's* right — your client's — or only the fiduciary's own? Nobody argues it either way in print, and a two-zone data architecture would turn on it.
2. Does **POCSO s.19 override BSA s.132 privilege**? No reported decision decides it. *Arunbhai Rambhai Chaudhari* (Guj HC, 20 Aug 2024) is suggestive but concerns ss.17/18, is an oral order, and misnames the statute.
3. Can a PLV be engaged **as agent of the named advocate** so as to extend the privileged perimeter? Untested, but costs nothing to structure that way.
4. Should Janman seek **POCSO Rule 4(8) support-person appointment** for designated staff? Rule 5(12) attaches a statutory confidentiality duty to support persons — the only route found that confers privilege-grade confidentiality on a non-lawyer.

---

# 2. Policy review

**NALSA's PLV Scheme cuts against your current framing.** The Revised Scheme states that *"Advocates shall not be enlisted or engaged as PLVs"*, that *"PLVs are not expected to conduct themselves as legal professionals"*, and that the line separating them from lawyers *"should be zealously guarded."* It also imposes **outward reporting duties** — PLVs must report violations of child rights, child labour and trafficking to the TLSC — and **contains no confidentiality clause at all**.

Two implications:
- Renaming PLVs to "Frontline Defender" does not escape the scheme's logic if your people are performing PLV functions. **Clarify the relationship with the District Legal Services Authority in writing** — are your Defenders DLSA-accredited PLVs, Janman staff, or both? The answer changes their legal position and yours.
- The scheme's reporting duties are the opposite of the confidentiality the app currently promises. These need to be reconciled explicitly, not left ambiguous.

**Tell users about free legal aid.** Section 12 of the Legal Services Authorities Act 1987 entitles SC/ST persons, women, children and those below the income ceiling to free legal services. An app serving exactly that population and not mentioning it is a gap a reviewer will notice. It also strengthens your position: you are channelling people into an entitlement, not substituting for it.

**Scheme content needs a maintenance cadence and a visible freshness date.** The app asserts eligibility criteria, document lists and hotline numbers for 24 schemes. People will act on these. Government schemes change their rules, portals and numbers routinely. Add a "last verified" date per scheme and a quarterly verification owner. Wrong entitlement information sent a woman to a block office for nothing is a trust cost you cannot easily recover.

**Position against what already exists.** Tele-Law, Nyaya Bandhu and DLSA front offices all operate in Bihar. Funders and government counterparts will ask how this complements rather than duplicates them. The honest and strong answer is probably: those are referral channels that assume the user can navigate to them; Jan Sahayak is a last-mile intake layer that reaches people those channels miss. Say it explicitly.

---

# 3. Development studies review

**The gender arithmetic works against an app-first strategy.** In Bihar, women's smartphone ownership is roughly **31.5% against men's 62%**; around 42% of women with access have shared access only; roughly 80% describe the handset as a hand-me-down from a male relative. An app-first channel systematically reaches men first. For a product whose flagship use case is domestic violence, **there is a real risk of widening the very gap it exists to close.** This is the strongest argument for the IVR question raised in §5.

**The intermediary is a gatekeeper, and gatekeepers have interests.** Research on emergent users finds roughly 23 of 30 depend on an intermediary to operate a digital service. Whoever holds the phone decides whose problem gets recorded. Two specific risks:

- **Caste.** A Defender needs literacy, a phone and standing in the settlement — a filter that in rural Bihar tends to select for dominant-caste men. A Dalit woman complaining of an atrocity may be routed through someone socially aligned with the accused. **Recruit Defenders from within the affected communities and track the caste and gender composition of both Defenders and complainants as a core indicator, not a demographic footnote.**
- **Visibility.** Sambasivan's work found users declining help from neighbours because *"she may overhear and spread rumours."* Privacy here is social, not cryptographic.

**Do-no-harm on a shared handset.** The v3 design correctly omits an app lock — a lock advertises that there is something to hide. But nothing else replaces it. Missing: a quick-exit control, automatic clearing of case content on resume, a neutral app name and icon, and a rule that **no notification ever names the matter**. A recording is itself evidence that a woman sought help.

**Expectation is a liability.** Taking a complaint creates an obligation. In communities where the state has repeatedly failed these users, an unanswered recording is worse than no app — it confirms the prior. The single most important operational metric is therefore not downloads. It is **the proportion of recordings that receive a human callback within the promised window, and the honesty of that promise.** If six fellows cannot absorb district-scale demand, the app must say so and throttle, rather than accept intake it cannot service.

**A note on the onboarding barrier.** Medhi's ICTD 2007 work found the obstacle was not literacy but disbelief — *"no one understood how the information they were looking for could possibly be available on a machine."* A five-minute dramatisation showing a peer with the same problem getting an outcome moved task completion from 6% to 100%. Budget for that film. It is probably the highest-return single artefact in the whole programme.

---

# 4. Development economics and research review

## 4.1 The constraint is supply, not information

This is the central economic point and it should shape the whole deployment.

Six District Legal Fellows cover six districts with a combined population in the tens of millions. If the app works as designed — lowering the cost of registering a legal problem to near zero for a non-literate user — demand will rise sharply. Supply will not.

Three possible consequences, in descending order of desirability:

1. **Better triage.** The same lawyer-hours get allocated to higher-severity matters because intake is wider and AI triage sorts it. *This is the real theory of change and it should be stated as such.*
2. **Longer queues.** Intake rises, service does not, waiting times grow, trust falls.
3. **Selection reversal.** Easier intake advantages those with phones and intermediaries — relatively better-off, more often male — crowding out the walk-in poor who currently reach the Nyay Kendra on foot.

**Recommendation: state the theory of change as triage efficiency, and measure it.** The headline indicator is not cases registered. It is *the severity distribution of matters that receive lawyer time, before versus after.* If the app is working, high-severity matters should rise as a share of the fellows' caseload.

## 4.2 Evaluation design — use the rollout you are already doing

You have six districts and cannot launch everywhere at once. That constraint is an asset. **A stepped-wedge rollout** — districts enter in randomised sequence over, say, twelve months — yields a credible counterfactual at essentially no additional cost, because the not-yet-launched districts serve as controls. This is far more defensible to a funder than a before/after comparison, and it avoids the ethical problem of withholding a service from a pure control arm.

## 4.3 The funnel is the diagnostic

Instrument these six transitions, by district, caste, gender and matter type:

| # | Transition | What a drop here tells you |
|---|---|---|
| 1 | Opened the app → reached problem-type screen | Entry comprehension failure |
| 2 | Problem type → completed a recording | Mic affordance failure, or fear |
| 3 | Recording → fellow listened | **Supply constraint** |
| 4 | Listened → user contacted within promise | Operational failure — the trust-killer |
| 5 | Contacted → action taken (FIR, application, filing) | Conversion to legal work |
| 6 | Action → outcome obtained | Actual justice |

Stage 4 is the one to watch obsessively. Stages 1–2 are design problems you can fix; stage 3–4 are resourcing problems you cannot fix with design.

## 4.4 Who is missing is the finding

Compare the caste, gender, religion and settlement composition of users against census and your own household survey baselines. **A group absent from the data is the most important thing the data will tell you.** If no women from a particular basti ever appear, that is a result, not a gap in collection.

## 4.5 Measurement instruments

- **Do not use SUS or any Likert scale** with this population — a two-person pilot was enough to break the instrument in a 2025 evaluation of Indian welfare apps. Use binary questions.
- **Use task completion, number of prompts required, and time to completion.** These are the three metrics the entire Medhi corpus runs on, which makes your results directly comparable to published baselines — useful for publication and for funders.
- **Test with women separately.** Women's completion was 60% against men's 88% on Medhi's voice UI, and women took twice as long (p=0.003). A mixed sample will overstate performance for the users who matter most.

## 4.6 Unit economics

Nothing in the current material states cost per case or cost per outcome. Before scale-up, establish: total cost ÷ matters receiving lawyer action, and compare against the marginal cost of simply adding a seventh fellow. **If an additional fellow buys more justice per rupee than the platform does, that is a finding the organisation needs to face honestly rather than discover after a grant cycle.**

---

# 5. Product and engineering review

## 5.1 BLOCKING — there is no deployable system

| Layer | Current state | Reality |
|---|---|---|
| Persistence | `window.storage.get/set` (lines 7–8 of the `.tsx`) | **Claude-artifact API. Does not exist in any browser.** No data is stored anywhere real. |
| AI triage | `fetch("https://api.anthropic.com/v1/messages")` with only `Content-Type` | **No auth header.** Works only behind the sandbox proxy. |
| Audio capture | v3 mic is a CSS animation | **No `getUserMedia`, no `MediaRecorder`.** Nothing is recorded. |
| Offline | None | Research says connectivity drops mid-session in these districts. |
| Access control | None | Any logged-in Defender sees everything. |

**If someone deployed the `.tsx` as written, the only way to make the AI call work would be to put an API key in the client** — immediately extractable by any user, and it would send DV testimony directly from a handset to a third-party API with no server, no contract and no logging in between. That is simultaneously a financial, legal and protection failure.

**Build required:** authenticated API with role-based access, encrypted object storage for audio, resumable chunked upload tuned for 2G/3G, server-side AI proxy with PII stripping, audit logging, offline-first client with sync. **Realistically 6–9 months with a competent team**, not a sprint.

## 5.2 BLOCKING — version drift

Three artefacts disagree and there is no source of truth:

- `jan-sahayak-community.tsx` — **472 lines, zero `rejection:` fields.** This is the *old* v1. The 869-line upgrade built earlier was never written here.
- `Jan-Sahayak-Prototype.html` — v2 feature set, role-split login, case journey
- `Jan-Sahayak-v3-VoiceFirst.html` — the redesign, community side only

**Pick one lineage, put it in git, and delete or archive the others before engineering starts.** Right now a developer handed this folder would not know which file is the specification.

## 5.3 The question I would put to the leadership before writing any code

**Should this be IVR-first rather than app-first?**

The case for it is strong and comes from your own target population:

- Women's smartphone ownership in Bihar is **31.5%**. An app excludes roughly two-thirds of the women the DV flow is designed for.
- Bhojpuri ASR runs **~30% word error rate**, so the app's voice input is a *recording*, not recognition — exactly what IVR already does.
- CGNet Swara logged **70,000+ calls in 21 months on feature phones with no internet**. Gram Vaani's Mobile Vaani runs the same pattern at scale.
- A phone call leaves a call-log entry that looks like any other call. An app icon on a shared handset does not.

The counter-case is real too: an app gives the Defender a dashboard, supports documents and photos, and handles case tracking far better than IVR can.

**The likely right answer is both, with IVR as the intake channel and the app as the Defender/fellow tool.** That inverts the current architecture, which assumes the beneficiary is the app user. I would resolve this before engineering, not after — it is the most expensive decision in the programme and the current build has implicitly answered it without the question being asked.

## 5.4 Lower-priority engineering notes

- **Strip identifiers before the AI call.** Triage does not need the name, village or phone number. Minimising cuts breach blast radius and s.8(5) exposure.
- **No session timeout or content-clear on resume** — required on a shared handset.
- **Browser TTS is a stand-in.** Production needs recorded human speech; offline TTS was found to lack Indian prosody. Record in Hindi, Bhojpuri, Maithili and Urdu.
- **Icon comprehension is untested.** Designer intuition matched user comprehension only 60% of the time. Test every icon in Purnia before launch — and publish it, because nobody has measured hamburger/back/gear comprehension with illiterate users and the finding would be citable.
- **The one-year log retention under Rule 8(3)** needs to be designed in now, not retrofitted.

---

# 6. Staged plan

## Stage 0 — before any real user data (2 weeks, no engineering)

1. Rewrite the confidentiality strings in all three artefacts. **Today.**
2. Write and sign the POCSO protocol; train every Defender and fellow on s.19, s.21(2) and s.19(7).
3. Decide and document the privilege perimeter; correct any training material claiming PLV conversations are confidential.
4. Clarify the DLSA relationship in writing.
5. Choose one code lineage; put it in version control.

## Stage 1 — paper and voice pilot (10–12 weeks, minimal engineering)

Run the service **without the app**: a phone number, Defenders recording on paper and handset, fellows calling back.

This tests the only things that actually matter — whether people call, whether Defenders route correctly, whether six fellows can absorb the volume, and what the real callback time is — and it does so **before** spending on a platform. If stage 4 of the funnel fails here, it will fail with an app too, and you will have learned it for the price of a SIM card.

Run icon and comprehension testing in parallel. Commission the onboarding film.

## Stage 2 — build (6–9 months)

Backend, auth, encryption, RBAC, audit logging, real audio capture, offline sync, server-side AI proxy with PII stripping. DPAs with every processor. Breach runbook including the protection analysis. Consent capture that discharges s.6(10).

Decide IVR-first vs app-first **before** this stage begins.

## Stage 3 — stepped-wedge rollout (12 months)

Districts enter in randomised sequence. Full funnel instrumentation. Separate reporting for women. Quarterly scheme-content verification.

## Stage 4 — DPDP compliance hard deadline

**13 May 2027.** Everything in §1.4 must be live by then. Working backwards from Stage 2, that is tight but achievable if Stage 2 starts in Q1 2027.

---

# 7. The three things to fix this week

1. **Rewrite the "only your lawyer will hear this" strings.** It is a false representation to vulnerable users, it is in the live build, and it takes an hour.
2. **Write the POCSO protocol.** Your Executive Director carries personal criminal exposure under s.21(2) and internal escalation is not a defence.
3. **Put the question of IVR-first to the board** before any engineering budget is committed.

---

*Legal findings in §1 rest on the DPDP Act 2023 and DPDP Rules 2025 (G.S.R. 846(E), 13 Nov 2025) read directly, POCSO 2012 ss.19/21, BSA 2023 ss.132–134, the NALSA Revised PLV Scheme, and MWCD Model Guidelines under POCSO s.39. Two 2026 judgments cited (*AAA v. Linda Sema*; the DPDP constitutional challenges) post-date reliable verification and should be re-pulled by counsel before being relied on. A full annotated evidence brief with URLs and per-source verification status sits behind this review.*
