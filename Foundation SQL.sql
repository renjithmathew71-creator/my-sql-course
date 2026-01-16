SELECT
    PatientId
    , AdmittedDate
    , DischargeDate
    , DATEADD(WEEK, -2, Admitteddate) AS ReminderDate
    , DATEADD(MONTH, 3, DischargeDate) AS AppointmentDate
    , DATEDIFF(Day, AdmittedDate, DischargeDate) AS LengthOfStay
    , Hospital
    , Ward 
FROM PatientStay
WHERE Hospital NOT IN ('Kingston', 'Pruh')
ORDER BY AdmittedDate ASC, DischargeDate DESC, PatientID DESC


SELECT TOP 5
    Hospital
    , Ward
    , COUNT (*) AS NumPatients
    , SUM(Tariff) As TotalTariff 
    , AVG(Tariff) As AvgTarrif
FROM PatientStay
GROUP BY Hospital, Ward
--ORDER BY Hospital, Ward 
ORDER BY TotalTariff DESC

SELECT * FROM DimHospital

SELECT
    ps.AdmittedDate
    , ps.PatientId
    , ps.Hospital
from PatientStay ps

SELECT * FROM PatientStay ps JOIN DimHospital h ON ps.Hospital = h.Hospital 


SELECT * FROM PatientStay ps

SELECT * FROM DimHospital h

select
    ps.PatientId
    ,ps.AdmittedDate
    ,ps.Hospital
    , h.Hospital
    ,h.HospitalType
from PatientStay ps Full OUTER JOIN DimHospitalBad h ON ps.Hospital = h.Hospital


SELECT 
    ps.PatientId
    , ps.Ethnicity
 --   , ISNULL(ps.Ethnicity, 'missing') As EthIsNull
    , COALESCE (ps.Ethnicity, '-missing-') As EthIsNull2
    , 

FROM PatientStay ps
--WHERE Ethnicity is NULL

SELECT DISTINCT Ethnicity From PatientStay



SELECT * 
FROM PatientStay ps
--WHERE Ethnicity is NULL


Select * from DimHospitalBad



Select 
    ps.PatientId
    , ps.AdmittedDate
    , ps.Hospital
    , h.Hospital
    , h.HospitalType
From PatientStay ps JOIN DimHospital h ON ps.hospital = h.hospital



-- SELECT DATEADD(WEEK, -2, '2024-02-28') AS ReminderDate
-- , DATEADD(WEEK, -2, AdmittedDate) AS ReminderDate
-- , DATEADD(MONTH, 3, DischargeDate) AS AppointmentDate

-- AND AdmittedDate BETWEEN '2024-02-26' AND '2024-02-28'
--AND Ward LIKE 'Day Surgery'
-- OR AdmittedDate BETWEEN '2024-03-02' AND '2024-03-05'
-- AND Ward LIKE 'D%'
-- AND Ward IN ('Day Surgery', 'General Surgery')
-- AND Ward = 'Dermatology'