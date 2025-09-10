-- 1️⃣ Create Database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- 2️⃣ Create Authors Table
CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Country VARCHAR(50)
);

-- 3️⃣ Create Books Table
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    AuthorID INT NOT NULL,
    Publisher VARCHAR(100),
    YearPublished YEAR,
    Genre VARCHAR(50),
    CONSTRAINT FK_Book_Author FOREIGN KEY (AuthorID)
        REFERENCES Authors(AuthorID)
        ON DELETE CASCADE
);

-- 4️⃣ Create Members Table
CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    MembershipDate DATE NOT NULL
);

-- 5️⃣ Create Loans Table (Many-to-Many between Books and Members)
CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    LoanDate DATE NOT NULL,
    ReturnDate DATE,
    CONSTRAINT FK_Loan_Book FOREIGN KEY (BookID)
        REFERENCES Books(BookID)
        ON DELETE CASCADE,
    CONSTRAINT FK_Loan_Member FOREIGN KEY (MemberID)
        REFERENCES Members(MemberID)
        ON DELETE CASCADE,
    CONSTRAINT UQ_Book_Member UNIQUE (BookID, MemberID, LoanDate)
);
