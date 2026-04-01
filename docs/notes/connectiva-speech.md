# 🎤 Team Connectiva — Full Presentation Speech
### ITU UMC Data Hackathon · Step 2 Intermediate Deliverable
---

> **Speaker:** Mir Oliul Pasha Taj (System Architect) — or adapt to your team's speaker  
> **Tone:** Confident, evidence-driven, mission-oriented, interactive  
> **Duration:** ~15–20 minutes with prototype demo  
> **Style note:** Speak slowly at the opening story. Pick up pace at data slides. Drop pace again at policy recommendations for gravitas.

---

## 🎬 OPENING — The Buildup Story (Slide 1)
*(Walk to the center. Pause. Make eye contact. Don't click to slide 1 yet.)*

---

**"Before I show you any data, let me tell you about a fisherman."**

His name is Karim. He lives in Ramgati — a river-island upazila in Lakshmipur, Bangladesh, surrounded by the Meghna river. Every morning, Karim rows out to sea with 70 other fishermen. He has a mobile phone. There is a 4G tower visible from his home. NTTN fibre runs along the main road.

By every infrastructure metric? Karim is *connected.*

But Karim has never used the internet. He cannot afford it — his family spends 15% of their income just for 2 gigabytes of data. His wife has never been allowed to hold a smartphone. His daughter knows how to use TikTok but cannot fill a government form online. And nobody in his union has ever heard the words "digital literacy programme."

**Karim lives in a coverage zone. But Karim lives in a usage desert.**

*(click — advance to Slide 1)*

This is not just Karim's story. ConnectivaNet v4 — our machine learning engine — tells us this is the story of **15 RED districts**, **28 YELLOW districts** — nearly the entire country of Bangladesh, failing the ITU's own standard of Universal and Meaningful Connectivity.

We are **Team Connectiva.** And today, we are going to show you exactly what we found — and exactly what to do about it.

---

## 📊 SLIDE 1 — Title & Dashboard Overview
*(Point to the live metrics on the slide)*

Our intermediate deliverable covers three pillars that the ITU has asked for:

- **Problem description** — the evidence-based diagnosis
- **Data sources and processing** — how we built this rigorously
- **Preliminary results** — and our working prototype

What you see here are *live outputs* from our platform, Connectiva, running locally. F1-Weighted score of **0.9842.** Seven data sources. National average connectivity of 62.5% — against an 81% target in 10 years.

This is not a theoretical exercise. Everything you see today has been computed. The prototype is real.

---

## 🗺️ SLIDE 2 — Problem Statement: The Ramgati Paradox
*(Pause and let the silence build)*

"Coverage desert? No. Usage desert? Yes."

That one line is the core of our problem statement.

Ramgati Upazila has **70 towers.** 191.6 kilometres of fibre optic cable. Infrastructure comparable to a peri-urban area. But when we ran our ConnectivaNet v4 ML model on it — Ramgati scores **55.3 out of 100.** It is classified **RED.**

Why? Because infrastructure is necessary — but it is *not sufficient.*

The ITU Connect 2030 agenda and Universal Meaningful Connectivity framework defines meaningful use across five dimensions. Ramgati fails *all four measurable ones.*

And on the national level — we have an 18.6-point gap between mobile phone ownership and actual internet usage. Bangladesh needs **৳197,100 Crore** — roughly $17 billion — to close this gap over 10 years.

Our model quantifies this. And our platform turns that number into a *policy roadmap.*

> **[INTERACTIVE MOMENT]**  
> *(Ask the panel):* "By a show of hands — how many of you expected rural Bangladesh to have this level of infrastructure already deployed? This is exactly the paradox we are solving — the infrastructure is there. The barrier is elsewhere."

---

## 📐 SLIDE 3 — Problem Statement: Five UMC Dimensions
*(Speak deliberately — one dimension at a time)*

The ITU Universal Meaningful Connectivity framework has five pillars. Our model operationalises four of them. Let me walk you through what we found in Ramgati specifically.

**Infrastructure & Quality:** 70 towers, 191.6 km fibre — score: 62.1 out of 100. Only 30% of users rate quality as "good." The char islands — river islands — are completely unreached by NTTN fibre.

**Affordability:** BPL households spend *8 to 15 percent* of their income on 2 gigabytes of data. The UN target is under 2 percent. Smartphone penetration? 40 to 48 percent. Cost is cited as the barrier by 31% of offline residents.

**Digital Skills:** Internet usage drops from 85% among 18-to-25-year-olds to just 65% among those over 40. That 20-point gap means 34,500 adults in Ramgati alone have *no meaningful digital access at all.*

**Social Inclusion — Gender:** This is our most critical finding. Gender Inclusion score: **10 out of 100.** Critical. 60% of women face significant social barriers to internet use. It is the single strongest predictor — our model confirms it — of non-adoption across all features.

**Safety and Trust:** We recognise the ITU's fifth dimension. We are being transparent — we do not yet have this data. It is explicitly noted as a study limitation. Our next survey round will include cyber-safety indicators.

> *(Gesture to the panel)* These are not estimates. These are ML-confirmed, field-validated, ITU-aligned findings. Every number has a source code behind it.

---

## 📁 SLIDE 4 — Data Sources
*(Be direct and confident — data provenance is a credibility moment)*

One thing we want to be completely transparent about: the data behind this.

We used **seven data sources**. Three public — the ITU ICT Hub with 154 indicators, HIES 2022 from Bangladesh Bureau of Statistics, and BTRC's national data. Four internal — BTRC's Tower Management System, their District Infrastructure Survey, our own field survey conducted in December 2025 with 40 respondents, and geospatial overlays from OpenStreetMap and Sentinel-2 satellite imagery.

The critical point: ⚠️ BTRC's real-time operational data — TMS and DIS — is **non-public.** We accessed it through designated BTRC officials. This is real data that has *never appeared in any public repository.*

That gives Connectiva a competitive advantage that no other team using only open data can match.

---

## ⚙️ SLIDE 5 — Data Processing: ETL Overview
*(This is technical — be crisp and confident, not defensive)*

Our data pipeline starts with 767,147 rows from the ITU database — global. We filter to Bangladesh. We standardise. We handle missing data in three stages: interpolation, backward fill, forward fill. We never fabricate.

154 raw indicators. 66 had zero Bangladesh data — excluded outright. We worked with **88 usable indicators** across 26 years of data.

The output is clean, structured, reproducible. Master engine CSV. District divide CSV. Our serialised model file. All fully documented and submitted as part of this deliverable.

---

## 🔁 SLIDE 6 — ETL Pipeline Diagram
*(Use the diagram as a visual guide — walk left to right)*

This is our pipeline. Extract → Transform → Load → Analyse and Output.

Six input streams flow into transformation — filtering, standardising, handling missing data, pivoting wide, encoding survey categoricals, and engineering 22 final features.

Those 22 features feed **ConnectivaNet v4.** The output: district classifications, a policy roadmap for every single district, and a live Flask API powering our React dashboard.

The toolchain: Python, pandas, scikit-learn, geopandas. QGIS. Google Earth Engine. React with Recharts and Leaflet on the frontend.

This is not a notebook experiment. This is a *deployed system.*

---

## 📈 SLIDE 7 — Results: ConnectivaNet v4 Performance
*(This is your moment. Build energy here.)*

Let me give you the headline number. **F1-Weighted: 0.9842.**

AUC-ROC: 0.9814. Leave-Division-Out Cross-Validation — meaning we validated by withholding entire administrative divisions, not just rows. The model generalises.

> **[PROTOTYPE DEMO — START HERE]**  
> *(Open laptop / switch to localhost:5173)*

"What I'm going to show you now is live. This is our Connectiva dashboard, running locally."

*(Walk through):*
- 🗺️ **The map** — All 64 districts. 21 Green. 28 Yellow. 15 Red.
- 📍 **Ramgati** — Click it. ML Severity Score: 55.3. Four CRITICAL flags. Gender Inclusion: 10.0 out of 100.
- 📊 **Radar chart** — Ramgati versus national average across four UMC dimensions. Visual proof of the gap.
- 🏭 **Engineer View** — Confusion matrix. Feature importance weights. The model is interpretable.

> *(To the panel):* "This isn't a static report. Every district, every classification, every recommendation — generated by the model."

---

## 🏛️ SLIDE 8 — Policy Recommendations
*(Slow down. This is the policy section — speak with authority.)*

ConnectivaNet v4 doesn't just diagnose. It prescribes. We have four evidence-based policy recommendations, each anchored to a specific ITU framework.

**Recommendation 01 — Zone-Wise Differential Tariff Regulation**  
Framework: ITU-D Resolution 34, Universal Service Obligation, Connect 2030.  
Evidence: 31% of offline residents cite cost as the primary barrier. BPL families spend 8 to 15% of income on data.  
Intervention: BTRC to gazette rural upazilas for a social tariff of ≤BDT 20 per gigabyte. Digital Inclusion Vouchers of BDT 100 per month for 5 GB through VGD/VGF programmes. Zero-rate educational and government traffic — consistent with ITU-D PP Resolution 9/2022.

**Recommendation 02 — Subsidised Smartphone and LTE-A Upgrade**  
Framework: ITU-D Resolution 47, ITU-T IMT-2020, Connect 2030.  
Evidence: Upload throughput in Ramgati is 8.8 Mbps — 91% below benchmark. Smartphone penetration at 40 to 48% nationally.  
Intervention: Entry-level 4G smartphone financing at ≤BDT 3,500 over 12 months through Grameen Bank and BRAC. Remove import duty on sub-BDT 5,000 devices. Deploy LTE-A carrier aggregation on high-PRB towers — no new hardware required.

**Recommendation 03 — Age-Segmented Digital Literacy Programme**  
Framework: ITU-D Resolution 70, WSIS Action Line C7, SDG 4.  
Evidence: 34,500 adults in Ramgati cannot navigate a digital interface. 20-point usage gap between youth and adults over 40.  
Intervention: Youth track at school and union digital centres. Working-age track via mobile banking with MFI partners. Adults 40+ through Bangla e-services at mosques and health centres.

**Recommendation 04 — Women's Digital Inclusion**  
Framework: ITU-D Resolution 70 Gender, ITU-T FG AI4EE, RR No. 49.  
Evidence: Gender Inclusion score 10 out of 100. Our ML model's strongest predictor of non-adoption.  
Intervention: Mandate quarterly gender-disaggregated reporting by BTRC. Women-only "Digital Didi" sessions. Female MFS agents on char islands. Subsidised smartphone instalments for female-headed households.

Cross-cutting: LEO satellite connectivity for char islands — aligned with WRC-23 Resolution 774. And a PID-driven investment roadmap of ৳197,000 Crore over 10 years, scaling dynamically with your target.

---

## 📊 SLIDE 9 — Progress Status
*(Brief — show confidence)*

To summarise our progress: Seven data sources, 88 usable ITU indicators out of 154, F1 of 0.9842, 64 districts classified. This is our Step 2 deliverable. On time. Technically rigorous. ITU-aligned.

> **[PROTOTYPE DEMO — PART 2]**  
> *(Switch back to localhost:5173 → Engineer View)*  
> Show the confusion matrix, AUC-ROC curve, and feature importance weights live.

---

## 🚀 SLIDE 10 — Appendix: Dynamic Policy Engine
*(End on the wow moment)*

And finally — the feature that makes Connectiva truly different.

> **[PROTOTYPE DEMO — PART 3 — THE CLOSER]**  
> *(Open the Optimization Engine tab on localhost:5173)*

"Watch what happens when I change the connectivity target."

*(Move the slider from 81% to 90%.)*
*(Move the budget from $350M to $500M.)*
*(Move the timeframe from 10 years to 7 years.)*

"Every single one of 64 districts — reclassified. Every priority sequenced by a PID controller. Every budget scaled. Every year-by-year roadmap regenerated. Instantly."

This is an **Autonomous Optimization Engine.** PID controller — Kp 0.6, Ki 0.1, Kd 0.05. 22-feature ConnectivaNet v4. BTRC and ITU cost benchmarks. Dynamic 45% gap rule.

Set any target. Any budget. Any timeframe. The model tells Bangladesh exactly what to do, district by district, year by year.

---

## 🎯 CLOSING — The Ask
*(Return to the story. Circle back to Karim.)*

Karim, the fisherman in Ramgati — he is not waiting for a study. He is waiting for policy.

We have given you the model. We have given you the evidence. We have given you four recommendations anchored to ITU frameworks. And we have built you a tool that any BTRC official, any policymaker, any ministry can pick up — tomorrow — and use to make better decisions.

This is what **Team Connectiva** stands for.

We are not just classifying the digital divide. We are **solving it.**

Thank you. We are happy to take your questions.

---

> *[After applause — team stands together, ready for Q&A]**

---

*Speech duration estimate: ~15 minutes narration + ~5 minutes prototype demo = 20 minutes total*
