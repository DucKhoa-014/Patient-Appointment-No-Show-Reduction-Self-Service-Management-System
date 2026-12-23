
USE PatientNoShowDB;
GO

-- Analysis 3: SMS Reminder vs. Attendance

SELECT
    SMS_Status,

    COUNT(*) AS Total_Appointments,

    SUM(No_Show_Flag) AS No_Show_Appointments,

    COUNT(*) - SUM(No_Show_Flag) AS Attended_Appointments,

    CAST(
        AVG(CAST(No_Show_Flag AS DECIMAL(10,4))) * 100
        AS DECIMAL(5,2)
    ) AS No_Show_Rate

FROM dbo.Appointments_Analysis

GROUP BY SMS_Status, SMS_received

ORDER BY SMS_received;
