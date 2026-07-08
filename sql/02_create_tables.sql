USE ProviderQualityDB;
GO

-- Hospitals
CREATE TABLE Hospitals (
    HospitalID          INT IDENTITY(1,1) PRIMARY KEY,
    HospitalName        VARCHAR(100),
    State               VARCHAR(2),
    HospitalType        VARCHAR(30),    -- Academic, Community, Critical Access, Specialty
    BedCount            INT,
    TeachingStatus      VARCHAR(15),    -- Teaching, Non-Teaching
    UrbanRural          VARCHAR(10)     -- Urban, Rural
);
GO

-- Measures (quality metrics tracked)
CREATE TABLE QualityMeasures (
    MeasureID           INT IDENTITY(1,1) PRIMARY KEY,
    MeasureCode         VARCHAR(20),
    MeasureName         VARCHAR(100),
    MeasureCategory     VARCHAR(30),    -- Readmission, Mortality, Safety, Satisfaction, Efficiency
    Direction           VARCHAR(15),    -- Lower=Better, Higher=Better
    NationalBenchmark   DECIMAL(8,4)    -- National average for comparison
);
GO

-- Patient Volume by Hospital
CREATE TABLE PatientVolume (
    VolumeID            INT IDENTITY(1,1) PRIMARY KEY,
    HospitalID          INT FOREIGN KEY REFERENCES Hospitals(HospitalID),
    ReportYear          INT,
    TotalDischarges     INT,
    MedicareDischarges  INT,
    MedicaidDischarges  INT,
    AvgLengthOfStay     DECIMAL(5,2),
    AvgCostPerDischarge DECIMAL(10,2)
);
GO

-- Quality Scores per Hospital per Measure
CREATE TABLE QualityScores (
    ScoreID             INT IDENTITY(1,1) PRIMARY KEY,
    HospitalID          INT FOREIGN KEY REFERENCES Hospitals(HospitalID),
    MeasureID           INT FOREIGN KEY REFERENCES QualityMeasures(MeasureID),
    ReportYear          INT,
    Score               DECIMAL(8,4),
    SampleSize          INT,
    NationalComparison  VARCHAR(20)
);
GO

-- CMS Star Ratings (composite)
CREATE TABLE StarRatings (
    RatingID            INT IDENTITY(1,1) PRIMARY KEY,
    HospitalID          INT FOREIGN KEY REFERENCES Hospitals(HospitalID),
    ReportYear          INT,
    OverallStars        DECIMAL(3,1),   -- 1.0 to 5.0
    ReadmissionStars    DECIMAL(3,1),
    MortalityStars      DECIMAL(3,1),
    SafetyStars         DECIMAL(3,1),
    SatisfactionStars   DECIMAL(3,1),
    EfficiencyStars     DECIMAL(3,1),
    PenaltyFlag         BIT             -- 1 = CMS readmission penalty
);
GO

-- Penalty History (HRRP-style)
CREATE TABLE PenaltyHistory (
    PenaltyID           INT IDENTITY(1,1) PRIMARY KEY,
    HospitalID          INT FOREIGN KEY REFERENCES Hospitals(HospitalID),
    PenaltyYear         INT,
    PenaltyPct          DECIMAL(5,4),   -- % reduction in Medicare payments
    ExcessReadmitRatio  DECIMAL(6,4),   -- >1.0 = penalized
    ConditionsFlagged   VARCHAR(200)    -- e.g. 'HF, PN, AMI'
);
GO

PRINT 'All tables created successfully.';