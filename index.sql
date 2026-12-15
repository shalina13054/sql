-- 1. Create a sample table
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    course TEXT NOT NULL,
    score INTEGER NOT NULL
);

-- 2. Insert sample records
INSERT INTO students (name, course, score) VALUES
    ('Aarav', 'SQL', 92),
    ('Meera', 'SQL', 85),
    ('Rohan', 'Python', 78),
    ('Ananya', 'SQL', 95),
    ('Kabir', 'Python', 88);

-- 3. Check all rows
SELECT '--- ALL STUDENTS ---';
SELECT * FROM students;

-- 4. Filter rows with WHERE and sort with ORDER BY
SELECT '--- HIGH SCORERS IN SQL ---';
SELECT name, score
FROM students
WHERE course = 'SQL' AND score >= 90
ORDER BY score DESC;

-- 5. Aggregate rows with GROUP BY
SELECT '--- AVERAGE SCORE BY COURSE ---';
SELECT course, COUNT(*) AS total_students, ROUND(AVG(score), 1) AS avg_score
FROM students
GROUP BY course;
