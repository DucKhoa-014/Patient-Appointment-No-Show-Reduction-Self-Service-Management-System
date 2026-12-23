# 3. Problem Analysis & Solution Evaluation

## 3.1 Key Findings from Data Analysis

The analysis of 110,527 medical appointments identified several patterns related to appointment attendance:

| Finding | Evidence | Business Implication |
|---|---|---|
| Appointment non-attendance is a significant issue. | 22,319 appointments were missed, representing a no-show rate of 20.19%. | Missed appointments may contribute to inefficient use of clinic capacity and additional administrative work. |
| Waiting time is associated with no-show rates. | The 31–60-day waiting group recorded the highest no-show rate (34.15%), while same-day appointments recorded the lowest rate (4.65%). | Patients with appointments scheduled further in advance may benefit from timely reminders and easier appointment management. |
| SMS receipt alone does not explain attendance patterns. | The overall no-show rate was 27.57% among patients recorded as receiving SMS, compared with 16.70% among those without SMS. However, the comparison differs when appointments are grouped by waiting time. | Reminder strategies should consider appointment timing and patient responses rather than relying solely on whether an SMS was received. |
| Appointment demand varies by weekday. | Wednesday recorded the highest appointment volume (25,867 appointments), while Thursday had the lowest no-show rate (19.35%) among weekdays with appointments. | Weekday patterns may help clinics review scheduling and resource allocation. |

## 3.2 Identified Business Problems

Based on these findings, the project identifies three areas that require improvement:

### Problem 1: High appointment non-attendance

A considerable proportion of scheduled appointments are not attended. This creates a potential challenge for clinic operations, as reserved appointment slots may go unused and staff may need to manage missed appointments.

### Problem 2: Limited support for patients managing upcoming appointments

No-show rates vary across waiting-time groups, with higher rates generally observed among appointments scheduled further in advance, reaching their highest point in the 31–60-day group. This indicates an opportunity to provide patients with timely information and convenient ways to manage their appointments.

### Problem 3: Limited visibility into patient responses and appointment changes

The dataset records whether an SMS reminder was received, but does not capture whether patients read or responded to the reminder, confirmed their appointments, requested rescheduling, or cancelled. As a result, the analysis cannot establish how patients interact with reminders or what happens when their availability changes.

A system that records patient responses and appointment status changes could provide better visibility for both patients and clinic staff.

## 3.3 Initial Solution Direction

To address these areas, the project proposes a **Patient Appointment Reminder and Self-Service Management System**.

The proposed solution will allow patients to receive appointment reminders, view their upcoming appointment details, confirm attendance, request rescheduling, or cancel when necessary. Clinic staff will also be able to monitor appointment statuses and manage changes more efficiently.

The system is intended to improve communication between patients and clinics while making appointment management more accessible and structured.

## 3.4 Data Limitations and Assumptions

The findings should be interpreted in light of the dataset's limitations:

- The dataset records SMS receipt but does not indicate whether a patient read or responded to a reminder.
- It does not contain records of appointment confirmations, rescheduling requests, cancellations, or reasons for non-attendance.
- The observed differences between SMS groups do not establish that SMS reminders cause higher or lower no-show rates. Waiting-time distributions differ between the groups, so the overall comparison should be interpreted with caution.
- The operational implications described above are potential business impacts. They should be validated with clinic stakeholders before being treated as confirmed operational problems.

The proposed system features are therefore an initial solution direction based on the available analysis and should be validated with patients and clinic staff during requirements gathering.

## 3.5 Solution Alternatives

Three possible approaches were considered to address the identified problems. The alternatives are compared at a conceptual level; their actual cost and implementation effort would need to be confirmed with clinic stakeholders and the technical team.

### Option 1: Standardized SMS Reminder Process

The clinic could introduce a more structured reminder schedule using SMS messages sent before the appointment. The messages could include the appointment date, time, and clinic information.

**Advantages:**
- Relatively simple for patients because they receive information through a familiar communication channel.
- More limited in scope than developing a self-service system.
- Could help patients remember upcoming appointments.

**Limitations:**
- A one-way reminder does not give patients a direct way to confirm, reschedule, or cancel.
- Staff may still need to handle appointment changes through existing manual channels.
- The clinic would have limited visibility into patient responses unless an additional response-tracking process were introduced.

### Option 2: SMS Reminder with a Self-Service Appointment Interface

Under this option, patients receive an SMS reminder containing a link to a simple self-service interface. Through the interface, patients can review appointment details, confirm attendance, request rescheduling, or cancel an appointment. Clinic staff can view appointment statuses and manage incoming requests through a staff-facing dashboard.

**Advantages:**
- Combines appointment reminders with practical actions patients can take.
- Gives patients a more convenient way to communicate appointment changes.
- Provides clinic staff with clearer visibility into confirmations, cancellations, and rescheduling requests.
- Directly addresses the project's focus on reminders and appointment management without requiring a full mobile application.

**Limitations:**
- Requires development of both a patient-facing interface and staff-facing functions.
- Depends on patients being able to access the link and use the interface.
- Requires clear business rules for handling rescheduling requests, appointment availability, cancellations, and status updates.

### Option 3: Full Patient Mobile Application or Portal

The clinic could develop a broader mobile application or patient portal that includes appointment reminders and self-service management, potentially alongside other healthcare services.

**Advantages:**
- Could support a wider range of patient services in the future.
- Provides a central digital channel for patients to interact with the clinic.
- Could be expanded as additional business needs are identified.

**Limitations:**
- Broader development scope and potentially greater implementation and maintenance effort.
- Patients would need to install an application or create and manage portal accounts, which may introduce adoption barriers.
- Extends beyond the current project's primary focus on appointment reminders and self-service appointment management.

## 3.6 Solution Evaluation and Recommendation

The alternatives were assessed against five criteria: how well each option addresses the identified problems, patient convenience, visibility for clinic staff, implementation complexity, and alignment with the project scope. The assessment below is qualitative and represents an initial BA evaluation rather than a confirmed technical or financial assessment.

| Evaluation Criteria | Option 1: SMS Reminder Process | Option 2: SMS + Self-Service Interface | Option 3: Full Mobile App / Portal |
|---|---|---|---|
| Addresses reminder and attendance-management needs | Medium | High | High |
| Patient convenience | Medium | High | Medium–High |
| Staff visibility into appointment status and changes | Low–Medium | High | High |
| Implementation complexity | Low | Medium | High |
| Alignment with current project scope | High | High | Low–Medium |

### Recommended Option: SMS Reminder with a Self-Service Appointment Interface

Option 2 is recommended because it provides a balance between functional coverage, patient convenience, operational visibility, and manageable project scope. Unlike a reminder-only approach, it allows patients to take action when their availability changes. It also gives clinic staff a clearer way to track appointment statuses and handle requests. Compared with a full patient application or portal, it keeps the initial solution focused on the appointment-management problem.

The proposed solution will therefore include the following core capabilities:

1. **Automated reminders:** Send appointment reminders according to a defined schedule before the appointment.
2. **Appointment details:** Allow patients to view key information about their upcoming appointment.
3. **Attendance confirmation:** Allow patients to confirm whether they plan to attend.
4. **Rescheduling and cancellation requests:** Allow patients to submit changes for clinic review or processing, subject to appointment availability and clinic rules.
5. **Appointment status tracking:** Maintain clear statuses so patients and authorized staff can understand the current state of an appointment.
6. **Staff dashboard:** Allow clinic staff to review appointment statuses and manage patient requests.

The reminder timing, rescheduling rules, cancellation cut-off, and degree of automation should be confirmed with clinic stakeholders during requirements gathering. The system's impact on no-show rates should also be measured during a pilot rather than assumed from the historical dataset. The historical no-show rate of 20.19% can serve as an initial baseline for evaluating future performance, provided that the pilot uses a comparable measurement method and patient population.
