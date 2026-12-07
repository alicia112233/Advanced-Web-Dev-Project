-- Schema for the AliciaCS database, rebuilt from the queries in the site's code
-- (the original AliciaCS.mdf was not kept in the repo).
-- Safe to run on an empty Azure SQL or SQL Server database.

-- Customers. Password is a salted SHA512 hash (App_Code/Hash.cs); code is the password-reset token.
CREATE TABLE [dbo].[REGISTRATION] (
    [Id]         NVARCHAR (50)  NOT NULL PRIMARY KEY,
    [First_Name] NVARCHAR (100) NOT NULL,
    [Last_Name]  NVARCHAR (100) NOT NULL,
    [Email]      NVARCHAR (256) NOT NULL,
    [Password]   NVARCHAR (MAX) NOT NULL,
    [code]       NVARCHAR (100) NULL
);
GO

-- Staff logins. The site compares Password as plain text (MasterPage.master.cs).
CREATE TABLE [dbo].[ADMIN] (
    [AdminID]  INT            IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    [Email]    NVARCHAR (256) NOT NULL,
    [Password] NVARCHAR (100) NOT NULL
);
GO

-- Every bag in the store. Type is the bag type (Backpack, Crossbody, Handbag, Shoulder, Tote).
CREATE TABLE [dbo].[ALL_Products] (
    [ID]          NVARCHAR (50)   NOT NULL PRIMARY KEY,
    [Title]       NVARCHAR (200)  NOT NULL,
    [Description] NVARCHAR (MAX)  NULL,
    [Price]       DECIMAL (10, 2) NOT NULL,
    [Image]       NVARCHAR (300)  NULL,
    [Type]        NVARCHAR (50)   NULL
);
GO

-- Reviews. The site inserts with "VALUES (rating, review, title, bagtype)", so those
-- four must stay the only non-identity columns, in this order.
CREATE TABLE [dbo].[RATINGS] (
    [RatingID] INT            IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    [Rating]   INT            NOT NULL,
    [Review]   NVARCHAR (MAX) NULL,
    [Title]    NVARCHAR (200) NULL,
    [BagType]  NVARCHAR (50)  NULL
);
GO

CREATE TABLE [dbo].[ORDERS] (
    [OrderID]   NVARCHAR (50)  NOT NULL PRIMARY KEY,
    [FirstName] NVARCHAR (100) NULL,
    [LastName]  NVARCHAR (100) NULL,
    [Address]   NVARCHAR (500) NULL,
    [ZipCode]   NVARCHAR (20)  NULL,
    [PhoneNo]   NVARCHAR (30)  NULL
);
GO

-- Home page slider (indexBags.aspx looks up these three image paths).
CREATE TABLE [dbo].[SliderImg] (
    [Id]    INT            IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    [Image] NVARCHAR (300) NOT NULL
);
GO

-- Best seller lists, one per bag type.
CREATE TABLE [dbo].[BS_Backpacks] (
    [BS_ID] NVARCHAR (50) NOT NULL PRIMARY KEY, [BS_Image] NVARCHAR (300) NULL,
    [BS_Title] NVARCHAR (200) NULL, [BS_Price] DECIMAL (10, 2) NULL);
CREATE TABLE [dbo].[BS_Crossbody] (
    [BS_ID] NVARCHAR (50) NOT NULL PRIMARY KEY, [BS_Image] NVARCHAR (300) NULL,
    [BS_Title] NVARCHAR (200) NULL, [BS_Price] DECIMAL (10, 2) NULL);
CREATE TABLE [dbo].[BS_Handbags] (
    [BS_ID] NVARCHAR (50) NOT NULL PRIMARY KEY, [BS_Image] NVARCHAR (300) NULL,
    [BS_Title] NVARCHAR (200) NULL, [BS_Price] DECIMAL (10, 2) NULL);
CREATE TABLE [dbo].[BS_Shoulder] (
    [BS_ID] NVARCHAR (50) NOT NULL PRIMARY KEY, [BS_Image] NVARCHAR (300) NULL,
    [BS_Title] NVARCHAR (200) NULL, [BS_Price] DECIMAL (10, 2) NULL);
CREATE TABLE [dbo].[BS_Tote] (
    [BS_ID] NVARCHAR (50) NOT NULL PRIMARY KEY, [BS_Image] NVARCHAR (300) NULL,
    [BS_Title] NVARCHAR (200) NULL, [BS_Price] DECIMAL (10, 2) NULL);
GO

-- Stored procedures called by Admin-BestSeller.aspx.cs with @Action = SELECT / UPDATE / DELETE.
CREATE PROCEDURE [dbo].[Backpacks_CRUD]
    @Action NVARCHAR (10), @BookId NVARCHAR (50) = NULL, @Title NVARCHAR (200) = NULL,
    @Price DECIMAL (10, 2) = NULL, @Image NVARCHAR (300) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @Action = 'SELECT' SELECT * FROM [dbo].[BS_Backpacks];
    IF @Action = 'UPDATE' UPDATE [dbo].[BS_Backpacks] SET BS_Title = @Title, BS_Price = @Price, BS_Image = @Image WHERE BS_ID = @BookId;
    IF @Action = 'DELETE' DELETE FROM [dbo].[BS_Backpacks] WHERE BS_ID = @BookId;
END
GO

CREATE PROCEDURE [dbo].[Crossbody_CRUD]
    @Action NVARCHAR (10), @BookId NVARCHAR (50) = NULL, @Title NVARCHAR (200) = NULL,
    @Price DECIMAL (10, 2) = NULL, @Image NVARCHAR (300) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @Action = 'SELECT' SELECT * FROM [dbo].[BS_Crossbody];
    IF @Action = 'UPDATE' UPDATE [dbo].[BS_Crossbody] SET BS_Title = @Title, BS_Price = @Price, BS_Image = @Image WHERE BS_ID = @BookId;
    IF @Action = 'DELETE' DELETE FROM [dbo].[BS_Crossbody] WHERE BS_ID = @BookId;
END
GO

CREATE PROCEDURE [dbo].[Handbags_CRUD]
    @Action NVARCHAR (10), @BookId NVARCHAR (50) = NULL, @Title NVARCHAR (200) = NULL,
    @Price DECIMAL (10, 2) = NULL, @Image NVARCHAR (300) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @Action = 'SELECT' SELECT * FROM [dbo].[BS_Handbags];
    IF @Action = 'UPDATE' UPDATE [dbo].[BS_Handbags] SET BS_Title = @Title, BS_Price = @Price, BS_Image = @Image WHERE BS_ID = @BookId;
    IF @Action = 'DELETE' DELETE FROM [dbo].[BS_Handbags] WHERE BS_ID = @BookId;
END
GO

CREATE PROCEDURE [dbo].[Shoulder_CRUD]
    @Action NVARCHAR (10), @BookId NVARCHAR (50) = NULL, @Title NVARCHAR (200) = NULL,
    @Price DECIMAL (10, 2) = NULL, @Image NVARCHAR (300) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @Action = 'SELECT' SELECT * FROM [dbo].[BS_Shoulder];
    IF @Action = 'UPDATE' UPDATE [dbo].[BS_Shoulder] SET BS_Title = @Title, BS_Price = @Price, BS_Image = @Image WHERE BS_ID = @BookId;
    IF @Action = 'DELETE' DELETE FROM [dbo].[BS_Shoulder] WHERE BS_ID = @BookId;
END
GO

CREATE PROCEDURE [dbo].[Tote_CRUD]
    @Action NVARCHAR (10), @BookId NVARCHAR (50) = NULL, @Title NVARCHAR (200) = NULL,
    @Price DECIMAL (10, 2) = NULL, @Image NVARCHAR (300) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    IF @Action = 'SELECT' SELECT * FROM [dbo].[BS_Tote];
    IF @Action = 'UPDATE' UPDATE [dbo].[BS_Tote] SET BS_Title = @Title, BS_Price = @Price, BS_Image = @Image WHERE BS_ID = @BookId;
    IF @Action = 'DELETE' DELETE FROM [dbo].[BS_Tote] WHERE BS_ID = @BookId;
END
GO

-- Seed data ------------------------------------------------------------------

INSERT INTO [dbo].[SliderImg] ([Image]) VALUES (N'Images/29.jpg'), (N'Images/30.jpg'), (N'Images/32.jpg');
GO
