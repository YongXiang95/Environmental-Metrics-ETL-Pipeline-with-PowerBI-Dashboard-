# 🌦 Dirty Data Cleaners – Singapore Weather ETL Pipeline

An end-to-end **ETL data pipeline** built in Python to collect, clean, and analyze **Singapore weather data** from public APIs.  

The project extracts environmental metrics such as **PM2.5, rainfall, windspeed, and WBGT**, processes them into a structured relational database, and visualizes the results using **Power BI**.

This project demonstrates **practical data engineering workflows**, including API ingestion, data cleaning, normalization, database design, and analytics visualization.

---

# 📊 Project Overview

The goal of this project was to build a pipeline that answers the question:

> **What is the ideal region in Singapore for outdoor activities based on environmental conditions?**

By analyzing key environmental indicators such as air quality, rainfall, heat stress, and wind conditions, we can evaluate which regions are more suitable for outdoor activities or living environments.

### Environmental Metrics Analyzed

| Metric | Description |
|------|------|
| PM2.5 | Air pollution particles affecting respiratory health |
| Rainfall | Weather conditions impacting outdoor activities |
| WBGT | Heat stress index based on temperature, humidity, wind, and solar radiation |
| Windspeed | Environmental comfort and extreme weather risks |

---

# 🏗 System Architecture

The project follows a classic **ETL (Extract → Transform → Load)** pipeline.

```
Weather APIs
     │
     ▼
Extract (Python)
API Requests → JSON
     │
     ▼
Transform (Python / Pandas)
Data Cleaning
Normalization
Data Modelling
     │
     ▼
Load
PostgreSQL (Aiven Cloud Database)
     │
     ▼
Power BI
Analytics Dashboards
```

---

# ⚙️ Tech Stack

| Category | Tools |
|------|------|
| Programming | Python |
| Data Processing | Pandas |
| API Ingestion | Requests |
| Database | PostgreSQL (Aiven Cloud) |
| Database Connector | SQLAlchemy |
| SQL Utilities | sqlparse |
| Visualization | Power BI |
| Development Environment | Jupyter Notebooks |

---

# 📥 Extract Phase

The pipeline retrieves environmental data from **public weather APIs**.

### Key Implementation Steps

- Generate **hourly timestamps**
- Loop through timestamps to retrieve weather readings
- Convert JSON API responses to **Pandas DataFrames**
- Combine station and readings tables
- Export intermediate results as **CSV files**

### API Constraints

- Maximum **6 API calls per 10 seconds**
- No authentication required
- Timestamp format required for queries

Example timestamp format:

```
YYYY-MM-DD
YYYYMMDDTHH:mm:ss
```

### Extraction Performance

Extracting **10 months of hourly data** took approximately:

```
~6 hours
```

due to API rate limits.

---

# 🔄 Transform Phase

The transform stage prepares raw data for loading into a relational database.

### Key Activities

1. **Data Exploration**
2. **Data Cleaning**
3. **Data Modeling**
4. **Data Wrangling**

---

## 🔍 Data Exploration

Initial exploration revealed several issues:

| Issue | Impact |
|------|------|
| No PM2.5 stations in North-East region | Missing regional data |
| Missing rainfall and windspeed stations | Incomplete datasets |
| WBGT station coordinates changing | Invalid primary keys |

---

## 🌫 Handling Missing PM2.5 Data

Since **North-East region had no PM2.5 stations**, two approaches were considered:

**Option 1**

Use readings from the nearest measuring station.

**Option 2 (Chosen Solution)**

Take the **average PM2.5 values from neighboring regions**:

- North
- Central
- East

---

## 🌧 Missing Station Data

Rainfall and windspeed stations were missing because:

- The extract process pulled **station data for only one timestamp**
- New stations appeared later in the dataset

### Solution

Instead of re-pulling the entire dataset:

1. Compare **station tables vs reading tables**
2. Identify missing station IDs
3. Pull station metadata only for missing timestamps

This significantly **reduced API calls and saved time**.

---

## 🕰 Slowly Changing Dimensions (SCD)

One WBGT station (`S187`) had **multiple coordinates over time**, causing a primary key conflict.

### Problem

- Station ID remained constant
- Coordinates changed
- Coordinates mapped to different regions

### Solution

Implement **Slowly Changing Dimension Type 2 (SCD2)**.

This preserves **historical versions of dimension records**.

---

# 🧱 Data Modelling

The final database schema follows a **Fact Constellation Model**.

### Advantages

- Highly normalized
- Reduced update and insertion anomalies
- Easy to add new environmental metrics
- Suitable for **OLTP workloads**

### Trade-offs

- Requires **multiple joins for analysis**
- Potentially slower queries

However, **Power BI can query this model directly**.

---

# 🗄 Load Phase

The cleaned and transformed data is loaded into a **PostgreSQL database hosted on Aiven Cloud**.

---

## Database Connection

A secure connection is established using **SQLAlchemy** with SSL authentication.

Responsibilities include:

- Managing credentials
- Supporting multi-user access
- Providing a reliable environment for analytics workloads

---

## Table Creation Logic

Tables are created dynamically using SQL scripts.

Key implementation details:

- `DROP TABLE IF EXISTS` ensures schema availability
- SQL commands executed using **SQLAlchemy**
- Multiple queries handled using `sqlparse.split()`
- Transactions prevent partial table creation

---

## Data Loading

Data is loaded using the Pandas function:

```python
df.to_sql()
```

Key parameters used:

| Parameter | Purpose |
|------|------|
| `index=False` | Prevent unnecessary index column |
| `if_exists='append'` | Add data safely without overwriting |

---

# 📊 Visualization

Processed data is visualized using **Power BI dashboards**.

These dashboards allow users to analyze:

- Regional air quality
- Rainfall patterns
- Heat stress levels
- Wind conditions

The dashboards help determine **which regions are best suited for outdoor activities**.

---

# 🧠 Key Learnings

## General

- Planning the ETL pipeline structure early improves development speed
- Team communication helps identify data issues quickly

---

## Extract Phase

- Always read API documentation carefully
- APIs vary significantly in rate limits and formats

---

## Transform Phase

- Data modeling decisions strongly influence pipeline design
- Normalization improves data integrity

---

## Load Phase

- Automating schema creation simplifies database management
- Ensuring correct data types prevents downstream errors

---

## Visualization

- Choosing the correct chart type is critical
- Consistent dashboard formatting improves clarity

---

# 🚀 Project Outcome

The project successfully delivered:

✔ A fully automated **ETL pipeline**  
✔ Clean and modular Python code  
✔ Automated **schema creation and data loading**  
✔ Reliable PostgreSQL data storage  
✔ Power BI dashboards for analytics  

This pipeline forms a strong foundation for **future improvements such as scheduling, orchestration, and real-time data ingestion**.

---

# 👥 Team

**Dirty Data Cleaners**

- Yong Xiang Oh  
- Justin Pek  
- Syafiq Diah  

---

# 🔮 Future Improvements

Potential enhancements include:

- Airflow or Prefect pipeline orchestration
- Scheduled automated API extraction
- Real-time weather monitoring dashboards
- Advanced environmental analytics
- Predictive modeling for weather trends

---
