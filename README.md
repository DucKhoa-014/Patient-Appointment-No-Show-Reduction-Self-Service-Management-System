# Medical Appointment No-Show Analysis & Management System

![Business Analysis](https://img.shields.io/badge/Role-Business%20Analysis-blue?style=for-the-badge)
![SQL Server](https://img.shields.io/badge/Tools-SQL%20Server-red?style=for-the-badge&logo=microsoftsqlserver)
![Power BI](https://img.shields.io/badge/Tools-Power%20BI-yellow?style=for-the-badge&logo=powerbi)
![Excel](https://img.shields.io/badge/Tools-Excel-green?style=for-the-badge&logo=microsoftexcel)
![Jira](https://img.shields.io/badge/Tools-Jira-blue?style=for-the-badge&logo=jira)
![Figma](https://img.shields.io/badge/Tools-Figma-purple?style=for-the-badge&logo=figma)
![Status](https://img.shields.io/badge/Status-In%20Progress-orange?style=for-the-badge)

---

## 📌 1. Project Overview

This project is an end-to-end **Business Analysis case study** focused on understanding medical appointment no-shows and designing a patient-centered appointment reminder and self-service management solution.

The analysis uses the **Medical Appointment No-Shows** dataset, which contains **110,527 appointment records** from 2016. The initial analysis identified **22,319 missed appointments**, representing an overall no-show rate of **20.19%**—approximately one in five scheduled appointments.

The project investigates historical appointment attendance, waiting time between scheduling and the appointment, SMS receipt, and weekday patterns. Based on these findings, it proposes a **Patient Appointment Reminder and Self-Service Management System** that helps patients review and manage existing appointments while giving clinic staff better visibility into appointment statuses and changes.

The proposed solution includes two user-facing areas:

* **Patient Interface:** Patients access appointment details through a secure link in an SMS reminder. They can confirm their intention to attend, submit a rescheduling request, or request cancellation.
* **Staff Interface:** Clinic staff monitor appointment statuses, record attendance outcomes, review rescheduling requests, and access operational reports.

> **Project note:** This is an analysis, requirements, and prototype project. The proposed system has not been deployed, and its impact on no-show rates has not yet been measured.

### 🎯 Requirements & Objectives

The main objective is to reduce missed appointments while making appointment management easier for patients and clinic staff.

The project focuses on the following objectives:

* **Reduce missed appointments:** Explore how timely reminders and easier appointment management could help patients keep track of upcoming visits.
* **Improve patient convenience:** Provide options to confirm, reschedule, or cancel existing appointments through a simple self-service interface.
* **Improve appointment utilization:** Give clinics an opportunity to review appointment changes earlier and manage released slots.
* **Support clinic staff:** Provide a centralized view of appointment statuses, patient requests, and attendance outcomes.
* **Improve process visibility:** Record reminder activity and patient actions where the connected services provide the relevant information.

**Proposed pilot target:** Reduce the historical no-show rate from **20.19% to 18.19% within the first three months** of a pilot. This is a proposed target, not an achieved result; it would need to be validated using post-implementation data and a comparable measurement method.

### 📍 Project Scope

**In scope:**
* Automated SMS reminders, subject to valid contact details and patient SMS preferences.
* Secure access to existing appointment details.
* Patient attendance confirmation.
* Patient rescheduling requests and staff review/decision.
* Appointment cancellation.
* Follow-up reminders for eligible patients who have not responded.
* Appointment status tracking and staff attendance recording.
* Basic monitoring of reminder activity, patient actions, and appointment outcomes.

**Out of scope:**
* Doctor search and selection.
* New appointment booking.
* Online medical consultations.
* Medical diagnosis or treatment recommendations.
* Payment processing.
* Medical history and clinical-record management.
* AI-based no-show prediction in the initial version.

---

## 📊 2. Key Metrics & Analysis Focus

The project uses historical appointment data to understand the scale of no-shows and identify patterns that may inform the proposed solution.

### Key Metrics

* **Total appointments:** 110,527 records.
* **Attended appointments:** 88,208 records.
* **No-show appointments:** 22,319 records.
* **Overall no-show rate:** 20.19%.
* **Valid waiting-time records:** 110,522 records after excluding five invalid or negative waiting-day records from that analysis.
* **No-show rate by SMS receipt:** 16.70% for appointments with no SMS recorded and 27.57% for appointments with SMS recorded.
* **Appointment volume by weekday:** Wednesday had the highest volume, with 25,867 appointments.
* **Lowest weekday no-show rate:** Thursday, at 19.35%, among weekdays with appointment records.

### 🔍 Core Business Questions to Answer

The analysis and dashboards are designed to investigate the following questions:

* How large is the medical appointment no-show problem?
* How does the time between booking and the appointment relate to no-show rates?
* How do no-show rates differ between appointments with and without an SMS recorded?
* Does the SMS comparison look different when appointments are grouped by waiting time?
* How do appointment volume and no-show rates vary by weekday?
* What information and actions would help patients and clinic staff manage appointments more effectively?

### 📈 Power BI Dashboard Pages

The Power BI report contains four analytical pages:

1. **Patient Appointment Overview:** Overall appointment volume, attendance distribution, no-show rate, and monthly no-show trend.
2. **Waiting Time Analysis:** No-show rates and appointment volumes across waiting-time groups.
3. **SMS Reminder Analysis:** Comparison of appointment volume and no-show rates by SMS receipt and attendance status.
4. **Appointment Scheduling Patterns:** Appointment volume and no-show rates across weekdays.

**Interpretation note:** The overall SMS comparison is observational. The no-show rate is higher among appointments with SMS recorded (27.57%) than among those without SMS recorded (16.70%), but the groups have different waiting-time distributions. This difference does not establish that SMS reminders cause higher no-show rates. The dataset records SMS receipt, not message read status, patient response, or the exact reminder sending time.

---

## 🛠️ 3. Step-by-Step Process

The project follows a Business Analysis and data analytics lifecycle, from understanding the business problem to defining and prototyping a proposed solution.

### Step 1: Business Understanding

* Reviewed the business problem of reducing medical appointment no-shows.
* Defined the project name, problem statement, objectives, scope, and key stakeholders.
* Identified patients and clinic staff as the primary user groups.

### Step 2: AS-IS Process Analysis

* Documented the existing high-level patient appointment journey, from appointment booking to attendance outcome recording.
* Used the dataset's SMS receipt field to distinguish appointments with and without an SMS recorded.
* Identified limitations in the available process data, including the absence of reminder timestamps, patient responses, and appointment change history.

### Step 3: Data Acquisition, Quality Assessment & Preparation

* Worked with the Medical Appointment No-Shows dataset containing 110,527 appointment records.
* Inspected data quality, including date fields, missing or invalid values, and appointment attributes.
* Used SQL Server to prepare an analysis table and derive fields such as waiting days, waiting-time groups, no-show flags, and SMS status.
* Excluded five invalid or negative waiting-day records from the waiting-time analysis while retaining the full appointment count for the overall analysis.

### Step 4: SQL and Excel Analysis

* Used SQL queries to calculate overall attendance and no-show rates.
* Grouped appointments by waiting-time category to examine differences in attendance.
* Compared appointment outcomes by SMS receipt.
* Analyzed weekday appointment volume and no-show rates.
* Used Excel summaries and pivot-based analysis to cross-check key results.

### Step 5: Power BI Dashboard Development

Designed a four-page Power BI report to communicate the findings:

1. **Patient Appointment Overview:** Presents overall KPIs, attendance distribution, and monthly no-show trends.
2. **Waiting Time Analysis:** Compares no-show rates and appointment volumes across waiting-time categories.
3. **SMS Reminder Analysis:** Compares no-show rates and attendance volumes between SMS and non-SMS groups.
4. **Appointment Scheduling Patterns:** Explores appointment demand and attendance differences across weekdays.

### Step 6: Problem Analysis & Solution Evaluation

* Translated the analytical findings into business problems and potential operational implications.
* Identified limitations in the historical dataset and distinguished evidence from assumptions.
* Compared three solution alternatives: a standardized SMS reminder process, SMS reminders with a self-service interface, and a full patient mobile application or portal.
* Recommended an SMS reminder and self-service appointment management solution as a focused initial approach.

### Step 7: Requirements Engineering & Backlog Development

* Defined functional and non-functional requirements for the proposed system.
* Established proposed reminder rules, appointment statuses, dependencies, and open questions for stakeholder validation.
* Created a Jira Epic and user stories with Given–When–Then acceptance criteria.
* Organized the backlog for patient and clinic staff capabilities, including reminders, appointment actions, attendance recording, request management, and reporting.

### Step 8: Wireframing & Interactive Prototyping

* Designed low-fidelity patient and staff interfaces in Figma.
* Created patient screens for appointment details, confirmation, rescheduling, request submission, and cancellation.
* Created staff screens for appointment monitoring, attendance management, rescheduling request decisions, and reporting.
* Connected the screens into patient and staff prototype flows for interaction testing.

### Step 9: Traceability & Final Validation

* Plan to complete a Requirements Traceability Matrix (RTM) linking business needs, functional requirements, user stories, acceptance criteria, and prototype screens.
* Review consistency across the project overview, process analysis, SQL and Excel findings, Power BI report, Jira backlog, and Figma prototype.
* Identify assumptions and implementation dependencies that require confirmation from clinic stakeholders.

---

## 📂 4. Project Directory Structure

```text
medical-appointment-no-show-analysis/
│
├── README.md
│
├── 01_Project_Overview/
│   └── Project Overview.md
│
├── 02_Business_Process_Analysis/
│   ├── As-is Patient Journey.png
│   └── Reminder Process Analysis.md
│
├── 03_Data_Analysis/
│   │
│   ├── Dataset/
│   │   ├── Raw/
│   │   │   └── KaggleV2-May-2016.csv
│   │   └── Processed/
│   │       └── Dataset Cleaned.xlsx
│   │
│   ├── SQL/
│   │   ├── Data_Preparation.sql
│   │   ├── Analysis_1_Overall.sql
│   │   ├── Analysis_2_Waiting_Time.sql
│   │   ├── Analysis_3_SMS.sql
│   │   └── Analysis_4_SMS_Waiting_Time.sql
│   │
│   └── Reports/
│       └── Dataset Analysis.pdf
│
├── 04_Problem_Analysis/
│   └── Problem_Analysis.md
│
├── 05_Requirements/
│   ├── Functional_and_Non_Functional_Requirements.md
│   ├── Epic and User Stories.md
│   └── Requirements Traceability Matrix.xlsx
│
├── 06_Power_BI/
│   ├── Medical Check.pbix
│   └── Medical Check.pdf
│
├── 07_Jira/
│   └── Jira - All issues.csv
│
├── 08_Figma_Prototype/
│   ├── Patient Interface (Figma).png
│   │   ├── Link: https://www.figma.com/proto/6maX00mz26hYzrMnujk83G/PAMS-%E2%80%93-Appointment-Reminder-and-Self-Service-Management-System?node-id=1-3&starting-point-node-id=1%3A3&t=31HtrVufJ2FOYs0e-1
│   └── Staff Interface (Figma).png
│   │   ├── Link: https://www.figma.com/proto/6maX00mz26hYzrMnujk83G/PAMS-%E2%80%93-Appointment-Reminder-and-Self-Service-Management-System?node-id=1-4&starting-point-node-id=1%3A4&t=v6g0F8PKyNfJa1fk-1
│
└── 09_Project_Report/
    └── Report.pdf
```


---

## 🧰 5. Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data inspection, quality checks, pivot tables, and result validation |
| SQL Server / SSMS | Data preparation, calculated fields, and analytical queries |
| Power BI | Interactive dashboards and visual analysis |
| Jira | Epic, user stories, priorities, acceptance criteria, and backlog management |
| Figma | Low-fidelity wireframes and interactive prototype |
| Draw.io | Business process and patient journey diagrams |
| Markdown / GitHub | Project documentation and portfolio presentation |

---

## ⚠️ 6. Data Limitations & Assumptions

* The dataset contains an SMS receipt indicator but does not provide the exact reminder sending time, confirmed delivery history, message read status, or patient response.
* The dataset does not contain historical rescheduling requests, cancellation events, or the reasons for non-attendance.
* Differences between SMS groups are observational and should not be interpreted as evidence of a causal effect.
* The proposed 48-hour initial reminder and 24-hour follow-up reminder timings are working assumptions that require stakeholder validation.
* Patient SMS consent, cancellation cut-off rules, appointment slot availability, and integration capabilities must be confirmed before implementation.
* The staff-review rescheduling workflow is the proposed prototype approach; the actual clinic process and system integration requirements have not been validated with a real clinic.
* The historical 20.19% no-show rate is a baseline for analysis, not evidence of the proposed system's effectiveness.

---

## 🚀 7. Future Improvements

* Complete the Requirements Traceability Matrix and verify end-to-end requirement coverage.
* Validate the proposed reminder and appointment-change workflows with clinic stakeholders.
* Confirm a consistent timezone convention for appointment and scheduling timestamps across Excel and SQL.
* Refine prototype states for successful, declined, failed, and pending patient or staff actions.
* Define pilot measurement rules for no-show rate, confirmation rate, cancellation rate, rescheduling rate, and reminder delivery outcomes.
* Evaluate the proposed pilot target using post-implementation data and a comparable patient population.

---

## 🔗 8. Project Resources

* **Power BI Report:** Add the PDF report or a permitted view-only report link here.
* **Jira Backlog:** Add a view-only Jira project or backlog link here.
* **Figma Prototype:** Add the Figma view-only prototype link here.

> Replace the resource placeholders with shareable links only after checking access permissions. Do not include credentials, private patient information, or unrestricted access to confidential source data.
