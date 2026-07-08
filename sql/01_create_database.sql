USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'ProviderQualityDB')
    DROP DATABASE ProviderQualityDB;
GO

CREATE DATABASE ProviderQualityDB;
GO

USE ProviderQualityDB;
GO

PRINT 'ProviderQualityDB created successfully.';