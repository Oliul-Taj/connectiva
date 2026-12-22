# Connectiva: Digital Divide Optimization Engine for Bangladesh

![ITU UMC Data Hackathon 2026](https://img.shields.io/badge/ITU%20UMC%20Data%20Hackathon%202026-6th%20of%20119%20teams-0a66c2)
![Python](https://img.shields.io/badge/Python-3.10+-3776AB?logo=python&logoColor=white)
![React](https://img.shields.io/badge/React-Vite-61DAFB?logo=react&logoColor=black)
![Flask](https://img.shields.io/badge/Flask-API-000000?logo=flask)
![scikit-learn](https://img.shields.io/badge/scikit--learn-Extra%20Trees-F7931E?logo=scikitlearn&logoColor=white)
![Leaflet](https://img.shields.io/badge/Leaflet-GIS-199900?logo=leaflet&logoColor=white)

Connectiva is an ML-based decision tool that helps plan **meaningful connectivity** across Bangladesh. It brings together ITU indicators, BTRC subscriber and tower data, and HIES household statistics. It then rates every district as **RED / YELLOW / GREEN** against a connectivity target that you set, and builds a year-by-year policy roadmap for closing the gap.

Team Connectiva built it for the **ITU Universal and Meaningful Connectivity (UMC) Data Hackathon 2026**, where it placed **6th out of 119 international teams**.

Built in March–April 2026, with the Ramgati pilot added in May 2026.

<p align="center">
  <img src="assets/screenshots/dark/dashboard-map.png" width="900" alt="Connectiva dashboard: district classification map">
</p>

---

## The problem
A district can have dozens of towers and fibre running through it and still not be *meaningfully* connected. Data may be unaffordable, digital literacy low and the gender gap wide. Connectiva looks past coverage maps and scores districts on the full set of UMC dimensions, so the bottleneck that actually matters gets the investment.

## Features
- **Interactive GIS dashboard:** All 64 districts coloured live against your target. Click any district to see its gap, subscribers, fibre, trends, budget and related news.
- **ConnectivaNet v4 model:** An Extra Trees classifier validated with Leave-Division-Out cross-validation (train on 7 divisions, test on the unseen 8th). Weighted F1 is **0.984** and weighted ROC-AUC is **0.981**.
- **PID policy simulation:** A control-theory loop works out how hard each policy lever (bandwidth, broadband, device access and so on) has to be pushed to reach the target in 1, 3, 5 or 10 years.
- **Engineer View:** ML diagnostics, feature weights and a multi-format upload parser (CSV, XLSX, JSON, PDF, DOCX) for testing new data.
- **Ramgati pilot simulator:** A local sandbox for Ramgati Upazila (Lakshmipur) built on field survey and radio QoS KPIs across 10 UMC dimensions. It produces evidence-based local policy recommendations.
- **Report generator:** Downloadable reports with recommendations, budget projections and roadmaps.
- **Day and night themes.**

---

## Screenshots

| Dashboard | Engine logic |
|---|---|
| <img src="assets/screenshots/light/dashboard-map.png" width="440"> | <img src="assets/screenshots/light/engine-logic.png" width="440"> |
| **Engineer View** | **Engineer View: diagnostics** |
| <img src="assets/screenshots/light/engineer-view-1.png" width="440"> | <img src="assets/screenshots/light/engineer-view-2.png" width="440"> |
| **Ramgati pilot** | **Ramgati pilot: policy simulator** |
| <img src="assets/screenshots/light/ramgati-pilot-1.png" width="440"> | <img src="assets/screenshots/light/ramgati-pilot-2.png" width="440"> |

<details>
<summary>Night mode and About pages</summary>

| | |
|---|---|
| <img src="assets/screenshots/dark/ramgati-pilot.png" width="440"> | <img src="assets/screenshots/dark/engineer-view.png" width="440"> |
| <img src="assets/screenshots/dark/engine-logic.png" width="440"> | <img src="assets/screenshots/dark/about-2.png" width="440"> |
| <img src="assets/screenshots/light/about-1.png" width="440"> | <img src="assets/screenshots/light/about-3.png" width="440"> |
</details>

---

## How it works

<p align="center"><img src="assets/diagrams/connectiva_system_architecture.svg" width="820" alt="System architecture"></p>

1. **Data merge** (`ml/STEP1_merge_all_data.py`): 154 ITU indicator series, BTRC division and tower data, and HIES household data are merged into district and division master tables.
2. **Feature engineering and training** (`ml/train_connectiva_v4.py`): 22 features, including internet and computer access, affordability stress, tower density, 4G share, rural–urban gap, composite stress and division one-hots. Features that would leak the label were removed.
3. **Scoring and PID engine** (`website/frontend/src/utils/engine.js`, `website/backend/app.py`): Weighted indicator scores are pushed toward the target by a PID controller to produce yearly intervention plans.
4. **Web app:** React + Vite + Leaflet frontend with a Flask REST API backend.

### Model results (v4, Leave-Division-Out, 8 folds)
| Model | F1 (weighted) | F1 (macro) |
|---|---|---|
| **Extra Trees** (selected) | **0.9842** | **0.9765** |
| Random Forest | 0.9375 | 0.9086 |
| XGBoost | 0.7205 | 0.5091 |

<p align="center"><img src="assets/model-performance.png" width="760" alt="Model performance"></p>

<details>
<summary>Exploratory analysis of ITU data</summary>

| | | |
|---|---|---|
| <img src="assets/eda/itu-eda-03.jpg" width="280"> | <img src="assets/eda/itu-eda-04.jpg" width="280"> | <img src="assets/eda/itu-eda-05.jpg" width="280"> |
| <img src="assets/eda/itu-eda-06.jpg" width="280"> | <img src="assets/eda/itu-eda-08.jpg" width="280"> | <img src="assets/eda/itu-eda-09.jpg" width="280"> |

| | |
|---|---|
| <img src="assets/eda/infographic-bangladesh-digital-evolution.png" width="360"> | <img src="assets/eda/infographic-scaling-connectivity.png" width="360"> |
</details>

<details>
<summary>Implementation roadmap and environment comparison</summary>

<img src="assets/diagrams/project_implementation_roadmap.svg" width="820">
<img src="assets/diagrams/environment_comparison.svg" width="820">
</details>

---

## Repository structure
```
connectiva/
├── setup.sh                 # one-command setup and launch (Ctrl+C stops and cleans up)
├── website/
│   ├── backend/             # Flask API: ML scoring, file parsing, news feed
│   └── frontend/            # React + Vite + Leaflet dashboard
│       ├── public/data/     # processed engine inputs (aggregated indicators, weights, district GeoJSON)
│       ├── scripts/         # Ramgati preprocessing (needs the pilot dataset)
│       └── src/             # components, context, PID/scoring engine
├── ml/                      # data merge, training pipeline, v4 model artefacts and run log
├── docs/                    # short technical report (PDF + LaTeX)
├── data/README.md           # where the raw datasets come from
└── assets/                  # screenshots, diagrams, EDA charts
```

## Run it locally
Requirements: Node.js 20+, Python 3.10+, npm 9+.

```bash
git clone https://github.com/Oliul-Taj/connectiva.git
cd connectiva
./setup.sh
```

The script creates the Python environment, installs the frontend dependencies, starts the Flask API on `:5000` and the dashboard on `:5173`, and opens the browser. When you press **Ctrl+C**, it stops both servers and deletes `node_modules` and `venv` so the folder stays small.

> The raw ITU, BTRC, HIES and Ramgati field datasets are not included (see [data/README.md](data/README.md)). The dashboard runs on the processed inputs in `website/frontend/public/data/`. The Ramgati pilot page and full retraining need the original datasets.

---

## Team Connectiva
| Member | Role |
|---|---|
| Sumaiya Sifat | Team lead: coordination, research, data sourcing |
| **Mir Oliul Pasha Taj** | System architect: ML pipeline, PID integration, system design |
| Tanim Hasan | Frontend: React UI, interactive map, visual design |
| Mahmud Refey | Statistician: preprocessing, ML evaluation, validation |
| Abdullah Al Mamun | Backend: Flask API, data pipeline, server-side ML |

## Certificate
ITU Academy acknowledgement of participation in the workshop "Data Hackathon: Bridging the digital divide by uncovering digital deserts" (online), issued 13 July 2026.

<p align="center">
  <img src="docs/certificates/itu-academy-data-hackathon-participation.jpg" width="520" alt="ITU Academy acknowledgement of participation">
</p>

## License
Built for the ITU UMC Data Hackathon 2026. © Team Connectiva. All rights reserved. The code is shared for portfolio and reference purposes.

## Reports
- [Furnished report v2 (PDF)](docs/reports/connectiva-furnished-report-v2.pdf)
- [Holistic report v2 (PDF)](docs/reports/connectiva-holistic-report-v2.pdf)
- [Step 2 report (PDF)](docs/reports/connectiva-step-2-report.pdf)
- [Descriptive summary (PDF)](docs/reports/connectiva-descriptive-summary.pdf)
- Technical reports: [0](docs/reports/connectiva-technical-report-0.pdf), [1](docs/reports/connectiva-technical-report-1.pdf), [2](docs/reports/connectiva-technical-report-2.pdf), [3](docs/reports/connectiva-technical-report-3.pdf)
- [Follow-up questionnaire and answers (PDF)](docs/reports/follow-up-questionnaire-and-answers.pdf)

## Slides
- [Step 1 slides (PDF)](docs/slides/connectiva-step-1-slides.pdf)
- [Step 2 slides (PDF)](docs/slides/connectiva-step-2-slides.pdf)

## Notes
- [Execution plan](docs/notes/connectiva-execution-plan.md)
- [Presentation pack](docs/notes/connectiva-presentation-pack.md)
- [Q&A preparation](docs/notes/connectiva-qna.md)
- [Speech](docs/notes/connectiva-speech.md)
- [Step 2 notes](docs/notes/team-connectiva-step-2.txt)

## Ramgati pilot
- [Problem description (PDF)](docs/ramgati/problem-description.pdf)
- [Comparative table from the survey, aggregated by age group (PDF)](docs/ramgati/comparative-table-from-survey.pdf)
- [Survey questions, blank form (PDF)](docs/ramgati/survey-questions-blank-form.pdf)

## Mind map and development screenshots
![Mind map](assets/notebooklm-mind-map.png)

| | | |
|---|---|---|
| ![](assets/development/01-eda-dashboard.png) | ![](assets/development/02-model-training-output.png) | ![](assets/development/03-data-merge-log.png) |
| ![](assets/development/04-notebook-files.png) | ![](assets/development/05-assistant-summary.png) | ![](assets/development/06-problem-summary.png) |
| ![](assets/development/07-field-survey-insights.png) | ![](assets/development/08-model-metrics.png) | ![](assets/development/09-correlation-table.png) |
| ![](assets/development/10-division-scores.png) | ![](assets/development/11-assistant-recommendations.png) | ![](assets/development/12-feature-notes.png) |
