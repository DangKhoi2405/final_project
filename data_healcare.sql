-- 1. Làm sạch dữ liệu 
CREATE FUNCTION dbo.ProperCase(@text VARCHAR(255))
RETURNS VARCHAR(255)
AS
BEGIN
    DECLARE @result VARCHAR(255) = ''
    DECLARE @word VARCHAR(255)
    DECLARE @pos INT = 1
    DECLARE @len INT = LEN(@text)

    SET @text = LOWER(@text)

    WHILE @pos <= @len
    BEGIN
        IF @pos = 1 OR SUBSTRING(@text, @pos - 1, 1) = ' '
            SET @result = @result + UPPER(SUBSTRING(@text, @pos, 1))
        ELSE
            SET @result = @result + SUBSTRING(@text, @pos, 1)
        SET @pos = @pos + 1
    END
    RETURN @result
END

UPDATE data_healcare
SET Name = dbo.ProperCase(Name);

-- Tạo cột AgeGroup
ALTER TABLE data_healcare
ADD AgeGroup VARCHAR(20);

UPDATE data_healcare
SET AgeGroup = 
    CASE 
        WHEN Age < 15              THEN 'Child'
        WHEN Age BETWEEN 15 AND 24 THEN 'Youth'
        WHEN Age BETWEEN 25 AND 44 THEN 'Adult'
        WHEN Age BETWEEN 45 AND 64 THEN 'Middle Age'
    ELSE 'Senior'
END;

-- Tạo cột Length_of_Stay: số ngày nằm viện
ALTER TABLE data_healcare
ADD Length_of_Stay INT;

UPDATE data_healcare
SET Length_of_Stay = DATEDIFF(day,Date_of_Admission ,Discharge_Date);

SELECT *
FROM [healcare_data].[dbo].[data_healcare]
