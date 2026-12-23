
USE PatientNoShowDB;
GO

-- Create the analysis table only if it does not exist
IF OBJECT_ID('dbo.Appointments_Analysis', 'U') IS NULL
BEGIN

    ;WITH Parsed AS
    (
        SELECT
            LTRIM(RTRIM(PatientId)) AS PatientId,
            LTRIM(RTRIM(AppointmentID)) AS AppointmentID,
            LTRIM(RTRIM(Gender)) AS Gender,

            TRY_CONVERT(
                DATETIMEOFFSET(0),
                ScheduledDay,
                127
            ) AS Scheduled_UTC,

            TRY_CONVERT(
                DATETIMEOFFSET(0),
                AppointmentDay,
                127
            ) AS Appointment_UTC,

            TRY_CONVERT(INT, Age) AS Age,
            LTRIM(RTRIM(Neighbourhood)) AS Neighbourhood,

            TRY_CONVERT(INT, Scholarship) AS Scholarship,
            TRY_CONVERT(INT, Hipertension) AS Hipertension,
            TRY_CONVERT(INT, Diabetes) AS Diabetes,
            TRY_CONVERT(INT, Alcoholism) AS Alcoholism,
            TRY_CONVERT(INT, Handcap) AS Handcap,
            TRY_CONVERT(INT, SMS_received) AS SMS_received,

            UPPER(LTRIM(RTRIM(No_show))) AS No_show

        FROM dbo.Appointments_Staging
    ),

    Calculated AS
    (
        SELECT
            *,
            CASE
                WHEN Scheduled_UTC IS NOT NULL
                 AND Appointment_UTC IS NOT NULL
                THEN DATEDIFF(
                    DAY,
                    CAST(Scheduled_UTC AS DATE),
                    CAST(Appointment_UTC AS DATE)
                )
                ELSE NULL
            END AS Waiting_Days

        FROM Parsed
    )

    SELECT
        *,
        
        CASE
            WHEN Waiting_Days IS NULL OR Waiting_Days < 0
                THEN N'Invalid date'
            WHEN Waiting_Days = 0
                THEN N'Same day'
            WHEN Waiting_Days <= 3
                THEN N'1-3 days'
            WHEN Waiting_Days <= 7
                THEN N'4-7 days'
            WHEN Waiting_Days <= 14
                THEN N'8-14 days'
            WHEN Waiting_Days <= 30
                THEN N'15-30 days'
            WHEN Waiting_Days <= 60
                THEN N'31-60 days'
            WHEN Waiting_Days <= 90
                THEN N'61-90 days'
            ELSE N'>90 days'
        END AS Waiting_Group,

        CASE
            WHEN No_show = 'YES' THEN 1
            WHEN No_show = 'NO' THEN 0
            ELSE NULL
        END AS No_Show_Flag,

        CASE
            WHEN SMS_received = 1 THEN N'SMS received'
            WHEN SMS_received = 0 THEN N'No SMS'
            ELSE N'Invalid/Unknown'
        END AS SMS_Status

    INTO dbo.Appointments_Analysis
    FROM Calculated;

    PRINT 'Appointments_Analysis created successfully.';

END
ELSE
BEGIN
    PRINT 'Appointments_Analysis already exists. No changes made.';
END;
GO
