# 🏭 Manufacturing Downtime Analysis

[![Microsoft Excel](https://img.shields.io/badge/Spreadsheet-Microsoft%20Excel-217346?logo=microsoftexcel&logoColor=white)](https://www.microsoft.com/microsoft-365/excel)
[![SQL Server](https://img.shields.io/badge/Database-SQL%20Server-CC292B?logo=microsoftsqlserver)](https://www.microsoft.com/sql-server)
[![Python](https://img.shields.io/badge/Analytics-Python%203.13-3776AB?logo=python)](https://www.python.org/)
[![Power BI](https://img.shields.io/badge/Dashboard-Power%20BI-F2C811?logo=powerbi)](https://powerbi.microsoft.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)

### DEPI Final Project — Team 3
> **Track:** Professional Data Analysis
> 
> **Instructor:** Eng. Mahmoud Emad

---

### Dataset Description


The project dataset contains four tables describing manufacturing productivity, product characteristics, downtime events, and downtime factors.

- Line Productivity| Batch production dates, products, operators, start times, and end times
- Products| Product flavors, package sizes, and minimum batch production times
- Line Downtime| Downtime duration by batch and downtime factor
- Downtime Factors| Downtime descriptions and operator-error classifications
- The project also includes a data dictionary describing the available tables and fields.

## Project Overview

This project analyzes a **5-day operational sample (Aug 29 – Sep 3, 2024)** from a single manufacturing line covering **38 production batches**, **6 unique products** (`CO-600`, `OR-600`, `LE-600`, etc.), and **4 line operators** (`Mac`, `Charlie`, `Dee`, `Dennis`).

Out of **64.3 hours** of total production time:
- **64.0% (41.2 hrs)** was Active Operation.
- **36.0% (23.1 hrs)** was lost to **Downtime & Delays** across **12 downtime factors**.

**Objective:** Discover root causes (human vs. mechanical), benchmark line efficiency, identify product and operator bottlenecks, and deliver an actionable roadmap to reclaim lost production capacity. Using SQL, Python, and PowerBI, the team will transform raw manufacturing data into actionable insights and develop a data-driven approach.


---

### Business Objectives

- Identify and quantify the major causes of manufacturing downtime.
- Evaluate production efficiency across products, batches, operators, and operating days.
- Compare actual production duration against minimum required batch time.
- Investigate operational patterns associated with increased downtime.
- Develop an interactive Power BI dashboard to support operational decision-making.


## 🗺️ Project Workflow

### Phase 1: Business Understanding
Translated the 36% downtime problem into 4 core strategic inquiries (*What* causes stops, *Who* is most affected, *When* delays spike, and *Which* products suffer most) and defined the Root Cause Taxonomy, OEE baseline (64%), and Operator Variability Audit.

<!-- 📸 Screenshot: Business Understanding / Scope Slide -->
<img width="2688" height="1512" alt="3" src="https://github.com/user-attachments/assets/f52fa491-0ac8-47a1-957e-2ba4956df14e" />


---

### Phase 2: Data Pipeline — Python Data Preparation
Built an automated cleaning and validation workflow using **Python (Pandas)**:
1. **Import & Explore:** Loaded raw Excel/CSV logs, inspected structure, and parsed timestamps and data types.
   <img width="956" height="566" alt="1" src="https://github.com/user-attachments/assets/6cef7492-b342-4f23-8cc8-a03b72d1aca2" />

2. **Clean & Transform:** Fixed data alignment and missing values, calculated exact durations, and handled overnight batches.
   <img width="950" height="522" alt="3" src="https://github.com/user-attachments/assets/75a5a023-6af7-4c7a-ab64-5684e8e26e90" />

3. **Validate & Export:** Balanced runtime vs. downtime totals, verified product benchmarks, and exported a clean dataset ready for SQL.
<img width="952" height="637" alt="4" src="https://github.com/user-attachments/assets/3c79697f-b77e-42ef-b730-f1fdba1bc0be" />

---

### Phase 3: Data Engineering — SQL Data Modeling & Queries
Designed a high-performance relational database in **SQL** optimized for BI reporting:
1. **Data Modeling:** Defined Primary/Foreign Keys and built a **Star Schema** mapping Fact and Dimension tables.
<img width="1100" height="565" alt="1 1" src="https://github.com/user-attachments/assets/b3be5040-595d-47eb-b374-4f3687e59b15" />

2. **Join & Aggregate:** Linked batches to the 12 downtime factors, combined products and operators, and computed total lost minutes.
<img width="1400" height="565" alt="2 2" src="https://github.com/user-attachments/assets/b451918d-7da0-49ee-8964-a8a8160a1e6b" />

3. **Query Optimization:** Created indexes and clean analytical views for direct Power BI integration.
<img width="604" height="559" alt="5" src="https://github.com/user-attachments/assets/c8322f91-f7d4-4913-a886-508b0a800b99" />

---

### Phase 4: Data Visualization — Power BI Dashboard & Insights
Developed an interactive executive dashboard in **Power BI** to uncover operational bottlenecks:
- **Visual Dashboard:** Built KPI cards, downtime gauges, trend charts, and dynamic slicers.
- **Pattern Discovery:** Highlighted top downtime factor trends, operator performance variance, and product/batch bottlenecks.
- **Data Storytelling:** Converted raw metrics into clear root-cause narratives.

<img width="959" height="539" alt="Slide1" src="https://github.com/user-attachments/assets/90203af0-1d85-486a-80a0-9756beafc237" />

1. **Project Overview**
<img width="958" height="538" alt="Slide2" src="https://github.com/user-attachments/assets/3117a927-422e-4cfa-af51-ae354f776fb9" />

2. **Production Performance**
<img width="957" height="540" alt="Slide3" src="https://github.com/user-attachments/assets/a72d53a7-b172-4e85-831c-111b7bc1e613" />

3. **Downtime Analysis**
<img width="959" height="537" alt="Slide4" src="https://github.com/user-attachments/assets/f9458f3d-bf90-4747-a431-fe19d04a77ce" />

4. **Operator Analysis**
<img width="955" height="537" alt="Slide5" src="https://github.com/user-attachments/assets/5d2eeb85-71ab-4190-a806-b414fd52db3b" />

5. **Effciency & Targets**
<img width="955" height="538" alt="Slide6" src="https://github.com/user-attachments/assets/8df6afcb-6a87-4f48-a0ce-428b0bafc5e7" />

---

### Phase 5: Strategic Report & Recommendations
Synthesized findings into an executive report focused on high-impact decisions:
- **Answered Core Questions:** Pinpointed dominant downtime causes, operator variance, and product bottlenecks.
- **Operational Recommendations:** Standardize batch procedures, schedule preventative maintenance, and implement targeted operator training & alignment.
- **Stakeholder Action Plan:** Approve an actionable ROI roadmap, set target operating baselines, and establish continuous line monitoring.

---

### Technology Stack

- Power Point: Presentation and Project Introduction
- Python: Data preprocessing, EDA, Data manipulation and Preparation.
- SQL: Data querying, transformation, and analytical calculations.
- Power BI: Interactive dashboards and business reporting.
- Git & GitHub: Version control and project documentation.

## Expected Business Outcomes

### The project aims to provide evidence-based recommendations for:

- Prioritizing the downtime causes with the greatest operational impact.
- Improving production efficiency and reducing avoidable downtime.
- Identifying differences in production performance across products and operating periods.
- Supporting next-day production planning through downtime forecasting.
- Improving the visibility of manufacturing performance through interactive reporting.

- All findings and recommendations will be based on the available dataset and validated analytical results.

---

### Team Members

- Ahmed Mahmoud Bayoumy
- Zeinab Abdullah Kenawy
- Ahmed Hesham Selmy
- Kerolos Adolf Lamay
- Nada Hussein Mohamed

### Project Supervisor | Eng. Mahmoud Emad

This project is being developed as part of the DEPI Professional Data Analyst track.

### Acknowledgments

Thanks to the DEPI (Digital Egypt Pioneers Initiative) and our project supervisor, Eng. Mahmoud Emad, for supporting the project as part of the data analytics learning journey.

## 📂 Link & External Resources

https://drive.google.com/drive/folders/1ztvcSIlySFeJOzBiOFbFidChjz5oyVTz?usp=drive_link

## 📂 Project Files & Repository Structure

```text
Manufacturing-Downtime-Analysis/
│
├── 01_Dataset/                 # Raw & cleaned CSV/Excel datasets
├── 02_Python_Preparation/      # Jupyter Notebooks / Python cleaning scripts
├── 03_SQL_Modeling/            # SQL scripts (Star Schema, Views, Queries)
├── 04_PowerBI_Dashboard/       # .pbix interactive dashboard file
├── 05_Presentation_Report/     # Final PowerPoint slides & executive report (PDF)
├── images/                     # Project screenshots displayed in README
└── README.md                   # Project documentation


