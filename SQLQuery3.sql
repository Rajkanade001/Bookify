CREATE TABLE Exchanges (
    ExchangeId INT IDENTITY(1,1) PRIMARY KEY,
    UserId INT NOT NULL,

    HaveBookTitle NVARCHAR(200) NOT NULL,
    HaveBookAuthor NVARCHAR(150) NULL,
    HaveBookCondition NVARCHAR(30) NOT NULL,
    HaveBookImageUrl NVARCHAR(500) NULL,

    WantBookTitle NVARCHAR(200) NOT NULL,
    WantBookAuthor NVARCHAR(150) NULL,

    Status NVARCHAR(30) NOT NULL DEFAULT 'Pending',  -- Pending/Approved/Completed/Rejected
    AdminNote NVARCHAR(250) NULL,

    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);
