USE [master]
CREATE DATABASE [SEDCACADEMYDB]

USE [SEDCACADEMYDB]

CREATE TABLE Student(

	ID int IDENTITY(1,1) NOT NULL,
	FirstName nvarchar(50) NOT NULL,
	LastName nvarchar(50) NOT NULL,
	DateOfBirth Date NOT NULL,
	EnrolledDate Date NOT NULL,
	Gender nchar(1) NOT NULL,
	NationalIDNumber nvarchar(20) NOT NULL,
	StudentCardNumber nvarchar(20) NOT NULL, 
	CONSTRAINT PK_Student PRIMARY KEY (ID)
)
GO

CREATE TABLE Teacher
(
    ID int IDENTITY(1,1) NOT NULL,
    FirstName nvarchar(50) NOT NULL,
    LastName nvarchar(50) NOT NULL,
    DateOfBirth date NOT NULL,
    AcademicRank nvarchar(50) NOT NULL,
    HireDate date NOT NULL,
    CONSTRAINT [PK_Teacher] PRIMARY KEY (ID)
);
GO

CREATE TABLE Course
(
    ID int IDENTITY(1,1) NOT NULL,
    [Name] nvarchar(100) NOT NULL,
    Credit int NOT NULL,
    AcademicYear int NOT NULL,
    Semester int NOT NULL,
    CONSTRAINT [PK_Course] PRIMARY KEY (ID)
);
GO

CREATE TABLE AchievementType
(
    ID int IDENTITY(1,1) NOT NULL,
    [Name] nvarchar(50) NOT NULL,
    [Description] nvarchar(250) NULL,
    ParticipationRate decimal(5,2) NOT NULL,
    CONSTRAINT [PK_AchievementType] PRIMARY KEY(ID)
);
GO

CREATE TABLE Grade
(
    ID int IDENTITY(1,1) NOT NULL,
    StudentID int NOT NULL,
    CourseID int NOT NULL,
    TeacherID int NOT NULL,
    Grade int NOT NULL,
    Comment nvarchar(250) NULL,
    CreatedDate datetime NOT NULL,
    CONSTRAINT [PK_Grade] PRIMARY KEY(ID)
);
GO

CREATE TABLE GradeDetails
(
    ID int IDENTITY(1,1) NOT NULL,
    GradeID int NOT NULL,
    AchievementTypeID int NOT NULL,
    AchievementPoints int NOT NULL,
    AchievementMaxPoints int NOT NULL,
    AchievementDate date NOT NULL,
    CONSTRAINT [PK_GradeDetails] PRIMARY KEY(ID)
);
GO


ALTER TABLE Grade
ADD CONSTRAINT FK_Grade_Student
FOREIGN KEY (StudentID) REFERENCES Student(ID);

ALTER TABLE Grade
ADD CONSTRAINT FK_Grade_Course
FOREIGN KEY (CourseID) REFERENCES Course(ID);

ALTER TABLE Grade
ADD CONSTRAINT FK_Grade_Teacher
FOREIGN KEY (TeacherID) REFERENCES Teacher(ID);

ALTER TABLE GradeDetails
ADD CONSTRAINT FK_GradeDetails_Grade
FOREIGN KEY (GradeID) REFERENCES Grade(ID);

ALTER TABLE GradeDetails
ADD CONSTRAINT FK_GradeDetails_AchievementType
FOREIGN KEY (AchievementTypeID) REFERENCES AchievementType(ID);

--SELECT * 
--FROM Student
--SELECT * 
--FROM Teacher
--SELECT *
--FROM Course
--SELECT * 
--FROM AchievementType
--SELECT * 
--FROM Grade
--SELECT *
--FROM GradeDetails

--SELECT *
--FROM Student
--JOIN Grade ON Student.ID=Grade.StudentID