# 🎤 Team Connectiva — Step 2 Full Presentation Pack
### ITU UMC Data Hackathon 2025 | Intermediate Deliverable

---

> [!IMPORTANT]
> This document contains three complete sections:
> **Part 1 — The Speech** (slide-by-slide, interactive, story-driven)
> **Part 2 — Execution Plan** (step-by-step presentation strategy)
> **Part 3 — Q&A Master Sheet** (technical + policy deep-dives)

---

# PART 1: THE SPEECH 🎙️
### *Full Slide-by-Slide Script — Interactive & Story-Led*

---

## 🔥 OPENING — Before the first slide even appears

> *(Walk up calmly. Pause. Make eye contact with the panel. Then begin.)*

---

**"Let me ask you something.**

**Imagine you live in a small fishing village. Your village has 70 cell towers. You have fibre optic cables running 191 kilometres right through your streets. By every infrastructure metric on paper — you are covered.**

**But you still can't afford 2GB of data without spending 15% of your monthly income. Your mother has never touched a smartphone. And the digital gender gap in your community sits at a score of… 10 out of 100.**

**You are connected. But you are not *meaningfully* connected.**

**That place is real. That place is Ramgati — a coastal upazila in Lakshmipur, Bangladesh. And that paradox is exactly why we built Connectiva."**

---

## 🖥️ SLIDE 1 — Title & Dashboard Overview

> *(Click to reveal slide. Let the dashboard screenshot breathe for a moment.)*

**"My name is [Presenter Name], and this is Team Connectiva from Bangladesh.**

We didn't build just another data dashboard. We built an **Autonomous Regional Digital Divide Optimization Engine** — a living, breathing policy intelligence system that analyzes 154 ITU indicators, 88 usable metrics, real BTRC subscriber data, household surveys, and GPS-mapped field data across all **64 districts of Bangladesh**.

Our platform — **Connectiva** — classifies every single district as RED, YELLOW, or GREEN in real time. It runs on our ML model, **ConnectivaNet v4**, which achieves an F1-weighted score of **0.9842** and AUC of **0.98**.

But before we walk you through the engine — let us tell you *why* Ramgati."

---

## 🗺️ SLIDE 2 — Problem Statement (1): The Ramgati Paradox

> *(Let the map visual register. Then lean into the data.)*

**"Ramgati is a delta upazila — remote, coastal, carved by rivers. 279,000 people. Six unions. Fishermen, farmers, day labourers, and a surprising number of aspiring freelancers.**

When our team first looked at the telecom data, we expected the usual story — no towers, no coverage, no hope. But we found something more alarming.

*[Pause]*

**Coverage desert? No. Usage desert? Yes.**

70 active towers. 191.6 kilometres of fibre backbone. But only **30% of residents rate their network quality as 'good'**. 75% are mobile-data only — no WiFi, no fibre connection at home. And BPL households spend **8 to 15% of their income just to buy 2GB of data**. The UN target? Under 2%.

Our model, ConnectivaNet v4, ran every available metric and gave Ramgati an **ML severity score of 55.3 out of 100**. Classification: **RED.**

And this is not just Ramgati. Nationally, 59.6% of Bangladeshis own a mobile phone — but only 41% use the internet. An **18.6 percentage point gap** sitting between ownership and actual meaningful use.

To close that gap to our 10-year target of 81% connectivity — we estimate a required investment of **৳197,100 Crore**. That is the scale of the challenge. And that is the scale of our answer."

---

## 📊 SLIDE 3 — Problem Statement (2): Five UMC Dimensions

> *(This is where you involve the judges. Point to each dimension.)*

**"The ITU framework for Universal and Meaningful Connectivity has five dimensions. Let me walk you through exactly how Ramgati fails each one — and why the ranking matters.**

**Infrastructure and Quality:** 70 towers, 191 km of fibre — sounds fine, right? But the char islands, the river-cut communities? NTTN fibre never reaches them. Infrastructure score: **62.1 out of 100**. Moderate, not strong.

**Affordability:** BPL households pay 8–15% of their income for data. The UN considers anything above 2% a barrier. **31% of the offline population cites cost as their primary reason.** That number comes directly from our field survey.

**Digital Skills:** 85% of 18–25 year-olds use the internet. That drops to 65% for those over 40. **34,500 adults in Ramgati have no meaningful digital access.** The skills gap is real, age-stratified, and measurable.

**Social Inclusion:** This is where it gets serious."

*[Pause. Let this land.]*

**"Gender Inclusion score: 10 out of 100. CRITICAL. 60% of women report significant social barriers to internet use. Only 10% report no barrier at all. Our model identifies gender exclusion as the single strongest predictor of non-adoption in Ramgati.**

And the fifth dimension — **Safety and Trust** — we acknowledge we do not yet have data for this. It is explicitly noted as a study limitation. Future survey rounds will include cyber-safety indicators. We are being honest with you about the edges of our data.**

ConnectivaNet v4 synthesizes four active dimensions into 22 features. The result is a classification that is scientifically grounded — and this is what it shows."

---

## ⚙️ SLIDE 4 — Data Sources

> *(Quick, confident. Show breadth.)*

**"Let's talk about where all of this comes from.**

We pulled from 7 data sources — 3 public, 4 internal:
- The **ITU ICT Hub** — 154 indicators, 767,000 rows of global data, filtered down to Bangladesh.
- **BBS HIES 2022** — household-level income, education, and expenditure data.
- **BTRC National subscriber reports** — operator-by-operator breakdown.
- **BTRC TMS** — internal tower management data, accessed through designated BTRC officials.
- **Field Survey, December 2025** — 40 respondents in Ramgati. Actual people. Actual answers.
- **OpenStreetMap and Sentinel-2 satellite data** — fibre overlay and geographic boundary confirmation.
- **BTRC DIS** — tower density by generation: 2G, 3G, 4G, mapped to upazila.

The TMS and field survey data are non-public. We accessed them through official channels — and this is exactly what gives our Ramgati pilot its evidence-based credibility."

---

## 🔬 SLIDE 5 — Data Processing & ETL

> *(Technical confidence. Judges who know data will appreciate the rigour.)*

**"Now let's talk about what we did with all of that data.**

767,147 ITU rows. We filtered to Bangladesh. Standardized column names. Coerced all numeric values. Pivoted from long to wide format. And immediately found that **66 of 154 indicators had zero Bangladesh data** — we excluded them outright. No imputation of phantom data.

For the remaining indicators, we applied a **three-stage fill strategy**: linear interpolation first, then backward fill, then forward fill. District counts missing? Replace with national median. Division features missing? Average across 8 divisions. Any remaining NaN? Column median. **No fabrication. No assumption beyond the data.**

The result: `master_engine_data.csv` — 26 years of data, 88 usable indicators. `zilla_digital_divide.csv` — 64 districts, 14 feature columns. And `connectiva_v4_model.pkl` — our serialized Extra Trees classifier, ready for inference.

All code will be submitted with the final deliverable."

---

## 🔄 SLIDE 6 — ETL Pipeline Diagram

> *(This is visual. Walk through it left to right. Keep it brisk.)*

**"Here is the full picture — from raw data to policy output in one pipeline.**

On the left: six raw sources. ITU CSVs, HIES Excel, BTRC national and internal data, field survey responses, satellite imagery.

Through the transform stage: we filter, standardize, handle missing data, pivot, encode survey categoricals, and engineer 22 features.

What lands in the load stage: four canonical files — master_engine_data, zilla_digital_divide, division_feature_matrix, and the model itself.

And the output: ConnectivaNet v4 at F1=0.9842. District UMC classification in Red, Yellow, and Green. Policy roadmaps per district. And our Flask API serving all of this live to the React dashboard you're about to see.

Tools: Python — pandas, scikit-learn, geopandas, Flask. QGIS. Google Earth Engine. React with Recharts and Leaflet."

---

## 📈 SLIDE 7 — Preliminary Results: ConnectivaNet v4

> *(This is your proof-of-work moment. Be proud but precise.)*

**"Results. Let's talk about what the model actually does.**

ConnectivaNet v4 is built on an **Extra Trees classifier** with **Leave-Division-Out Cross-Validation** — meaning we trained on 7 of Bangladesh's 8 administrative divisions, and tested on the eighth. We did this for every division, iteratively. No geographic data leakage. No shortcut validation.

F1-Weighted: **0.9842**. AUC-ROC: **0.9814**. These are not metrics we inflated — they reflect genuine generalization across unseen regions.

We evaluated three model candidates:
- **Random Forest**: F1 = 0.9375 — good, but showed geographic cluster bias toward Dhaka districts.
- **XGBoost**: F1 = 0.7205 — severe underfitting on the Yellow class due to class imbalance.
- **Extra Trees**: F1 = 0.9842 — selected. Randomized splitting eliminates bootstrap sampling bias and handles class imbalance naturally.

And here are the live platform outputs:

Our dashboard classifies all 64 districts: **21 Green. 28 Yellow. 15 Red.**

Ramgati's ML Severity Score: **55.3.** 4 critical flags raised. Gender Inclusion: **10.0 — CRITICAL.**

*[If prototype is running — live demonstration now.]*"

---

## 💡 SLIDE 8 — Policy Recommendations

> *(This is your ITU moment. Be policy-confident.)*

**"ConnectivaNet v4 is not just a classifier. It is a policy engine. And its outputs anchor directly to ITU frameworks. Let me walk you through our four priority interventions.**

---

**Intervention 01 — Zone-Wise Differential Tariff Regulation**
*Anchored to: ITU-D Resolution 34 · Universal Service Obligation · Connect 2030*

The internet access gap in Ramgati is 22.8 points. 31% of offline users cite cost as the barrier. Our recommendation: BTRC gazettes rural upazilas for a social tariff of **≤BDT 20 per GB**. Digital Inclusion Vouchers — BDT 100 per month for 5 GB, distributed through the VGD/VGF system. And zero-rating of educational and government traffic under ITU-D PP Resolution 9 of 2022.

---

**Intervention 02 — Subsidised Smartphone and LTE-A Upgrade**
*Anchored to: ITU-D Resolution 47 · ITU-T IMT-2020 · Connect 2030*

Smartphone penetration nationally sits at 40–48%. Upload throughput in Ramgati: 8.8 Mbps — 91% below benchmark. 'Individuals using a computer' is the top MVT feature in our model at a weight of 1.69%. We recommend entry-level 4G smartphones at BDT 3,500 over 12 months through Grameen or BRAC Bank microfinancing — alongside removal of import duty on sub-BDT 5,000 devices. And LTE-A carrier aggregation on high-PRB towers — no new hardware required.

---

**Intervention 03 — Age-Segmented Digital Literacy Programme**
*Anchored to: ITU-D Resolution 70 · WSIS Action Line C7 · SDG 4*

34,500 adults in Ramgati cannot navigate a digital interface. We segment by age: 18–25 receive freelancing and e-commerce training at school and union digital centres. 26–40 receive mobile banking training through MFI partners, aligned with WSIS C7. Adults 40+ receive Bangla e-service access at mosques and health centres — where trust already exists.

---

**Intervention 04 — Women's Digital Inclusion: Tackling Permission Barriers**
*Anchored to: ITU-D Resolution 70 (Gender) · ITU-T FG AI4EE · RR No. 49*

Gender Inclusion score: 10.0 out of 100. This is our most critical finding. 60% of women face significant social barriers. Our platform — not us, the platform autonomously — recommended: women-only Digital Didi literacy sessions, female MFS agents on char islands, and subsidised smartphone installment plans for female-headed households.

We are also recommending a quarterly gender and age-disaggregated internet use reporting mandate for BTRC.

---

**Cross-cutting:** LEO satellite connectivity for char islands — anchored to WRC-23 Resolution 774. And our PID-controlled investment roadmap of **৳197,000 Crore** over 10 years, dynamically scaled to budget and target."

---

## 📋 SLIDE 9 — Progress Status

> *(Confident wrap-up of where you are.)*

**"Where are we right now?**

7 data sources integrated — 3 public, 4 internal. 88 usable ITU indicators out of 154. ConnectivaNet v4 achieving F1-weighted 0.9842. 64 districts classified: 21 Green, 28 Yellow, 15 Red.

Our Step 2 deliverable was submitted by the 29 May deadline.

And what you are looking at on the screen behind me — the confusion matrix, the ROC curve, the feature importance weights, the district map — this is all live from our locally hosted platform."

---

## 🔌 SLIDE 10 — APPENDIX: Dynamic Policy Engine Demo

> *(This is your WOW moment — make it interactive.)*

**"Before we close, let me show you something that no static report can show you.**

*[Open laptop / switch to live demo]*

This is Connectiva's Dynamic Policy Engine — running live right now on localhost:5173.

I'm going to set a target connectivity of 81% for Bangladesh. I'll set the policy timeframe to 10 years. And the budget to $350 million.

*[Adjust sliders]*

Watch what happens. The engine instantly recalculates all 64 district classifications. 35 districts blink — those are your priority intervention targets. The budget scales to ৳197,000 Crore. Smart Policy Proposals appear — tariff regulation, LEO satellite for char islands. And year-by-year roadmaps generate per district, per indicator.

Now — let me change one parameter. Let me reduce the budget.

*[Reduce budget slider]*

The map reconfigures. Fewer districts get classified Green. Priority blink patterns shift. The engine redistributes optimally.

This is not a recommendation tool. This is an **autonomous optimization engine**. It does in milliseconds what would take a policy team months.

*[Pause. Look at panel.]*

We built this for Bangladesh. But the engine is generalizable to any ITU member state with similar data structures.

Thank you."

---

# PART 2: EXECUTION PLAN 📋
### *Step-by-Step Presentation Strategy*

---

## ⏱️ Timeline Overview

| Phase | Duration | What Happens |
|-------|----------|-------------|
| Room Entry & Setup | 5 min before | Laptop connected, demo app running |
| Opening Story | 2 min | No slides — pure storytelling |
| Slides 1–3 | 6 min | Context, paradox, UMC dimensions |
| Slides 4–6 | 5 min | Data sources + ETL pipeline |
| Slides 7–8 | 6 min | ML results + policy recommendations |
| Slides 9–10 + Live Demo | 5–6 min | Progress status + prototype walkthrough |
| Q&A | 10–15 min | Panel questions |
| **TOTAL** | **~30–35 min** | |

---

## 🔧 PRE-PRESENTATION CHECKLIST (Night Before)

- [ ] Run `./setup.sh` — confirm both Flask (port 5000) and Vite (port 5173) start cleanly
- [ ] Open `localhost:5173` — click Analyze and confirm 21G/28Y/15R appears
- [ ] Confirm Ramgati Pilot page loads with ML Severity Score 55.3
- [ ] Test slider interactions on Engine Logic page
- [ ] Download offline map tiles if internet may be unavailable at venue
- [ ] Close all unnecessary browser tabs and apps
- [ ] Set screen brightness to max
- [ ] Rehearse demo flow: sliders → map update → policy proposals → roadmap
- [ ] Print this speech as a physical backup

---

## 🎭 PRESENTATION ROLES (Team Assignment)

| Person | Role |
|--------|------|
| **Sumaiya Sifat (Team Lead)** | Delivers the Opening Story (Ramgati Paradox) + Policy Recommendations |
| **Mir Oliul Pasha Taj (Architect)** | Delivers ML/Technical slides + Live Demo |
| **Tanim Hasan (Frontend)** | Controls laptop, switches slides, operates demo |
| **Mahmud Refey (Statistician)** | Delivers Data Processing + ETL slide |
| **Abdullah Al Mamun (Backend)** | Stands by for technical Q&A; introduces data sources |

> [!TIP]
> Have only 2 people speaking — ideally Team Lead for story/policy, and Architect for technical/demo. Switching between too many speakers fragments the narrative flow.

---

## 🎬 STAGE FLOW — Beat by Beat

### Beat 1: Arrival & Power Move (T-5 min)
- Walk in composed. Don't rush setup visibly.
- Have Tanim quietly connect laptop and open the app
- Brief the panel: *"We have a live prototype — we'll demonstrate it during the presentation"*
- This sets expectation and builds anticipation

### Beat 2: The Opening Hook (No slides yet)
- Sumaiya walks to centre, no clicker
- Delivers the Ramgati fishing village opener verbatim (memorized)
- End with: *"That place is Ramgati. And that paradox is exactly why we built Connectiva."*
- Signal Tanim to click to Slide 1

### Beat 3: The Technical Arc (Slides 2–7)
- Move through data and ML sections at a confident, measured pace
- Do NOT apologize for complexity — own it
- Use phrases like: *"And here's what made this unusual..."* / *"This is where our data surprised us..."*
- Point at specific numbers on screen — don't just read them

### Beat 4: The Policy Moment (Slide 8)
- Slow down here. This is what ITU cares about most.
- Use the ITU resolution names naturally — they signal fluency with the framework
- Build each intervention as a story: Evidence → Insight → Action

### Beat 5: The Demo (Slides 9–10)
- Switch to live app with confidence: *"Let me show you something no report can show."*
- Do ONE complete flow: set target → analyze → read map → show proposals
- Then do ONE change: reduce budget → show recalculation
- **Do not improvise on the demo.** Know exactly what you'll click before you click it.

### Beat 6: Close
- Do not trail off. End with a declarative, forward-looking statement:
  > *"This engine was built for Bangladesh. But the architecture is generalizable to any ITU member state. Thank you."*
- Look directly at the panel. Do not look at your laptop.

---

## 🛡️ CONTINGENCY PLANS

| Problem | Response |
|---------|----------|
| Internet not working | Map tiles may not load — say *"The map tiles require internet — let me show the Engine Logic instead"* and demo sliders |
| Flask server crashes | Say *"Our backend is designed to restart cleanly"* — Tanim runs `./setup.sh` while you take questions |
| Slides not showing | Have PDF backup of slides on USB |
| Judge interrupts mid-speech | Welcome it: *"Great question — let me address that now and circle back"* |
| Demo runs slowly | Pre-click Analyze before the demo moment so results are ready |

---

# PART 3: Q&A MASTER SHEET ❓
### *Full Technical + Policy Question Bank with Model Answers*

---

## 🔵 Category 1: ML Model & Technical

**Q1: Why Extra Trees over Random Forest or XGBoost?**

> *"We evaluated all three. Random Forest gave us F1=0.9375 but showed geographic cluster bias — Dhaka-adjacent districts dominated the feature space. XGBoost hit F1=0.7205 — severe underfitting on the Yellow class due to class imbalance. Extra Trees uses randomized split thresholds instead of optimal ones, which reduces variance without bootstrap sampling bias. It also handles class imbalance naturally. The result was F1=0.9842 with genuine geographic generalization."*

---

**Q2: Isn't F1=0.9842 suspiciously high? Could this be overfitting?**

> *"We specifically designed to prevent this. We used Leave-Division-Out Cross-Validation — training on 7 of 8 administrative divisions and testing on the 8th, iteratively. Our learning curve analysis across all 8 LDO folds shows converging Train/Validation F1 scores. The gap between training and validation performance is small and stable — a classic sign of genuine generalization, not overfitting."*

---

**Q3: What are the 22 features in ConnectivaNet v4?**

> *"They fall into four categories aligned with the UMC dimensions: Infrastructure features — tower density by generation (2G/3G/4G), fibre coverage ratio, upload/download throughput benchmarks. Affordability features — cost-to-income ratio, smartphone penetration rate, digital readiness index. Skills features — age-segmented internet use rates, computer literacy proxies. Inclusion features — gender internet use gap, social barrier index score. The top weighted feature is 'individuals using a computer' at 1.69% weight."*

---

**Q4: What does your PID controller actually do?**

> *"PID stands for Proportional-Integral-Derivative — a control theory mechanism used in engineering for target tracking. We adapted it for policy simulation. The P term responds to the current gap between a district's connectivity and the target. The I term accumulates historical gaps — preventing under-investment in persistently lagging districts. The D term dampens over-correction. Parameters: Kp=0.6, Ki=0.1, Kd=0.05. The result is a budget allocation and timeline that dynamically converges toward the target without oscillation."*

---

**Q5: How do you validate district-level classifications when you have no ground truth for Green districts?**

> *"You've identified a genuine limitation — and we document it explicitly. No district currently meets the default connectivity target, so the Green class has no ground truth training examples. Our model infers Green classification from the learned boundary between Yellow and Red. Future work will either lower the classification threshold temporarily to generate Green examples, or use synthetic data generation for the minority class. We did not fabricate training labels."*

---

**Q6: How do you handle missing data — specifically the 66 excluded indicators?**

> *"The 66 indicators excluded from our model had 100% missing values for Bangladesh across all years. Including them would be fabrication. For the remaining 88 indicators, we applied a three-stage fill: linear interpolation for time-series gaps, backward fill, then forward fill. District values missing from national data were filled with the national median. Any remaining NaN received the column median. We do not extrapolate beyond the data bounds."*

---

**Q7: What is Leave-Division-Out Cross-Validation and why did you choose it over k-fold?**

> *"Standard k-fold CV randomly shuffles data — but geographically adjacent districts have correlated features. A district in Dhaka training the model and then 'testing' on another Dhaka district is not a true test of generalization. LDO-CV ensures that the model has never seen any district from a given administrative division during training. It is stricter and more representative of real-world deployment on unseen regions."*

---

## 🟡 Category 2: Data & Methodology

**Q8: You mentioned BTRC TMS data was accessed through BTRC officials — how do you ensure reproducibility?**

> *"We document the exact fields extracted from TMS and DIS in our ETL pipeline code, which will be submitted with the final deliverable. The processed outputs — `master_engine_data.csv` and `zilla_digital_divide.csv` — are fully shareable. Anyone with BTRC access rights can reproduce the extraction using our documented methodology. We also used OSM and Sentinel-2 data for independent geographic validation."*

---

**Q9: Your field survey is n=40. Isn't that too small?**

> *"For a population of 279,000, n=40 is below ideal for quantitative inference — and we acknowledge this. Our field survey is used primarily for qualitative triangulation and as a secondary feature source for the Ramgati Pilot Simulator. The core ML model is trained on ITU and BTRC national datasets. We use the survey to validate model outputs, not to train the classifier. Future rounds will expand to n=200+ with stratified sampling across gender, age, and union."*

---

**Q10: How did you handle the 'char islands' in Ramgati — areas unreachable by standard fibre?**

> *"We cross-referenced NTTN fibre overlay data with Sentinel-2 satellite imagery and OSM boundary polygons. Char island regions were flagged as excluded from standard fibre reach and separately modeled. Our LEO satellite recommendation under WRC-23 Resolution 774 is specifically targeted at these char-isolated communities. We also noted them in our connectivity score as infrastructure outliers."*

---

**Q11: The Gender Inclusion score of 10.0/100 — how is that computed?**

> *"It is derived from our field survey responses combined with BTRC gender-disaggregated subscriber data. The score is a weighted composite of: percentage of women reporting significant social barriers to internet use (60%), female vs male internet use rate gap, and female smartphone ownership ratio. It maps to a 0–100 index where 100 represents parity. A score of 10.0 indicates severe exclusion — and our model assigns it the highest feature weight for non-adoption prediction."*

---

## 🟢 Category 3: Policy & ITU Framework

**Q12: How does your tariff recommendation align with ITU Universal Service Obligation frameworks?**

> *"Our Zone-Wise Differential Tariff Regulation is explicitly anchored to ITU-D Resolution 34, which mandates that USO frameworks address affordability as a connectivity barrier. The BDT 20/GB social tariff and Digital Inclusion Voucher through VGD/VGF channels mirror successful implementations in Kenya and Rwanda — both ITU case studies in Connect 2030. Zero-rating educational traffic is directly supported by ITU-D PP Resolution 9 of 2022."*

---

**Q13: How do you ensure policy recommendations don't become politically infeasible?**

> *"We anchor every recommendation to an existing ITU resolution or BTRC regulatory precedent. We also model each intervention against real BTRC and ITU cost benchmarks — not aspirational numbers. The PID controller ensures budget constraints are respected — if a budget is set lower, the engine reallocates rather than overcommits. Our goal is evidence-based feasibility, not wishful thinking."*

---

**Q14: What is the ৳197,000 Crore estimate based on?**

> *"It is derived from BTRC infrastructure cost benchmarks per district, scaled by gap score and weighted by population. The PID controller distributes this across the 10-year timeframe at ৳19,700 Crore annually. It is a model estimate — not an audited budget. It scales dynamically in the engine: if you reduce the target from 81% to 70%, the required investment drops proportionally. We are transparent that this is a planning estimate, not a procurement figure."*

---

**Q15: You acknowledge Safety/Trust as missing — how does that affect your policy recommendations?**

> *"It affects our recommendations for cyber-safety interventions specifically. We do not have quantitative basis to recommend specific cyber-safety programmes for Ramgati at this stage. Our remaining four interventions — tariffs, devices, literacy, gender inclusion — are unaffected by this gap. We documented the limitation explicitly because scientific integrity requires it. Our next survey round will include validated cyber-safety and online trust questions aligned with the ITU framework."*

---

## 🔴 Category 4: Prototype & Engineering

**Q16: Your platform is hosted locally — what are the plans for cloud deployment?**

> *"The current architecture is containerization-ready. The Flask backend and Vite frontend are decoupled via REST API — they can be independently deployed. Cloud deployment would require BTRC data access agreements for live sync, which is a governance question beyond the hackathon scope. A static version using processed data snapshots could be deployed on GitHub Pages or Vercel in under an hour. We chose localhost to avoid exposing internal BTRC data."*

---

**Q17: The setup.sh cleans up node_modules on exit — doesn't that slow down restarts?**

> *"On first run, yes — npm install takes 2–3 minutes. But on subsequent runs in the same session, node_modules persists until Ctrl+C. The cleanup is intentional: hackathon submissions are frequently copied to new machines where absolute virtual environment paths break. Cleaning on exit ensures the next machine always runs a fresh, uncorrupted installation. We trade 3 minutes of setup for zero environment debugging."*

---

**Q18: Why React + Flask instead of a unified Next.js stack?**

> *"Our ML pipeline is Python-native — scikit-learn, pandas, geopandas. Keeping the backend in Flask allows direct Python ML inference without serialization overhead. React + Vite on the frontend gives us hot module replacement during development and excellent Leaflet and Recharts integration. A Next.js stack would require either a Python microservice or reimplementing ML inference in JavaScript — neither option is better than our current separation."*

---

**Q19: How does the file upload parser work?**

> *"The parser accepts CSV, XLSX, JSON, PDF, and DOCX files via the Engineer View upload endpoint. On receipt, Flask validates the file structure against our expected 22-feature schema. It returns a mapping report showing which uploaded columns match ConnectivaNet v4 feature requirements, which are absent, and which are unmapped extras. This allows any ITU member team to test their own district data against our model without modifying the codebase."*

---

**Q20: What happens when someone uploads data that doesn't match your schema?**

> *"The parser returns a structured validation report with three categories: matched features, missing required features, and additional columns not in our schema. We do not silently drop or impute missing uploaded features. If critical features are missing, the ML inference is blocked and the user is shown which features to add. This prevents silent accuracy degradation from partial uploads."*

---

## 🎯 BONUS: Likely Follow-Up Questions from ITU Mentors

**Q21: Can this scale beyond Bangladesh?**
> *"Yes. The pipeline is parameterized by country ISO code. Any country with ITU DataHub access can substitute 'BGD' for their own code. The feature engineering and model retraining pipeline is fully documented. The PID controller parameters would need tuning for different national connectivity trajectories, but the architecture is jurisdiction-agnostic."*

---

**Q22: How do you plan to sustain data freshness post-hackathon?**
> *"ITU DataHub publishes annual indicator updates. Our ETL pipeline is designed to re-run on new CSV dumps without code modification. BTRC data would require a formal data-sharing agreement for automated sync. In the interim, our 'Data Sync Pipeline' page in the Engineer View includes a manual upload interface for BTRC dataset updates. We built the system to age gracefully."*

---

**Q23: What is your most important finding?**
> *"Gender exclusion. A score of 10 out of 100 is not a data anomaly — it is a systems failure. Our model assigns it the highest predictive weight for non-adoption. Every infrastructure investment in Ramgati that ignores the gender barrier will underperform. That is the finding we want ITU to take away from this presentation."*

---

*End of Presentation Pack — Team Connectiva · ITU UMC Data Hackathon 2025*
