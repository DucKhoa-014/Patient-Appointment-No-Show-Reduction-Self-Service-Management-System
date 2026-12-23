
USE PatientNoShowDB;
GO

-- Analysis 1: Overall Appointment Attendance

SELECT
    COUNT(*) AS Total_Appointments,

    SUM(CASE
        WHEN No_Show_Flag = 0 THEN 1
        ELSE 0
    END) AS Attended_Appointments,

    SUM(CASE
        WHEN No_Show_Flag = 1 THEN 1
        ELSE 0
    END) AS No_Show_Appointments,

    CAST(
        100.0 * SUM(CASE
            WHEN No_Show_Flag = 0 THEN 1
            ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS Attended_Rate,

    CAST(
        100.0 * SUM(CASE
            WHEN No_Show_Flag = 1 THEN 1
            ELSE 0
        END) / COUNT(*) AS DECIMAL(5,2)
    ) AS No_Show_Rate

FROM dbo.Appointments_Analysis;
