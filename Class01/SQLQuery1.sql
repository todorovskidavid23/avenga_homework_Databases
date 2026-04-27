

USE [master]
GO


CREATE DATABASE [SEDCACADEMYDB]
GO


USE [SEDCACADEMYDB]
GO



CREATE TABLE Student
(
    ID int IDENTITY(1,1) NOT NULL,
    FirstName nvarchar(50) NOT NULL,
    LastName nvarchar(50) NOT NULL,
    DateOfBirth date NOT NULL,
    EnrolledDate date NOT NULL,
    Gender nvarchar(10) NOT NULL,
    NationalIDNumber nvarchar(20) NOT NULL,
    StudentCardNumber nvarchar(20) NOT NULL
);
GO

CREATE TABLE Teacher
(
    ID int IDENTITY(1,1) NOT NULL,
    FirstName nvarchar(50) NOT NULL,
    LastName nvarchar(50) NOT NULL,
    DateOfBirth date NOT NULL,
    AcademicRank nvarchar(50) NOT NULL,
    HireDate date NOT NULL
);
GO

CREATE TABLE Course
(
    ID int IDENTITY(1,1) NOT NULL,
    Name nvarchar(100) NOT NULL,
    Credit int NOT NULL,
    AcademicYear int NOT NULL,
    Semester int NOT NULL
);
GO

CREATE TABLE AchievementType
(
    ID int IDENTITY(1,1) NOT NULL,
    Name nvarchar(50) NOT NULL,
    Description nvarchar(250) NULL,
    ParticipationRate decimal(5,2) NOT NULL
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
    CreatedDate datetime NOT NULL
);
GO

CREATE TABLE GradeDetails
(
    ID int IDENTITY(1,1) NOT NULL,
    GradeID int NOT NULL,
    AchievementTypeID int NOT NULL,
    AchievementPoints int NOT NULL,
    AchievementMaxPoints int NOT NULL,
    AchievementDate date NOT NULL
);
GO

-- PRIMARY KEYS
ALTER TABLE Student
ADD CONSTRAINT PK_Student PRIMARY KEY (ID);
GO

ALTER TABLE Teacher
ADD CONSTRAINT PK_Teacher PRIMARY KEY (ID);
GO

ALTER TABLE Course
ADD CONSTRAINT PK_Course PRIMARY KEY (ID);
GO

ALTER TABLE AchievementType
ADD CONSTRAINT PK_AchievementType PRIMARY KEY (ID);
GO

ALTER TABLE Grade
ADD CONSTRAINT PK_Grade PRIMARY KEY (ID);
GO

ALTER TABLE GradeDetails
ADD CONSTRAINT PK_GradeDetails PRIMARY KEY (ID);
GO

-- UNIQUE
ALTER TABLE Student
ADD CONSTRAINT UQ_Student_NationalIDNumber UNIQUE (NationalIDNumber);
GO

ALTER TABLE Student
ADD CONSTRAINT UQ_Student_StudentCardNumber UNIQUE (StudentCardNumber);
GO

-- DEFAULT
ALTER TABLE Grade
ADD CONSTRAINT DF_Grade_CreatedDate DEFAULT GETDATE() FOR CreatedDate;
GO

-- CHECK
ALTER TABLE Grade
ADD CONSTRAINT CHK_Grade_Grade CHECK (Grade BETWEEN 5 AND 10);
GO

ALTER TABLE AchievementType
ADD CONSTRAINT CHK_AchievementType_ParticipationRate CHECK (ParticipationRate BETWEEN 0 AND 100);
GO

ALTER TABLE GradeDetails
ADD CONSTRAINT CHK_GradeDetails_Points CHECK (AchievementPoints <= AchievementMaxPoints);
GO

-- FOREIGN KEYS
ALTER TABLE Grade
ADD CONSTRAINT FK_Grade_Student FOREIGN KEY (StudentID) REFERENCES Student(ID);
GO

ALTER TABLE Grade
ADD CONSTRAINT FK_Grade_Course FOREIGN KEY (CourseID) REFERENCES Course(ID);
GO

ALTER TABLE Grade
ADD CONSTRAINT FK_Grade_Teacher FOREIGN KEY (TeacherID) REFERENCES Teacher(ID);
GO

ALTER TABLE GradeDetails
ADD CONSTRAINT FK_GradeDetails_Grade FOREIGN KEY (GradeID) REFERENCES Grade(ID);
GO

ALTER TABLE GradeDetails
ADD CONSTRAINT FK_GradeDetails_AchievementType FOREIGN KEY (AchievementTypeID) REFERENCES AchievementType(ID);
GO