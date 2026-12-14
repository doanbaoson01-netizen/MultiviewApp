create database Multiview
use Multiview


-- Create Users table
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(255) NOT NULL
);

-- Create Channel table
CREATE TABLE Channel (
    ChannelID INT IDENTITY(1,1) PRIMARY KEY,
    ChannelHeader NVARCHAR(255) NOT NULL
);

-- Create Favorites table
CREATE TABLE Favorites (
    UserID INT NOT NULL,
    ChannelID INT NOT NULL,

    -- Composite Primary Key
    CONSTRAINT PK_Favorites PRIMARY KEY (UserID, ChannelID),

    -- Foreign Keys
    CONSTRAINT FK_Favorites_Users
        FOREIGN KEY (UserID) REFERENCES Users(UserID),

    CONSTRAINT FK_Favorites_Channel
        FOREIGN KEY (ChannelID) REFERENCES Channel(ChannelID)
);
