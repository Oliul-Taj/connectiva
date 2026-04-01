# 🗓️ Team Connectiva — Presentation Execution Plan
### ITU UMC Data Hackathon · Step 2 · Full Walkthrough

---

## 👥 ROLES ON PRESENTATION DAY

| Person | Role During Presentation |
|---|---|
| **Sumaiya Sifat** | Opening story narrator + Problem slides (1–3) |
| **Mir Oliul Pasha Taj** | System architecture + ETL + Model + Demo (5–7, 10) |
| **Mahmud Refey** | Data sources + Processing (4–5, validation Q&A) |
| **Tanim Hasan** | Controls the laptop + Dashboard navigation during demo |
| **Abdullah Al Mamun** | Backend explainer during demo + technical Q&A |

> **Note:** If only one person is presenting, Oliul Taj covers everything as System Architect and can speak to all domains.

---

## 🛠️ PRE-PRESENTATION CHECKLIST (Night Before)

### Technical Setup
- [ ] Run `./setup.sh` to verify full system starts cleanly
- [ ] Confirm Flask backend is running on port 5000
- [ ] Confirm Vite frontend is running on port 5173
- [ ] Open `localhost:5173` — make sure all 64 districts load on map
- [ ] Navigate to Ramgati pilot — confirm severity score 55.3 loads
- [ ] Open Engineer View — confirm confusion matrix and AUC chart render
- [ ] Open Optimization Engine — drag sliders to confirm live recalculation
- [ ] Take screenshots as backup in case of internet/server issues
- [ ] Set screen resolution to 1920×1080 for projection
- [ ] Turn off all notifications (Slack, email, phone)
- [ ] Set browser to full-screen mode (F11)
- [ ] Bookmark `localhost:5173` as the first tab

### Content Setup
- [ ] Print one physical copy of the slides as your speaker notes
- [ ] Have the slide deck open as the secondary window (Alt+Tab ready)
- [ ] Team members know their speaking order and handoff signals
- [ ] Practice the Ramgati → Engineer View → Optimization Engine demo flow once

### Backup Plan
- [ ] Screenshots of the dashboard loaded in a slideshow (in case localhost fails)
- [ ] Have the video `step 1 website.mp4` ready as a fallback demo

---

## ⏱️ PRESENTATION TIMELINE

| Time | Phase | Slide | Action |
|------|-------|-------|--------|
| 0:00–1:30 | **Opening Story** | (No slide yet) | Karim the fisherman buildup. Stand center. No clicker. |
| 1:30–2:30 | **Title & Context** | Slide 1 | Click. Point to live metrics. Establish credibility. |
| 2:30–4:30 | **Ramgati Paradox** | Slide 2 | The paradox framing. Ask the interactive hand-raise question. |
| 4:30–6:00 | **Five UMC Dimensions** | Slide 3 | Walk through each dimension slowly. Gender: pause for impact. |
| 6:00–7:00 | **Data Sources** | Slide 4 | Be brief. Emphasise BTRC internal data exclusivity. |
| 7:00–8:30 | **ETL Overview** | Slide 5 | Technical but confident. Hit the key numbers (767k rows, 88 indicators). |
| 8:30–9:30 | **ETL Diagram** | Slide 6 | Walk left to right on pipeline. Point to output files. |
| 9:30–13:00 | **Results + DEMO 🔥** | Slide 7 | **Biggest moment.** Switch to localhost:5173. Map → Ramgati → Engineer View. |
| 13:00–15:30 | **Policy Recommendations** | Slide 8 | Slow down. Four recommendations, one by one. |
| 15:30–16:00 | **Progress Summary** | Slide 9 | Quick summary. Confidence moment. |
| 16:00–18:00 | **Dynamic Engine DEMO 🚀** | Slide 10 | **Closing wow.** Live slider demo. PID recalculation live. |
| 18:00–18:30 | **Closing Statement** | — | Return to Karim. End on mission. |
| 18:30–25:00 | **Q&A** | — | Team stands together. Field questions. |

---

## 🎯 STEP-BY-STEP EXECUTION FLOW

### PHASE 1: THE STORY (0:00 – 1:30)
1. Walk to center stage
2. Do NOT advance slides
3. Begin: *"Before I show you any data, let me tell you about a fisherman..."*
4. Pause after each sentence. Let it breathe.
5. End story: *"Karim lives in a usage desert."*
6. Click slide 1

**Key body language:** Hands open, not behind back. Direct eye contact with judges.

---

### PHASE 2: PROBLEM STATEMENT (1:30 – 6:00)
1. **Slide 1:** Point to the key metrics — F1 0.9842, 7 data sources, 62.5% average
2. Say clearly: *"The prototype is real. Everything you see today has been computed."*
3. **Slide 2:** Build up to the paradox. Ask the interactive question at the end.
4. **Slide 3:** Go dimension by dimension. When you reach Gender Inclusion:
   - **Stop. Pause 2 seconds.**
   - "Gender Inclusion: 10 out of 100. Not 50. Not 30. Ten."
   - Let it land before moving on.

---

### PHASE 3: DATA & ENGINEERING (6:00 – 9:30)
1. **Slide 4:** Lead with transparency — *"We want to be completely clear about our data."*
2. Emphasise BTRC internal data access — this is your competitive moat
3. **Slide 5:** Don't read every bullet. Hit the headline numbers only.
   - 767,147 rows → 88 usable indicators
   - Three-stage missing data fill — no fabrication
4. **Slide 6:** Walk the pipeline left to right physically with your hand/pointer

---

### PHASE 4: DEMO — PART 1 (9:30 – 13:00)
*(Tanim switches to the browser window)*

**Demo Script:**
1. *"What I'm going to show you is live."*
2. Open `localhost:5173` → **Map View**
   - "64 districts of Bangladesh. 21 Green. 28 Yellow. 15 Red."
   - Hover over a RED district
3. Click on **Ramgati**
   - "Severity Score: 55.3. Four critical flags."
   - Point to Gender Inclusion 10.0
4. Switch to **Radar Chart view** (Ramgati vs national)
   - "This is the gap we are closing."
5. Switch to **Engineer View**
   - Show confusion matrix: "F1 0.9842"
   - Show feature importance — Gender at top
   - *"This model is interpretable. We know why it makes every decision."*

---

### PHASE 5: POLICY RECOMMENDATIONS (13:00 – 15:30)
1. Return to slides. Advance to Slide 8.
2. Read each recommendation as a **story, not a list**
3. For each one: Evidence first → then Intervention
4. End with the cross-cutting note on LEO satellites and ৳197k Cr roadmap

---

### PHASE 6: PROGRESS + DEMO PART 2 (15:30 – 18:00)
1. **Slide 9:** Brief. *"On time. Rigorous. ITU-aligned."*
2. **Slide 10 → Switch back to browser**
3. Open **Optimization Engine tab**
4. Demo the sliders LIVE:
   - Change connectivity target from 81% → 90%
   - Change timeframe from 10 years → 7 years
   - Change budget from $350M → $600M
   - "Every district. Reclassified. Instantly."
5. Show the auto-generated Ramgati actions panel

---

### PHASE 7: CLOSING (18:00 – 18:30)
1. Return to centre. No slide needed.
2. *"Karim is not waiting for a study. He is waiting for policy."*
3. *"We are Team Connectiva. We are not just classifying the digital divide. We are solving it."*
4. *"Thank you. We welcome your questions."*
5. Entire team stands together

---

## 💡 INTERACTIVE ENGAGEMENT MOMENTS

| When | What to Do |
|------|----------|
| After Ramgati Paradox | Ask panel: *"How many expected this level of infrastructure already?"* |
| During Demo — Map | *"Pick a district — any district — and I'll show you its classification."* (If time allows) |
| During Optimization Engine | *"What connectivity target should Bangladesh set? Let's see what the model says."* Change slider live. |
| Before Policy Recs | *"If you had to fix one barrier first — cost, device, skills, or gender — which would it be?"* |

---

## 🚨 CONTINGENCY PLAN

| Problem | Solution |
|---------|---------|
| `localhost:5173` won't load | Switch to pre-recorded demo video `step 1 website.mp4` |
| Browser crashes | Reopen; slides alone carry the story |
| Slide clicker dies | Use keyboard arrow keys |
| Presenter loses track | Physical printed copy of speech as notes |
| Internet cuts out (map tiles fail) | Continue — model data still works, tiles are cosmetic |
| Microphone issue | Project voice, stay close to panel |

---

## 🎤 HANDOFF SIGNALS (FOR TEAM PRESENTATIONS)

- Sumaiya ends with: *"...and now our System Architect will walk you through how we built this."* → **Oliul Taj takes over**
- Oliul at end of ETL: *"...and Mahmud can speak to the validation methodology."* → **Mahmud for 30 seconds**
- Oliul at demo end: *"Back to the full team for recommendations."* → **Team stands together**

---

## 📋 POST-PRESENTATION PROTOCOL

1. **Stay standing** — don't sit down during Q&A
2. Let the question finish completely before answering
3. Designate who answers which type of question:
   - ML/model questions → Oliul Taj
   - Data/preprocessing → Mahmud Refey
   - Policy/ITU framework → Sumaiya Sifat
   - Frontend/UI → Tanim Hasan
   - Backend/API → Abdullah Al Mamun
4. If you don't know an answer: *"That's an excellent question. We'd like to address that in our final report — we can follow up with a detailed response."*
5. After judges leave — collect any feedback immediately

---
*Last updated: June 2026 · Team Connectiva*
