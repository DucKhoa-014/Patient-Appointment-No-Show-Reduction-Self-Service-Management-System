# 1. Project Overview

## 1.1 Project name

**Patient Appointment Reminder and Self-Service Management System**

This project focuses on improving how patients manage their medical appointments through automated SMS reminders and simple options to confirm, reschedule, or cancel their appointments.

## 1.2 Business problem

Missed medical appointments, also known as no-shows, are a common challenge for healthcare providers. When patients do not show up for their scheduled appointments, available time slots go unused, making it harder for clinics to manage their schedules efficiently and serve other patients.

To better understand this issue, I analyzed the Medical Appointment No-Shows dataset, which contains 110,527 appointment records. The analysis found that approximately **20.19% of appointments were missed**, meaning that around one in five patients did not attend their scheduled appointments.

The dataset also includes information about SMS reminders, but it does not show when the messages were sent, whether patients responded, or why they missed their appointments. This makes it difficult to determine how effective the existing reminder process actually is.

Based on these findings, this project explores how a more convenient appointment management process could help address the problem. The proposed solution is to send patients automated reminders before their appointments and allow them to confirm, reschedule, or cancel through a link in the message.

The goal is to help patients keep track of their appointments while giving clinics more time to adjust their schedules when changes occur.

## 1.3 Business objectives

The main goal of this project is to reduce missed appointments while making appointment management easier for both patients and clinic staff.

To achieve this, the project focuses on five objectives:

1. **Reduce missed appointments:** Send timely reminders to help patients remember their upcoming appointments and take action when they cannot attend.
2. **Make it easier for patients to manage appointments:** Allow patients to confirm, reschedule, or cancel appointments without having to contact the clinic directly for every change.
3. **Make better use of appointment slots:** When patients cancel or reschedule in advance, clinics can make those time slots available to other patients.
4. **Reduce manual work for clinic staff:** Automate routine reminders and appointment updates so staff can spend less time contacting patients individually.
5. **Improve appointment tracking:** Give clinic staff a clearer view of appointment statuses, patient responses, and attendance records.

**Proposed target:** Reduce the no-show rate from the historical baseline of 20.19% to 18.19% within the first three months of a pilot implementation. This is a suggested target for the project, not an actual result, and would need to be evaluated using data collected after implementation.

## 1.4 Project scope

To keep the project focused, the proposed system will concentrate on appointment reminders and the management of appointments that have already been booked.

### In-scope (IS)

The following features will be included in the project:

| ID | Feature | Description |
|---|---|---|
| IS-01 | Automated appointment reminders | Send SMS reminders to patients before their scheduled appointments after verifying that the appointment is active, the patient's mobile number is valid, and the patient has agreed to receive SMS notifications. |
| IS-02 | View appointment details | Allow patients to check their appointment date, time, and clinic information through a link in the reminder. |
| IS-03 | Appointment confirmation | Allow patients to confirm that they will attend their scheduled appointments. |
| IS-04 | Appointment rescheduling | Allow patients to submit requests for alternative appointment dates or times. Clinic staff review the requests and approve or decline them according to appointment availability and clinic policies. |
| IS-05 | Appointment cancellation | Allow patients to cancel appointments they no longer need or cannot attend. |
| IS-06 | Follow-up reminders | Send an additional reminder to patients who have not responded to the initial message. |
| IS-07 | Appointment status tracking | Keep appointment information up to date, including Scheduled, Confirmed, Cancelled, Attended, and No-show statuses. |
| IS-08 | Staff attendance management | Allow clinic staff to update appointment records after a patient's visit. |
| IS-09 | Basic performance monitoring | Track information such as reminder delivery, patient responses, cancellations, rescheduling, and no-show rates. |

### Out-of-scope (OS)

To avoid making the project too broad, some features will not be covered:

| ID | Feature | Reason for exclusion |
|---|---|---|
| OS-01 | Doctor search and selection | The project focuses on managing existing appointments rather than helping patients find doctors. |
| OS-02 | New appointment booking | The system will work with appointments that have already been scheduled. |
| OS-03 | Online medical consultation | Providing medical consultations is not related to the main purpose of this project. |
| OS-04 | Medical diagnosis and treatment | The system will not provide medical advice, diagnoses, or treatment recommendations. |
| OS-05 | Payment processing | Handling appointment payments and billing is outside the project scope. |
| OS-06 | Medical records management | The system will not store or manage patients' medical histories or clinical records. |
| OS-07 | AI-based no-show prediction | The initial version will focus on reminders and appointment management rather than developing a predictive AI model. |

## 1.5 Key stakeholders

The proposed system involves several groups of people, each with different needs and responsibilities.

| Stakeholder | Role / Interest |
|---|---|
| Patients | Receive appointment reminders and manage their appointments. |
| Clinic staff | Monitor appointment schedules and update attendance records. |
| Healthcare providers | Benefit from better appointment utilization and fewer missed visits. |
| Development team | Build and maintain the system based on the defined requirements. |
| Business analyst | Understand the problem, gather requirements, and ensure the proposed solution meets the needs of patients and clinics. |
