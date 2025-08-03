# SaaS Product Usage & User Retention Analysis using SQL

## 📌 Project Objective
This project analyzes user activity and feature usage patterns for a simulated SaaS platform. The goal is to uncover insights about user engagement, product adoption, and retention using SQL — exactly like analysts in tech/product-based companies do.

---

## 🗃️ Database Schema

### 1. `users`
Stores basic user information and signup dates.

### 2. `features`
List of platform features and their categories.

### 3. `usage_logs`
Logs of feature usage per user, including duration.

### 4. `subscriptions`
Plan type (free/pro/enterprise) and active status per user.

---

## 🧠 Key SQL Analyses Performed

### 🔹 1. Most Used Features by Paying Users
Identified top features used by Pro & Enterprise plan users.

### 🔹 2. Top 5 Power Users
Ranked users based on total time spent using the app.

### 🔹 3. Inactive/Churn Risk Users
Detected users with no activity in the last 30 days.

### 🔹 4. Avg. Session Duration by Feature Category
Measured time spent by users across product areas.

### 🔹 5. Activation Delay
Calculated time between sign-up and first usage.

### 🔹 6. Weekly Active Users (WAU)
Tracked user activity trends on a weekly basis.

---

## 🔧 SQL Skills Demonstrated
- JOINs across multiple tables  
- Aggregations with `SUM`, `COUNT`, `AVG`  
- Time-based filtering using `DATEDIFF`, `WEEK`, `YEAR`  
- Segmentation with `CASE WHEN`  
- Window functions (`RANK`, `ROW_NUMBER`)  
- Behavioral metrics for user engagement  

---

## ✅ Tools Used
- MySQL (compatible with PostgreSQL)
- SQL Workbench / DBeaver (optional)
- GitHub for project showcase

---

## 👤 Author
DHANUJASRI SAGADEVAN — [GitHub Profile](https://github.com/Sri-1801)

---

## 📁 How to Run
1. Clone this repo  
2. Run `schema.sql` to create and populate the database  
3. Run queries in any SQL client  
4. Explore or extend the project with dashboards (Power BI / Tableau)

---

## 📈 Future Improvements
- Visualize WAU/MAU/Feature Usage in Power BI  
- Add A/B test data or event tracking  
- Build a user churn prediction model using SQL + Python
