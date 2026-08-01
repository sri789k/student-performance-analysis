-- Query 1: Average math score by gender
SELECT gender, ROUND(AVG("math score"), 2) AS avg_math
FROM students
GROUP BY gender;

-- Query 2: Average math score by parental education
SELECT "parental level of education", ROUND(AVG("math score"), 2) AS avg_math
FROM students
GROUP BY "parental level of education"
ORDER BY avg_math DESC;

-- Query 3: Count at-risk students scoring below 40 in math
SELECT COUNT(*) AS at_risk_students
FROM students
WHERE "math score" < 40;