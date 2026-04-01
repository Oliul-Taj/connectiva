# Data

The raw datasets used to train and run Connectiva are **not included** in this repository. They come from third-party and official sources whose terms do not allow redistribution, and the Ramgati field survey contains respondent-level data.

| Dataset | Source | Used for |
|---|---|---|
| ITU indicator series (154 CSVs) | [ITU DataHub](https://datahub.itu.int/) | Training features, national trends, world comparison |
| Mobile and internet subscribers, BTS/tower counts by division | [BTRC](http://www.btrc.gov.bd/) (data provided to hackathon teams) | Infrastructure features, tower density |
| Household ICT access, poverty and affordability | Bangladesh Bureau of Statistics, HIES | Affordability, literacy and gap features |
| Ramgati survey and radio QoS KPIs | Field data provided for the ITU UMC Data Hackathon 2026 | Ramgati pilot simulator |

## Where the code expects the files
```
files/data/raw_data/          # ITU CSV indicators
files/data/processed_data/    # master_engine_data.csv, mvt_weights.csv (generated)
files/data/bgd_data/          # BTRC / HIES district & division tables, "Report (2022 to 2025)_BTS.csv"
files/data/ramgati_data/      # Ramgati survey + QoS spreadsheets (.xlsx)
```

The processed, aggregated engine inputs that the dashboard needs (`master_engine_data.csv`, `mvt_weights.csv`, `bangladesh.geojson`) are included in `website/frontend/public/data/`.

To rebuild from scratch, download the ITU indicators, place them as shown above, then run `ml/STEP1_merge_all_data.py` followed by `ml/train_connectiva_v4.py`. Paths at the top of each script may need adjusting.
