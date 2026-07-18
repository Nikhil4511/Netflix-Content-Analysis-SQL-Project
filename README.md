# Netflix-Content-Analysis-SQL-Project

An end-to-end **SQL data analysis project** on Netflix's content library, solving **14 real-world business problems** using MySQL — covering content distribution, ratings, genres, directors, actors, and country-wise trends.

---

## Screenshot
<img width="584" height="321" alt="Data overview screenshot" src="https://github.com/user-attachments/assets/cc514b5e-e7d4-4b06-8afc-ffba6ec7c402" />

## Screenshot
<img width="578" height="317" alt="Screenshot" src="https://github.com/user-attachments/assets/10809535-53af-40fd-935e-382528053adf" />
---

## 📁 Repository Structure

```
netflix-sql-analysis/
│
├── netflix_titles.csv              # Raw Netflix dataset (8,807 records)
├── Netflix_Analysis.sql            # Table creation + all 14 business queries
├── Data_overview_screenshot.png    # Schema screenshot
├── Screenshot.png                  # Query screenshot
└── README.md
```

---

## 📋 Dataset Overview

| Property | Details |
|---|---|
| **Source** | Netflix Titles Dataset |
| **Total Records** | 8,807 rows |
| **Content Types** | Movies & TV Shows |
| **Year Range** | 1925 – 2021 |
| **Tool Used** | MySQL (MySQL Workbench) |

### Schema — `netflix` Table

| Column | Data Type | Description |
|---|---|---|
| `show_id` | VARCHAR(6) | Unique ID for each title |
| `type` | VARCHAR(10) | Movie or TV Show |
| `title` | VARCHAR(150) | Title of the content |
| `director` | VARCHAR(208) | Director name(s) |
| `cast` | VARCHAR(1000) | Cast members |
| `country` | VARCHAR(150) | Country of production |
| `date_added` | VARCHAR(50) | Date added to Netflix |
| `release_year` | INT | Original release year |
| `rating` | VARCHAR(10) | Content rating (TV-MA, PG-13, etc.) |
| `duration` | VARCHAR(15) | Duration (min for movies / seasons for shows) |
| `listed_in` | VARCHAR(100) | Genre(s) |
| `description` | VARCHAR(250) | Short description |

---

##  Business Problems Solved — 14 Queries

| # | Problem Statement |
|---|---|
| 1 | Count the number of Movies vs TV Shows |
| 2 | Find the most common rating for Movies and TV Shows |
| 3 | List all movies released in a specific year (2020) |
| 4 | Find the Top 5 countries with the most content on Netflix |
| 5 | Identify the longest movie |
| 6 | Find content added in the last 5 years |
| 7 | Find all Movies/TV Shows by directors 'Rajiv Chilaka' & 'Haile Gerima' |
| 8 | List all TV Shows with more than 5 seasons |
| 9 | Count the number of content items in each genre |
| 10 | Find each year & average number of content releases in India on Netflix |
| 11 | List all movies that are Documentaries |
| 12 | Find all content without a director |
| 13 | Find how many movies actor 'Salman Khan' appeared in over the last 10 years |
| 14 | Find the Top 10 actors appearing in the highest number of Indian movies |

---

##  Sample Query Highlights

**Q1 — Movies vs TV Shows:**
```sql
SELECT type, COUNT(*) AS total_content
FROM netflix
GROUP BY type;
```

**Q4 — Top 5 Countries by Content:**
```sql
SELECT country, COUNT(show_id) AS total_content
FROM netflix
GROUP BY country
ORDER BY total_content DESC
LIMIT 5;
```

**Q8 — TV Shows with More than 5 Seasons:**
```sql
SELECT *
FROM netflix
WHERE type = 'TV Show'
  AND CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) > 5;
```

**Q10 — Average Yearly Content Releases in India:**
```sql
SELECT release_year, COUNT(*) AS total_content
FROM netflix
WHERE country LIKE '%India%'
GROUP BY release_year
ORDER BY release_year;
```

**Q13 — Salman Khan Movies in Last 10 Years:**
```sql
SELECT COUNT(*) AS total_movies
FROM netflix
WHERE type = 'Movie'
  AND cast LIKE '%Salman Khan%'
  AND release_year >= YEAR(CURDATE()) - 10;
```

---

##  Tech Stack

| Tool | Purpose |
|---|---|
| **MySQL** | Database creation & query execution |
| **MySQL Workbench** | SQL IDE used for writing & running queries |
| **CSV** | Raw dataset format |

---

##  How to Run This Project

### Step 1 — Clone the Repository
```bash
git clone https://github.com/your-username/netflix-sql-analysis.git
cd netflix-sql-analysis
```

### Step 2 — Set Up the Database
Open `Netflix_Analysis.sql` in **MySQL Workbench** and run:
```sql
CREATE DATABASE Netflix;
USE Netflix;
```

### Step 3 — Create the Table
The `CREATE TABLE netflix (...)` statement is already in the SQL file — just execute it.

### Step 4 — Import the Dataset
Use MySQL Workbench's **Table Data Import Wizard**:
- Right-click the `netflix` table → Table Data Import Wizard
- Select `netflix_titles.csv` and map columns

Or via CLI:
```sql
LOAD DATA INFILE '/path/to/netflix_titles.csv'
INTO TABLE netflix
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
```

### Step 5 — Run the Queries
Execute any of the 14 business problem queries from `Netflix_Analysis.sql`.

---

##  Key Insights

- 📺 Netflix has significantly more **Movies** than TV Shows in its library
- 🌍 The **United States** leads in total content, followed by India and the UK
- 🎭 **TV-MA** is the most common content rating across the platform
- 🇮🇳 **Indian content** on Netflix has grown steadily year over year
- 🚫 A large portion of titles have **NULL director** entries — a data quality issue worth noting
- ⏱️ The **longest movie** on Netflix exceeds 5+ hours in duration

---

## 👤 Author

**Nikhil**  
B.Tech CSE (AI/ML) — Ganga Institute of Technology and Management, Jhajjar 

---

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
