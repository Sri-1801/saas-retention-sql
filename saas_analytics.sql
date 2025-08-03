use saas_analystics;


CREATING TABLES


-- USERS TABLE
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    signup_date DATE,
    city VARCHAR(50)
);

-- FEATURES TABLE
CREATE TABLE features (
    feature_id INT PRIMARY KEY,
    feature_name VARCHAR(100),
    category VARCHAR(50)
);

-- USAGE LOGS TABLE
CREATE TABLE usage_logs (
    log_id INT PRIMARY KEY,
    user_id INT,
    feature_id INT,
    usage_date DATE,
    duration_minutes INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (feature_id) REFERENCES features(feature_id)
);

-- SUBSCRIPTIONS TABLE
CREATE TABLE subscriptions (
    user_id INT PRIMARY KEY,
    plan_type VARCHAR(20), -- free, pro, enterprise
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERTING VALUES

-- USERS
INSERT INTO users VALUES
(1, 'Alice', 'alice@example.com', '2025-06-01', 'Bangalore'),
(2, 'Bob', 'bob@example.com', '2025-05-15', 'Mumbai'),
(3, 'Charlie', 'charlie@example.com', '2025-06-20', 'Delhi'),
(4, 'Diana', 'diana@example.com', '2025-07-01', 'Hyderabad'),
(5, 'Eve', 'eve@example.com', '2025-07-10', 'Chennai');

-- FEATURES
INSERT INTO features VALUES
(1, 'Document Editor', 'Productivity'),
(2, 'Task Manager', 'Productivity'),
(3, 'Team Chat', 'Communication'),
(4, 'Video Call', 'Communication'),
(5, 'Analytics Dashboard', 'Reporting');

-- USAGE LOGS
INSERT INTO usage_logs VALUES
(101, 1, 1, '2025-07-25', 30),
(102, 1, 3, '2025-07-27', 20),
(103, 2, 2, '2025-07-20', 15),
(104, 2, 4, '2025-07-21', 25),
(105, 3, 1, '2025-07-28', 10),
(106, 4, 5, '2025-08-01', 40),
(107, 4, 3, '2025-08-02', 20),
(108, 5, 4, '2025-08-01', 5),
(109, 5, 2, '2025-08-02', 15),
(110, 5, 1, '2025-08-03', 25);

-- SUBSCRIPTIONS
INSERT INTO subscriptions VALUES
(1, 'pro', '2025-06-01', '2026-06-01', TRUE),
(2, 'free', '2025-05-15', NULL, TRUE),
(3, 'free', '2025-06-20', NULL, TRUE),
(4, 'enterprise', '2025-07-01', '2026-07-01', TRUE),
(5, 'pro', '2025-07-10', '2026-07-10', TRUE);

Analysis 1:
"Which features are most used by premium users?"

SELECT 
    f.feature_name,
    COUNT(*) AS usage_count
FROM usage_logs ul
JOIN users u ON ul.user_id = u.user_id
JOIN subscriptions s ON u.user_id = s.user_id
JOIN features f ON ul.feature_id = f.feature_id
WHERE s.plan_type IN ('pro', 'enterprise') AND s.is_active = TRUE
GROUP BY f.feature_name
ORDER BY usage_count DESC;

Analysis 2:
Top 5 Power Users Based on Time Spent

SELECT 
    u.user_id,
    u.name,
    SUM(ul.duration_minutes) AS total_time_spent
FROM usage_logs ul
JOIN users u ON ul.user_id = u.user_id
GROUP BY u.user_id, u.name
ORDER BY total_time_spent DESC
LIMIT 5;


Analysis 3:
Users at Risk of Churn (No Activity in Last 30 Days)

SELECT 
    u.user_id,
    u.name,
    MAX(ul.usage_date) AS last_active_date
FROM users u
LEFT JOIN usage_logs ul ON u.user_id = ul.user_id
GROUP BY u.user_id, u.name
HAVING MAX(ul.usage_date) IS NULL OR MAX(ul.usage_date) < DATE('2025-08-03') - INTERVAL 30 DAY;


Analysis 4:
Average Session Duration by Feature Category

SELECT 
    f.category,
    ROUND(AVG(ul.duration_minutes), 2) AS avg_session_duration
FROM usage_logs ul
JOIN features f ON ul.feature_id = f.feature_id
GROUP BY f.category
ORDER BY avg_session_duration DESC;


Analysis 5:
Time Between Signup and First Usage per User

SELECT 
    u.user_id,
    u.name,
    u.signup_date,
    MIN(ul.usage_date) AS first_usage_date,
    DATEDIFF(MIN(ul.usage_date), u.signup_date) AS days_to_first_use
FROM users u
JOIN usage_logs ul ON u.user_id = ul.user_id
GROUP BY u.user_id, u.name, u.signup_date
ORDER BY days_to_first_use;


 Analysis 6:
Weekly Active Users (WAU)
 
SELECT 
    YEAR(ul.usage_date) AS year,
    WEEK(ul.usage_date) AS week_number,
    COUNT(DISTINCT ul.user_id) AS weekly_active_users
FROM usage_logs ul
GROUP BY YEAR(ul.usage_date), WEEK(ul.usage_date)
ORDER BY year, week_number;



























