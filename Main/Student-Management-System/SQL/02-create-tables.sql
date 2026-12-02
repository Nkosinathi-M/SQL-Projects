-- Dropping Tables 
DROP TABLE IF EXISTS AssessmentResult;
DROP TABLE IF EXISTS Assessment;
DROP TABLE IF EXISTS Results;
DROP TABLE IF EXISTS CourseAssignment;
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Lecturer;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Department;

-- Creating Database Tables
CREATE TABLE Department(
	DepartmentID varchar(4) NOT NULL,
	DepartmentName varchar(50) NOT NULL,
	DepartmentCode varchar(6),
	DepartmentEmail varchar(50),
	DepartmentDescription varchar(250),
	DepartmentOfficeLocation varchar(100),
	CONSTRAINT pk_department PRIMARY KEY (DepartmentID)
);

CREATE TABLE Student(
	studentID VARCHAR(10),
	FirstName VARCHAR(50) NOT NULL,
	LastName VARCHAR(50),
	Gender VARCHAR(6),
	DateOfBirth DATE,
	Email VARCHAR(50),                -- widened from 30
	Phone VARCHAR(13),
	DepartmentID VARCHAR(4),
	CONSTRAINT studentID_pk
		PRIMARY KEY (studentID),
	CONSTRAINT fk_DepartID
		FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE Lecturer(
	LecturerID VARCHAR(6) NOT NULL,
	FirstName VARCHAR(30) NOT NULL,
	LastName VARCHAR(30) NOT NULL,
	Email VARCHAR(50),
	DepartmentID VARCHAR(4),
	CONSTRAINT pk_LecturerID PRIMARY KEY (LecturerID),
	CONSTRAINT fk_departmentId
		FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE Course(
	CourseID VARCHAR(6) NOT NULL,
	DepartmentID VARCHAR(4),          -- added (FK in your diagram)
	CourseName VARCHAR(50) NOT NULL,
	Credits INT,
	CONSTRAINT pk_CourseID PRIMARY KEY (CourseID),
	CONSTRAINT fk_course_department
		FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

CREATE TABLE CourseAssignment(
	CourseAssignmentID VARCHAR(10) NOT NULL,
	LecturerID VARCHAR(6) NOT NULL,
	CourseID VARCHAR(6),
	Semester INT,
	AcademicYear INT,
	CONSTRAINT pk_CourseAssignment
		PRIMARY KEY (CourseAssignmentID),
	CONSTRAINT fk_LecturerID
		FOREIGN KEY (LecturerID) REFERENCES Lecturer(LecturerID),
	CONSTRAINT fk_CourseID
		FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE Enrollment(
	EnrollmentID VARCHAR(10) NOT NULL,
	Semester INT,
	AcademicYear INT,
	EnrollmentDate DATE,
	Status varchar(15),
	StudentID VARCHAR(10) NOT NULL,
	CourseID VARCHAR(6),
	CONSTRAINT uq_enrollment
		UNIQUE(StudentID, CourseID, Semester, AcademicYear),
	CONSTRAINT pk_EnrollmentID
		PRIMARY KEY (EnrollmentID),
	CONSTRAINT fk_studentID
		FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
	CONSTRAINT fk_course_ID
		FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE Results(
	ResultID VARCHAR(9) NOT NULL,
	FinalMark DECIMAL(5, 2),
	Grade VARCHAR(2),
	ConfirmedDate DATE,
	EnrollmentID VARCHAR(10),
	CONSTRAINT uq_results_enrollment
		UNIQUE (EnrollmentID),
	CONSTRAINT chk_mark
		CHECK (FinalMark BETWEEN 0 AND 100),
	CONSTRAINT pk_ResultID
		PRIMARY KEY (ResultID),
	CONSTRAINT fk_EnrollmentID
		FOREIGN KEY (EnrollmentID) REFERENCES Enrollment(EnrollmentID)
);

-- NEW ------------------------------------------------------------

CREATE TABLE Assessment(
	AssessmentID VARCHAR(10) NOT NULL,
	CourseID VARCHAR(6) NOT NULL,
	AssessmentName VARCHAR(50) NOT NULL,
	AssessmentType VARCHAR(20),
	MaxMark DECIMAL(5, 2) NOT NULL,
	Weight DECIMAL(5, 2),             -- percentage of the final mark
	Semester INT,
	AcademicYear INT,
	DueDate DATE,
	Description VARCHAR(250),
	CONSTRAINT pk_AssessmentID
		PRIMARY KEY (AssessmentID),
	CONSTRAINT fk_assessment_course
		FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
	CONSTRAINT chk_maxmark
		CHECK (MaxMark > 0),
	CONSTRAINT chk_weight
		CHECK (Weight BETWEEN 0 AND 100)
);

CREATE TABLE AssessmentResult(
	AssessmentResultID VARCHAR(10) NOT NULL,
	EnrollmentID VARCHAR(10) NOT NULL,
	AssessmentID VARCHAR(10) NOT NULL,
	Mark DECIMAL(5, 2),
	SubmissionDate DATE,
	MarkedDate DATE,
	Feedback VARCHAR(250),
	Status VARCHAR(15),
	CONSTRAINT pk_AssessmentResultID
		PRIMARY KEY (AssessmentResultID),
	CONSTRAINT uq_assessmentresult
		UNIQUE (EnrollmentID, AssessmentID),
	CONSTRAINT fk_ar_enrollment
		FOREIGN KEY (EnrollmentID) REFERENCES Enrollment(EnrollmentID),
	CONSTRAINT fk_ar_assessment
		FOREIGN KEY (AssessmentID) REFERENCES Assessment(AssessmentID),
	CONSTRAINT chk_ar_mark
		CHECK (Mark >= 0)
);
