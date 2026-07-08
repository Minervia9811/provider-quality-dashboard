USE ProviderQualityDB;
GO

-- Hospitals (50 hospitals)
INSERT INTO Hospitals (HospitalName, State, HospitalType, BedCount, TeachingStatus, UrbanRural) VALUES
('Memorial Medical Center',        'TX', 'Academic',        850, 'Teaching',     'Urban'),
('St. Luke''s Community Hospital', 'TX', 'Community',       320, 'Non-Teaching', 'Urban'),
('Riverside Regional Medical',     'TX', 'Academic',        620, 'Teaching',     'Urban'),
('Hill Country Medical Center',    'TX', 'Critical Access',  25, 'Non-Teaching', 'Rural'),
('Northside General Hospital',     'TX', 'Community',       410, 'Non-Teaching', 'Urban'),
('University Health System',       'TX', 'Academic',        950, 'Teaching',     'Urban'),
('Pinecrest Community Hospital',   'TX', 'Community',       180, 'Non-Teaching', 'Rural'),
('Gulf Coast Medical Center',      'TX', 'Community',       290, 'Non-Teaching', 'Urban'),
('Prairie View Hospital',          'TX', 'Critical Access',  18, 'Non-Teaching', 'Rural'),
('Sunset Regional Medical',        'TX', 'Community',       375, 'Non-Teaching', 'Urban'),
('Mercy General Hospital',         'LA', 'Community',       440, 'Non-Teaching', 'Urban'),
('Tulane Medical Center',          'LA', 'Academic',        720, 'Teaching',     'Urban'),
('Bayou Community Hospital',       'LA', 'Community',       210, 'Non-Teaching', 'Urban'),
('Delta Regional Medical',         'LA', 'Community',       330, 'Non-Teaching', 'Rural'),
('Crescent City Hospital',         'LA', 'Academic',        580, 'Teaching',     'Urban'),
('Ozark Medical Center',           'AR', 'Community',       260, 'Non-Teaching', 'Urban'),
('River Valley Hospital',          'AR', 'Community',       190, 'Non-Teaching', 'Rural'),
('Highlands Medical Center',       'AR', 'Critical Access',  22, 'Non-Teaching', 'Rural'),
('Capitol Regional Hospital',      'AR', 'Community',       380, 'Non-Teaching', 'Urban'),
('Frontier Medical Center',        'AR', 'Critical Access',  15, 'Non-Teaching', 'Rural'),
('Sooner Health System',           'OK', 'Academic',        680, 'Teaching',     'Urban'),
('Cherokee Community Hospital',    'OK', 'Community',       240, 'Non-Teaching', 'Urban'),
('Plains Regional Medical',        'OK', 'Community',       310, 'Non-Teaching', 'Rural'),
('Cimarron Valley Hospital',       'OK', 'Critical Access',  20, 'Non-Teaching', 'Rural'),
('Metro Health Center',            'OK', 'Community',       450, 'Non-Teaching', 'Urban'),
('Cascade Medical Center',         'OR', 'Community',       360, 'Non-Teaching', 'Urban'),
('Pacific Coast Hospital',         'OR', 'Academic',        790, 'Teaching',     'Urban'),
('Willamette Valley Medical',      'OR', 'Community',       220, 'Non-Teaching', 'Rural'),
('Blue Mountain Hospital',         'OR', 'Critical Access',  16, 'Non-Teaching', 'Rural'),
('Emerald City Medical',           'OR', 'Community',       480, 'Non-Teaching', 'Urban'),
('Piedmont Regional Hospital',     'NC', 'Community',       390, 'Non-Teaching', 'Urban'),
('Blue Ridge Medical Center',      'NC', 'Community',       175, 'Non-Teaching', 'Rural'),
('Cape Fear Valley Hospital',      'NC', 'Academic',        640, 'Teaching',     'Urban'),
('Catawba Valley Medical',         'NC', 'Community',       280, 'Non-Teaching', 'Urban'),
('Research Triangle Hospital',     'NC', 'Academic',        880, 'Teaching',     'Urban'),
('Suncoast Medical Center',        'FL', 'Community',       420, 'Non-Teaching', 'Urban'),
('Everglades Regional Hospital',   'FL', 'Community',       310, 'Non-Teaching', 'Urban'),
('Space Coast Medical Center',     'FL', 'Community',       290, 'Non-Teaching', 'Urban'),
('Panhandle Community Hospital',   'FL', 'Critical Access',  28, 'Non-Teaching', 'Rural'),
('Tampa Bay Health System',        'FL', 'Academic',        760, 'Teaching',     'Urban'),
('Lakefront Medical Center',       'OH', 'Community',       350, 'Non-Teaching', 'Urban'),
('Buckeye Regional Hospital',      'OH', 'Community',       270, 'Non-Teaching', 'Urban'),
('Great Lakes Medical Center',     'OH', 'Academic',        830, 'Teaching',     'Urban'),
('Ohio Valley Hospital',           'OH', 'Community',       195, 'Non-Teaching', 'Rural'),
('Heartland Medical Center',       'OH', 'Community',       410, 'Non-Teaching', 'Urban'),
('Rocky Mountain Hospital',        'CO', 'Community',       380, 'Non-Teaching', 'Urban'),
('Centennial Medical Center',      'CO', 'Academic',        710, 'Teaching',     'Urban'),
('Front Range Community Hospital', 'CO', 'Community',       245, 'Non-Teaching', 'Urban'),
('Mesa Valley Hospital',           'CO', 'Critical Access',  19, 'Non-Teaching', 'Rural'),
('Alpine Medical Center',          'CO', 'Critical Access',  12, 'Non-Teaching', 'Rural');
GO

-- Quality Measures (15 measures)
INSERT INTO QualityMeasures (MeasureCode, MeasureName, MeasureCategory, Direction, NationalBenchmark) VALUES
('READM-30-HF',   '30-Day Heart Failure Readmission Rate',        'Readmission', 'Lower=Better', 0.2150),
('READM-30-AMI',  '30-Day Heart Attack Readmission Rate',         'Readmission', 'Lower=Better', 0.1650),
('READM-30-PN',   '30-Day Pneumonia Readmission Rate',            'Readmission', 'Lower=Better', 0.1620),
('MORT-30-HF',    '30-Day Heart Failure Mortality Rate',          'Mortality',   'Lower=Better', 0.1140),
('MORT-30-AMI',   '30-Day Heart Attack Mortality Rate',           'Mortality',   'Lower=Better', 0.1290),
('MORT-30-PN',    '30-Day Pneumonia Mortality Rate',              'Mortality',   'Lower=Better', 0.0930),
('PSI-90',        'Patient Safety Composite Index',               'Safety',      'Lower=Better', 0.8500),
('PSI-04',        'Death Among Surgical Inpatients Rate',         'Safety',      'Lower=Better', 0.0120),
('HCAHPS-COMM',   'HCAHPS Communication Score',                   'Satisfaction','Higher=Better',0.8200),
('HCAHPS-CLEAN',  'HCAHPS Cleanliness Score',                     'Satisfaction','Higher=Better',0.7400),
('HCAHPS-OVERALL','HCAHPS Overall Hospital Rating (9-10)',        'Satisfaction','Higher=Better',0.7100),
('MSPB',          'Medicare Spending Per Beneficiary Ratio',      'Efficiency',  'Lower=Better', 1.0000),
('ALOS',          'Average Length of Stay (days)',                'Efficiency',  'Lower=Better', 4.8000),
('OP-18',         'ER Median Time to Pain Management (min)',      'Efficiency',  'Lower=Better', 60.000),
('IMM-3',         'Healthcare Worker Influenza Vaccination Rate', 'Safety',      'Higher=Better',0.8500);
GO

-- Patient Volume (50 hospitals x 3 years)
DECLARE @h INT = 1;
WHILE @h <= 50
BEGIN
    DECLARE @beds INT = (SELECT BedCount FROM Hospitals WHERE HospitalID = @h);
    DECLARE @isTeaching BIT = CASE WHEN (SELECT TeachingStatus FROM Hospitals WHERE HospitalID = @h) = 'Teaching' THEN 1 ELSE 0 END;

    DECLARE @yr INT = 2022;
    WHILE @yr <= 2024
    BEGIN
        DECLARE @discharges INT = @beds * (8 + ABS(CHECKSUM(NEWID())) % 10);
        DECLARE @mcr INT = ROUND(@discharges * (0.35 + (ABS(CHECKSUM(NEWID())) % 20) / 100.0), 0);
        DECLARE @mcd INT = ROUND(@discharges * (0.15 + (ABS(CHECKSUM(NEWID())) % 15) / 100.0), 0);
        DECLARE @alos DECIMAL(5,2) = ROUND(3.5 + (ABS(CHECKSUM(NEWID())) % 40) / 10.0, 2);
        DECLARE @cost DECIMAL(10,2) = ROUND(8000 + (ABS(CHECKSUM(NEWID())) % 12000) + (@isTeaching * 3000), 2);

        INSERT INTO PatientVolume (HospitalID, ReportYear, TotalDischarges, MedicareDischarges,
                                   MedicaidDischarges, AvgLengthOfStay, AvgCostPerDischarge)
        VALUES (@h, @yr, @discharges, @mcr, @mcd, @alos, @cost);

        SET @yr = @yr + 1;
    END;
    SET @h = @h + 1;
END;
GO

-- Quality Scores (50 hospitals x 15 measures x 3 years)
DECLARE @hs INT = 1;
WHILE @hs <= 50
BEGIN
    DECLARE @htype VARCHAR(30) = (SELECT HospitalType FROM Hospitals WHERE HospitalID = @hs);
    DECLARE @teach VARCHAR(15) = (SELECT TeachingStatus FROM Hospitals WHERE HospitalID = @hs);

    DECLARE @m INT = 1;
    WHILE @m <= 15
    BEGIN
        DECLARE @bench DECIMAL(8,4) = (SELECT NationalBenchmark FROM QualityMeasures WHERE MeasureID = @m);
        DECLARE @dir   VARCHAR(10)  = (SELECT Direction FROM QualityMeasures WHERE MeasureID = @m);

        DECLARE @y INT = 2022;
        WHILE @y <= 2024
        BEGIN
            -- Teaching hospitals score slightly better on clinical measures
            DECLARE @teachAdj DECIMAL(5,4) = CASE WHEN @teach = 'Teaching' THEN 0.015 ELSE 0 END;
            DECLARE @variance DECIMAL(8,4) = (ABS(CHECKSUM(NEWID())) % 100 - 50) / 1000.0;
            DECLARE @score DECIMAL(8,4);

            IF @dir = 'Lower=Better'
                SET @score = @bench - @teachAdj + @variance;
            ELSE
                SET @score = @bench + @teachAdj + @variance;

            IF @score < 0 SET @score = 0.001;

            DECLARE @sampleSize INT = 50 + ABS(CHECKSUM(NEWID())) % 450;
            DECLARE @comparison VARCHAR(20);

            IF @dir = 'Lower=Better'
                SET @comparison = CASE
                    WHEN @score < @bench - 0.02 THEN 'Above Average'
                    WHEN @score > @bench + 0.02 THEN 'Below Average'
                    ELSE 'Average' END;
            ELSE
                SET @comparison = CASE
                    WHEN @score > @bench + 0.02 THEN 'Above Average'
                    WHEN @score < @bench - 0.02 THEN 'Below Average'
                    ELSE 'Average' END;

            INSERT INTO QualityScores (HospitalID, MeasureID, ReportYear, Score,
                                       SampleSize, NationalComparison)
            VALUES (@hs, @m, @y, @score, @sampleSize, @comparison);

            SET @y = @y + 1;
        END;
        SET @m = @m + 1;
    END;
    SET @hs = @hs + 1;
END;
GO

-- Star Ratings (50 hospitals x 3 years)
DECLARE @sr INT = 1;
WHILE @sr <= 50
BEGIN
    DECLARE @srTeach VARCHAR(15) = (SELECT TeachingStatus FROM Hospitals WHERE HospitalID = @sr);

    DECLARE @sy INT = 2022;
    WHILE @sy <= 2024
    BEGIN
        DECLARE @baseStars DECIMAL(3,1) = ROUND(2.5 + (ABS(CHECKSUM(NEWID())) % 25) / 10.0, 1);
        IF @srTeach = 'Teaching' SET @baseStars = @baseStars + 0.3;
        IF @baseStars > 5.0 SET @baseStars = 5.0;

        DECLARE @readStars  DECIMAL(3,1) = ROUND(@baseStars + ((ABS(CHECKSUM(NEWID())) % 20 - 10) / 10.0), 1);
        DECLARE @mortStars  DECIMAL(3,1) = ROUND(@baseStars + ((ABS(CHECKSUM(NEWID())) % 20 - 10) / 10.0), 1);
        DECLARE @safeStars  DECIMAL(3,1) = ROUND(@baseStars + ((ABS(CHECKSUM(NEWID())) % 20 - 10) / 10.0), 1);
        DECLARE @satStars   DECIMAL(3,1) = ROUND(@baseStars + ((ABS(CHECKSUM(NEWID())) % 20 - 10) / 10.0), 1);
        DECLARE @effStars   DECIMAL(3,1) = ROUND(@baseStars + ((ABS(CHECKSUM(NEWID())) % 20 - 10) / 10.0), 1);

        -- Clamp all to 1.0-5.0
        SET @readStars = CASE WHEN @readStars < 1 THEN 1.0 WHEN @readStars > 5 THEN 5.0 ELSE @readStars END;
        SET @mortStars = CASE WHEN @mortStars < 1 THEN 1.0 WHEN @mortStars > 5 THEN 5.0 ELSE @mortStars END;
        SET @safeStars = CASE WHEN @safeStars < 1 THEN 1.0 WHEN @safeStars > 5 THEN 5.0 ELSE @safeStars END;
        SET @satStars  = CASE WHEN @satStars  < 1 THEN 1.0 WHEN @satStars  > 5 THEN 5.0 ELSE @satStars  END;
        SET @effStars  = CASE WHEN @effStars  < 1 THEN 1.0 WHEN @effStars  > 5 THEN 5.0 ELSE @effStars  END;

        DECLARE @penalty BIT = CASE WHEN @readStars < 3.0 THEN 1 ELSE 0 END;

        INSERT INTO StarRatings (HospitalID, ReportYear, OverallStars, ReadmissionStars,
                                 MortalityStars, SafetyStars, SatisfactionStars,
                                 EfficiencyStars, PenaltyFlag)
        VALUES (@sr, @sy, @baseStars, @readStars, @mortStars, @safeStars,
                @satStars, @effStars, @penalty);

        SET @sy = @sy + 1;
    END;
    SET @sr = @sr + 1;
END;
GO

-- Penalty History
INSERT INTO PenaltyHistory (HospitalID, PenaltyYear, PenaltyPct, ExcessReadmitRatio, ConditionsFlagged)
SELECT
    sr.HospitalID,
    sr.ReportYear,
    ROUND(0.001 + (ABS(CHECKSUM(NEWID())) % 30) / 10000.0, 4),
    ROUND(1.01 + (ABS(CHECKSUM(NEWID())) % 50) / 1000.0, 4),
    CASE ABS(CHECKSUM(NEWID())) % 4
        WHEN 0 THEN 'HF, PN'
        WHEN 1 THEN 'HF, AMI'
        WHEN 2 THEN 'HF, PN, AMI'
        ELSE 'PN, COPD'
    END
FROM StarRatings sr
WHERE sr.PenaltyFlag = 1;
GO

PRINT 'Seed data complete.';
SELECT
    (SELECT COUNT(*) FROM Hospitals)      AS Hospitals,
    (SELECT COUNT(*) FROM QualityScores)  AS QualityScores,
    (SELECT COUNT(*) FROM StarRatings)    AS StarRatings,
    (SELECT COUNT(*) FROM PenaltyHistory) AS PenaltyRecords;