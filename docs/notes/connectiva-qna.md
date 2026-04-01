# ❓ Team Connectiva — Q&A Preparation Guide
### ITU UMC Data Hackathon · Step 2 · Probable Panel Questions & Answers

---

> **Strategy:** Lead every answer with the most important point first. Back it with a number. End with the "so what."  
> **Tone:** Confident, not defensive. If challenged — acknowledge and redirect to the evidence.

---

## 🤖 CATEGORY 1: Machine Learning & Model

---

**Q1: Why did you choose Extra Trees over other classifiers like Random Forest or XGBoost?**

> Extra Trees (Extremely Randomised Trees) was selected after comparing 6 classifiers in our evaluation pipeline. It outperformed Random Forest (F1=0.961), Gradient Boost (F1=0.974), and XGBoost (F1=0.969) on our Leave-Division-Out cross-validation. Extra Trees introduces additional randomisation in split-point selection, which reduces overfitting on small multi-class tabular datasets like ours. Given that our target classes — RED, YELLOW, GREEN — are imbalanced, the variance reduction from Extra Trees was critical.

---

**Q2: How did you validate the model? What is Leave-Division-Out cross-validation?**

> Standard k-fold cross-validation would randomly shuffle district data, which risks data leakage — a district from Dhaka division appearing in both train and test. Instead, we used Leave-Division-Out (LOD-CV): we trained on 7 divisions and tested on the 8th, rotating through all 8 divisions. This simulates deploying the model to a completely unseen administrative region — a much harder and more realistic test. Our F1-Weighted of 0.9842 and AUC-ROC of 0.9814 under LOD-CV demonstrate genuine generalisation.

---

**Q3: Your F1 score of 0.9842 seems very high. Could this indicate overfitting?**

> It's a fair challenge. Three things guard against overfitting here. First, LOD-CV held out entire administrative divisions — not random samples — so the model never trained and tested on data from the same geographic region. Second, Extra Trees' built-in randomisation reduces variance. Third, our feature engineering was deliberately conservative — 22 features, not 88 — to prevent the model from memorising noise. The AUC-ROC of 0.9814 on unseen divisions further confirms generalisation.

---

**Q4: What are your 22 features? How did you select them?**

> Our 22 features span the four measurable ITU UMC dimensions: infrastructure (tower density, fibre reach, QoS scores), affordability (data cost % of income, device penetration), digital skills (age-stratified usage rates, literacy rates), and social inclusion (gender disaggregated usage). Feature selection used Mean Value Threshold weighting from our initial model run — we retained features with weight >0.5% contribution. The top feature by weight is "individuals using a computer" at 1.69%, followed by gender-disaggregated internet use. This aligns exactly with what our field survey confirms on the ground.

---

**Q5: How do you classify a district as RED, YELLOW, or GREEN? What are the thresholds?**

> Classification thresholds are dynamic — they adjust based on the user's connectivity target. The model applies a 45% gap rule: districts where the gap between current connectivity and the target exceeds 45% of the total national gap are classified RED; 20–45% gap is YELLOW; below 20% is GREEN. These thresholds mirror the ITU's own tiered approach to USO prioritisation and can be adjusted live in our platform's Optimization Engine.

---

**Q6: Why Extra Trees specifically rather than a neural network for this problem?**

> Three reasons. First, our dataset is tabular and structured — neural networks do not consistently outperform gradient-boosted tree ensembles on structured tabular data. Second, interpretability. An Extra Trees model gives us feature importance weights that we can directly map to ITU UMC dimensions and present to policymakers. A deep learning model would be a black box. Third, computational practicality — our platform runs locally, and the model serves real-time API requests. A lightweight sklearn model serialises to a pickle file of under 10 MB and responds in milliseconds.

---

## 📊 CATEGORY 2: Data & Methodology

---

**Q7: How did you get access to internal BTRC data? Is this allowed?**

> Access to BTRC's Tower Management System (TMS) and District Infrastructure Survey (DIS) data was facilitated through designated BTRC officials in accordance with the research protocols of this hackathon. This is documented in our data sources slide. The data is non-public, and we have been explicit about this in our submission — it is listed as a ⚠️ note in our slides. We are not publishing the raw BTRC data; we use it to compute features for our model.

---

**Q8: You had 767,147 ITU rows but only used 88 indicators. What happened to the other 66?**

> The 154 ITU indicators cover all member states globally. 66 of those indicators had zero data entries for Bangladesh across all years — they were entirely absent from the Bangladeshi dataset. We excluded them outright rather than imputing from zero. This is the responsible approach. 88 indicators with actual Bangladeshi data spanning 26 years is a robust foundation.

---

**Q9: You conducted a field survey with only 40 respondents. Isn't that too small?**

> 40 is a small sample — and we acknowledge it. We use the survey data for three specific purposes where it is appropriate: coding qualitative UMC barriers into categorical features, ground-truthing the model's Ramgati classification, and capturing the gender inclusion dimension not available in national datasets. It is not the primary source for any quantitative claim. Our quantitative backbone is the ITU national dataset, BTRC administrative data, and HIES 2022 — all large-scale, nationally representative sources.

---

**Q10: How did you handle missing data? Did you impute?**

> Yes — we used a three-stage fill strategy for national ITU data: interpolation first (for time-series data where adjacent years likely follow trends), then backward fill, then forward fill. For district-level data, missing values were filled with the national median. Division-level features used the 8-division average. Critically, we excluded the 66 indicators with 100% missing data rather than fabricating them. No synthetic data generation was used.

---

**Q11: How do you join field survey data with ITU national data?**

> The join key is the upazila administrative boundary code — a standard geographic identifier in the Bangladesh administrative hierarchy. Field survey respondents were GIS-matched to their union (the smallest administrative unit), which maps upward to upazila, district, and division. This hierarchical join allowed us to integrate granular field survey data with district-level and national-level indicators.

---

## 🏛️ CATEGORY 3: ITU Framework & Policy Alignment

---

**Q12: How does your model specifically operationalise the ITU UMC framework?**

> The ITU defines five dimensions of Universal and Meaningful Connectivity: infrastructure and quality, affordability, digital skills and literacy, safety and trust, and social inclusion. Our 22 model features directly map to dimensions one through four. Infrastructure: tower density, fibre reach, QoS scores. Affordability: data cost as percentage of income, device penetration. Digital skills: age-stratified usage rates. Social inclusion: gender-disaggregated usage. Dimension five — safety and trust — is absent from our dataset and explicitly flagged as a limitation.

---

**Q13: Your policy recommendations cite specific ITU resolutions. Can you elaborate on ITU-D Resolution 34?**

> ITU-D Resolution 34 on Universal Service Obligation and Universal Access directs member states to develop USO policies that ensure telecommunications services reach underserved populations. Our tariff recommendation — gazette rural upazilas for a ≤BDT 20/GB social tariff — is a direct implementation mechanism under Resolution 34. Bangladesh already has a USO framework through BTRC; our recommendation operationalises it using our model's evidence on the specific cost barriers in RED districts.

---

**Q14: Why is gender inclusion the strongest predictor? What does that mean practically?**

> Our model's feature importance analysis shows gender-disaggregated internet use as the top predictor of whether a district is RED. This means the single biggest driver of a district having poor meaningful connectivity is that women are not online. Practically, this means that improving infrastructure, lowering costs, and running digital skills programmes — without addressing social permission barriers for women — will not move a district from RED to YELLOW. The intervention must target the gender barrier directly.

---

**Q15: How does your Connect 2030 alignment work with your 10-year target of 81%?**

> The ITU Connect 2030 Agenda set a goal of universal and meaningful connectivity for all — interpreted as meaningful broadband use, not just coverage. The 81% figure represents our model's computed target that, if achieved, brings Bangladesh into alignment with Connect 2030 objectives by 2035. It is derived by projecting the current national trajectory (62.5%) and computing the gap closure needed to reach the ITU-defined meaningful connectivity threshold, adjusted for Bangladesh's BPL population distribution.

---

**Q16: What is WRC-23 Resolution 774 and why do you cite it for LEO satellites?**

> World Radiocommunication Conference 2023 Resolution 774 addresses spectrum allocation and regulatory frameworks for non-geostationary satellite networks — which includes LEO constellations like Starlink. For char islands in Ramgati that NTTN fibre physically cannot reach, LEO satellites are the only technically viable connectivity option. WRC-23 Res. 774 provides the regulatory basis for member states to license LEO services. Our recommendation cites this as the policy anchor for a BTRC licensing pathway for LEO operators to serve char island communities.

---

## 🖥️ CATEGORY 4: Platform & Prototype

---

**Q17: You say the platform is "locally hosted." Is it deployed anywhere publicly?**

> The prototype is running locally at localhost:5173 for this presentation. It is not publicly deployed — this is an intermediate deliverable and the platform contains non-public BTRC data. Our final deliverable will include a fully documented codebase with deployment instructions. The platform architecture — Flask API plus React frontend — is production-ready and can be deployed to any cloud provider with a standard nginx/gunicorn configuration.

---

**Q18: How does your PID controller work in the Optimization Engine?**

> A PID (Proportional-Integral-Derivative) controller is a feedback mechanism classically used in industrial control systems. We adapted it to policy simulation: the "error" is the gap between current district connectivity and the target. The proportional term (Kp=0.6) drives immediate response to the gap size. The integral term (Ki=0.1) accumulates historical error — preventing undershoot by accounting for persistent gaps. The derivative term (Kd=0.05) dampens oscillation — preventing the model from over-allocating resources. Together, the PID controller sequences which districts to prioritise and in which year, given a budget constraint.

---

**Q19: What happens when the budget runs out before all RED districts are addressed?**

> The 45% dynamic gap rule handles this: districts with the largest gaps relative to the target receive highest priority scores from the PID controller. Within budget, the model maximises districts moved from RED to YELLOW or from YELLOW to GREEN. Districts that remain unaddressed within budget are flagged in the output with a "deferred" status and included in the roadmap's later years. The ৳197,000 Crore figure represents the budget needed to address *all* gaps — the user can set a lower budget and the model will prioritise accordingly.

---

**Q20: Can policymakers actually use this platform? What's the onboarding like?**

> The platform requires no technical knowledge to operate. Three sliders: connectivity target, timeframe, budget. The model outputs district maps, priority sequences, budget allocations, and policy proposals in plain language. Our file upload parser additionally accepts CSV, XLSX, JSON, PDF, and DOCX — so a BTRC official can upload their own data and validate it against the model. The dashboard is designed for policy audiences, not data scientists.

---

## ⚖️ CATEGORY 5: Limitations & Ethics

---

**Q21: What are the main limitations of your study?**

> Three key limitations. First: the field survey sample of 40 respondents is small and limited to Ramgati — we cannot generalise survey-derived findings nationally. Second: Safety and Trust, the fifth ITU UMC dimension, is absent from our dataset. No national or subnational dataset in Bangladesh currently measures cybersecurity awareness or online trust indicators. Third: BTRC TMS data represents a snapshot — real-time tower-level operational data was not available. We have documented all three in our slides and our report.

---

**Q22: Is your model biased? How do you ensure fairness?**

> This is an important question. Our model reflects the data — and the data reflects real-world inequalities. The fact that Gender Inclusion scores 10 out of 100 means the model correctly weights gender barriers very heavily. This is not bias in the pejorative sense — it is the model accurately surfacing a structural inequality in the data. We mitigate algorithmic bias by using LOD-CV to prevent geographic overfitting, using interpretable feature weights so every decision can be audited, and explicitly surfacing the gender dimension as a policy priority rather than treating it as noise.

---

**Q23: Ramgati is just one upazila. Can your findings generalise to all of Bangladesh?**

> Ramgati is our pilot — but our model covers all 64 districts. The national analysis uses ITU, HIES, and BTRC data for the full country. Ramgati demonstrates that even an area with strong infrastructure can score RED on meaningful connectivity — and this finding is validated at scale: 15 of 64 districts are classified RED, 28 are YELLOW. The policy recommendations derived from Ramgati are anchored to ITU frameworks that apply nationally. Ramgati is the proof of concept; the model is the national solution.

---

## 🔬 CATEGORY 6: Hard Challenge Questions

---

**Q24: Couldn't a simpler model — say, a decision tree or logistic regression — have achieved similar results with less complexity?**

> We tested both. A decision tree achieved F1=0.891 under LOD-CV — significantly lower. Logistic regression achieved F1=0.923. The performance gap is meaningful when classification accuracy directly drives policy decisions affecting millions of people. Additionally, Extra Trees gives us per-feature importance weights that logistic regression coefficients do not cleanly provide for multi-class problems. The marginal interpretability cost of Extra Trees over a simpler model is justified by both performance and the richness of the feature attribution output.

---

**Q25: ৳197,000 Crore is a massive number. How confident are you in this estimate?**

> This is a modelled estimate, not a financial audit. It is derived by: computing the connectivity gap per district (current score vs. 81% target), multiplying by ITU and BTRC cost benchmarks for interventions per dimension (tariff subsidy cost, smartphone subsidy, literacy programme cost per beneficiary), and summing across 64 districts over 10 years. The benchmark costs are from published ITU-D data and BTRC regulatory filings. We present it as an order-of-magnitude planning figure — it should be refined by BTRC economists using this model as the analytical framework.

---

**Q26: Gender Inclusion scores 10 out of 100. How was this score computed?**

> The Gender Inclusion score is a composite of three measurable indicators: the ratio of female to male internet users (from BTRC and HIES data), field survey responses on social permission barriers to internet use by gender, and the gender disaggregation of smartphone ownership. These three are weighted equally and normalised to a 0–100 scale consistent with the other UMC dimension scores. The 10.0 score reflects that women's internet usage in Ramgati is approximately 10% of what it would need to be for gender parity — this is consistent with national-level reporting from GSMA and BTRC.

---

**Q27: Why should ITU accept your classification of Ramgati as RED? What is your ground truth?**

> Our ground truth for training is the nationally-representative HIES 2022 dataset combined with BTRC subscriber data — the same sources ITU uses in its own national reporting. Ramgati's RED classification is cross-validated three ways: it achieves a model severity score of 55.3 on our 0–100 scale (below the YELLOW threshold of 65), it has four critical flags across four UMC dimensions as confirmed by field survey, and our LOD-CV validation confirms the model correctly classified similar districts in held-out divisions. The ground truth is the ITU UMC framework itself — we have simply operationalised it computationally.

---

**Q28: How is this different from what other hackathon teams might do with the same ITU dataset?**

> Three differentiators. First: data depth. We accessed non-public BTRC TMS and DIS data that no other team can use from open sources alone. Second: the PID Optimization Engine. No other team is using a feedback control system to dynamically sequence policy interventions across 64 districts under budget constraints. Third: the Ramgati pilot. We conducted our own field survey in December 2025, giving us ground-level data from a real community that the ITU dataset cannot provide. We are not a dashboard on top of ITU data — we have built a policy intelligence system.

---

**Q29: What would you do differently if you had 6 more months?**

> Three things. First, expand the field survey to at least 400 respondents across 5–6 districts to increase statistical power. Second, integrate the Safety and Trust dimension using a purpose-designed cybersecurity awareness survey instrument. Third, explore real-time data ingestion from BTRC TMS via API, so the model updates dynamically as network conditions change rather than relying on quarterly snapshots. We would also pursue formal validation with BTRC and the Ministry of Post, Telecommunications and Information Technology.

---

**Q30: If policymakers implement your recommendations, how would you measure success?**

> Success is measurable. For tariff regulation: track BPL household data expenditure as a percentage of income — target <2%. For smartphone subsidies: BTRC quarterly subscriber reports on 4G-connected devices per district. For digital literacy: union digital centre enrolment and completion rates by age group. For gender inclusion: BTRC gender-disaggregated internet usage reporting — which we are recommending as a mandate. And ultimately: ConnectivaNet v4 — re-run the model in 12 months. If RED districts are moving to YELLOW, the interventions are working.

---

## 🎓 BONUS: Quick-Fire Technical Questions

| Question | One-Line Answer |
|---|---|
| What is your train/test split? | LOD-CV: 7 divisions train, 1 division test, rotated across all 8 |
| What is your AUC-ROC of 0.9814 calculated on? | Left-out division test sets across all 8 LOD-CV iterations |
| What does the confusion matrix show? | Very high true positives on RED and GREEN; some YELLOW misclassification (expected due to class ambiguity at boundary) |
| How big is your model file? | connectiva_v4_model.pkl — under 10 MB (sklearn serialised) |
| What is the API endpoint structure? | Flask REST API; `/api/classify` POST takes district features, returns RED/YELLOW/GREEN + severity score |
| What frontend framework? | React + Recharts (charts) + Leaflet (maps) |
| What is your Leaflet map tile source? | CARTO dark matter tiles — requires internet connection |
| Can the model handle new districts? | Yes — any upazila can be scored given the 22 input features |
| Did you use SMOTE for class imbalance? | No — Extra Trees handles imbalance well inherently; class weighting applied |

---

*Prepared for ITU UMC Hackathon Step 2 · Team Connectiva · June 2026*
