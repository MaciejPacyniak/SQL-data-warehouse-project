/*
=============================================================
Tworzenie bazy danych i schematów
=============================================================

Cel skryptu
    Skrypt sprawdza, czy istnieje baza danych „DataWarehouse”.
    Jeśli istnieje, usuwa ją i tworzy od nowa. Jeśli nie istnieje,
    tworzy nową bazę. Następnie tworzy w niej trzy schematy:
    „bronze”, „silver” i „gold”.

OSTRZEŻENIE
    Uruchomienie skryptu spowoduje usunięcie całej bazy danych
    „DataWarehouse”, jeśli taka baza już istnieje. Wszystkie dane
    w tej bazie zostaną trwale usunięte. Zachowaj ostrożność
    i przed uruchomieniem skryptu upewnij się, że masz kopię zapasową.
*/

USE master;
GO
-- Sprawdzenie czy istnieje już baza danych 'DataWarehouse', jzezli tak usuwamy ją. 
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

-- Tworzenie bazy danych o nazwie 'DataWarehouse'
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Tworzenie schematów
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
