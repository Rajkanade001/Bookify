CREATE TABLE UserRatings (
    Id INT IDENTITY(1,1) PRIMARY KEY,

    RatedUserId INT,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Comment NVARCHAR(500),
    CreatedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (RatedUserId) REFERENCES Users(Id)
);