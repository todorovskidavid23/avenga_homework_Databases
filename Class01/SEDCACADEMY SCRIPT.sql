SELECT * 
FROM Student
SELECT * 
FROM Teacher
SELECT *
FROM Course
SELECT * 
FROM AchievementType
SELECT * 
FROM Grade
SELECT *
FROM GradeDetails

SELECT *
FROM Student
JOIN Grade ON Student.ID=Grade.StudentID



SELECT s.FirstName, s.LastName, g.Grade
FROM Student s
JOIN Grade g ON s.ID = g.StudentID

SELECT 
    s.FirstName,
    s.LastName,
    g.Grade
FROM Student s
JOIN Grade g ON s.ID = g.StudentID;

SELECT COUNT(*) AS StudentsCount FROM Student;
SELECT COUNT(*) AS GradesCount FROM Grade;
SELECT COUNT(*) AS CoursesCount FROM Course;
SELECT COUNT(*) AS TeachersCount FROM Teacher;
SELECT COUNT(*) AS GradeDetailsCount FROM GradeDetails;
SELECT COUNT(*) AS AchievementTypesCount FROM AchievementType;

SELECT 
    s.FirstName,
    s.LastName,
    c.Name AS CourseName,
    g.Grade
FROM Student s
JOIN Grade g ON s.ID = g.StudentID
JOIN Course c ON c.ID = g.CourseID;