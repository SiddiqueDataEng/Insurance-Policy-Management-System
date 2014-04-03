/*
 * Insurance Policy Management System
 * Project #23 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, C#
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'InsurancePolicyDB')
BEGIN
    ALTER DATABASE InsurancePolicyDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE InsurancePolicyDB;
END
GO

CREATE DATABASE InsurancePolicyDB
ON PRIMARY
(
    NAME = 'InsurancePolicyDB_Data',
    FILENAME = 'C:\SQLData\InsurancePolicyDB_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'InsurancePolicyDB_Log',
    FILENAME = 'C:\SQLData\InsurancePolicyDB_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE InsurancePolicyDB SET RECOVERY SIMPLE;
ALTER DATABASE InsurancePolicyDB SET AUTO_UPDATE_STATISTICS ON;
GO

USE InsurancePolicyDB;
GO

PRINT 'Database InsurancePolicyDB created successfully';
PRINT 'Project: Insurance Policy Management System';
PRINT 'Description: Policies, premiums, and renewals storage';
GO
