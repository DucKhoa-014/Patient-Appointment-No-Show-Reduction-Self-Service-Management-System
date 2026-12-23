
USE PatientNoShowDB;
GO

-- Analysis 4: SMS Reminder vs. Waiting Time

SELECT
    Waiting_Group,
    SMS_Status,

    COUNT(*) AS Total_Appointments,

    SUM(No_Show_Flag) AS No_Show_Appointments,

    COUNT(*) - SUM(No_Show_Flag)
        AS Attended_Appointments,

    CAST(
        AVG(CAST(No_Show_Flag AS DECIMAL(10,4))) * 100
        AS DECIMAL(5,2)
    ) AS No_Show_Rate

FROM dbo.Appointments_Analysis

-- Exclude records with invalid waiting dates
WHERE Waiting_Days >= 0

GROUP BY
    Waiting_Group,
    SMS_Status,
    SMS_received

ORDER BY
    CASE Waiting_Group
        WHEN 'Same day' THEN 1
        WHEN '1-3 days' THEN 2
        WHEN '4-7 days' THEN 3
        WHEN '8-14 days' THEN 4
        WHEN '15-30 days' THEN 5
        WHEN '31-60 days' THEN 6
        WHEN '61-90 days' THEN 7
        WHEN '>90 days' THEN 8
        ELSE 9
    END,
    SMS_received;
