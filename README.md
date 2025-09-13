# 🎵 Music Store SQL Analytics Project

This project contains SQL queries to analyze a sample digital music store database.  
It answers business questions like **top customers, top-selling artists, most popular genres by country**, and more.  

---

## 📂 Project Structure

- **easy_set.sql** – Beginner-friendly queries to explore data (top invoices, best customers, etc.)
- **moderate_set.sql** – More advanced joins & filtering (rock listeners, top rock artists, longer-than-average tracks)
- **advanced_set.sql** – CTEs & window functions for deeper insights (customer spend by artist, most popular genre per country)

---

## 🛠️ Database Schema Used

The queries assume a database with the following key tables:

| Table       | Description |
|-------------|-------------|
| `employee`  | Employee details (name, title, levels, etc.) |
| `customer`  | Customers with country, name, and contact details |
| `invoice`   | Invoice header with totals and billing info |
| `invoice_line` | Invoice line items (unit price, quantity, track_id) |
| `track`     | Tracks with genre, album, milliseconds |
| `album`     | Albums with artist_id |
| `artist`    | Artists |
| `genre`     | Music genres |

---

## 🧩 Queries Overview

### **Set 1 – Easy**
| # | Question | SQL Feature |
|---|-----------|-------------|
| Q1 | Senior-most employee by job title | `ORDER BY + LIMIT` |
| Q2 | Countries with most invoices | `GROUP BY` + aggregation |
| Q3 | Top 3 invoices by total | `ORDER BY + LIMIT` |
| Q4 | City with highest revenue | `GROUP BY + SUM` |
| Q5 | Best customer (highest spend) | `GROUP BY + JOIN` |

---

### **Set 2 – Moderate**
| # | Question | SQL Feature |
|---|-----------|-------------|
| Q1 | All Rock music listeners (email, name) | `DISTINCT`, `JOIN`, `WHERE` |
| Q2 | Top 10 artists with most Rock tracks | `GROUP BY`, `COUNT`, `LIMIT` |
| Q3 | Tracks longer than average | Subquery with `AVG` |

---

### **Set 3 – Advanced**
| # | Question | SQL Feature |
|---|-----------|-------------|
| Q1 | Total spend per customer on the **best-selling artist** | `WITH (CTE)`, `GROUP BY`, `JOIN`, `ORDER BY` |
| Q2 | Most popular genre per country | `ROW_NUMBER() OVER (PARTITION BY ...)`, `GROUP BY`, `CTE` |

---

## 🚀 How to Run

1. **Import the database**  
   Use a SQL database like SQLite, MySQL, or PostgreSQL with the Chinook dataset (or similar schema).  
   Example (SQLite):
   ```bash
   sqlite3 Chinook.sqlite
