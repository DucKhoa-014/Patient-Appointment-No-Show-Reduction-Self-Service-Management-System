# Functional and Non-Functional Requirements

## 1. Purpose

This document defines the proposed functional and non-functional requirements for the **Patient Appointment Reminder and Self-Service Management System**. It translates the business problems identified in the analysis into capabilities that patients and clinic staff will need.

The requirements describe a proposed solution. They are not claims about features currently available in the clinic's systems or behaviors recorded in the Medical Appointment No-Shows dataset.

## 2. System Overview and Actors

The system is intended to help patients keep track of upcoming appointments and manage appointment changes, while giving clinic staff better visibility into appointment statuses.

| Actor | Description |
|---|---|
| Patient | Receives appointment reminders and uses the self-service interface to view and manage an existing appointment. |
| Clinic staff | Monitors appointment statuses, handles exceptions, and records attendance outcomes. |
| Appointment system | The clinic's existing system or an integrated service that provides appointment details and available slots, and receives confirmed changes. |
| SMS service provider | Sends reminder messages and, where supported, returns delivery information. |

## 3. Functional Requirements

Functional requirements describe the actions and services the system must provide. Priorities use MoSCoW: **Must Have**, **Should Have**, and **Could Have**. These are initial priorities for the proposed pilot and should be confirmed with stakeholders.

| ID | Requirement | Primary Actor | Priority |
|---|---|---|---|
| FR-01 | The system shall retrieve and display the details of an existing appointment, including the appointment date, time, and other relevant details available from the clinic's appointment system. | Patient | Must Have |
| FR-02 | The system shall send an initial SMS reminder to the patient's registered contact number according to the configured reminder schedule. | System | Must Have |
| FR-03 | The system shall provide a secure link in the reminder that allows the patient to access the self-service appointment interface. | Patient | Must Have |
| FR-04 | The system shall allow a patient to confirm that they plan to attend the appointment. The system shall record the confirmation and display an acknowledgement to the patient. | Patient | Must Have |
| FR-05 | The system shall allow a patient to request or complete an appointment reschedule through the self-service interface, subject to the clinic's scheduling rules and available slots. | Patient | Must Have |
| FR-06 | The system shall allow a patient to cancel an existing appointment through the self-service interface, subject to the clinic's cancellation rules. The system shall record the cancellation and display an acknowledgement. | Patient | Must Have |
| FR-07 | The system shall send a follow-up reminder when the patient has not responded to the initial reminder and the appointment remains eligible for a follow-up. | System | Should Have |
| FR-08 | The system shall handle appointments created within the normal reminder lead time by sending an appropriate reminder after the appointment is created, where contact details and SMS delivery are available. | System | Should Have |
| FR-09 | The system shall update the appointment status when a patient confirms, cancels, or successfully reschedules an appointment. | System | Must Have |
| FR-10 | The system shall provide clinic staff with a view of appointments and their current statuses, including scheduled, confirmed, cancelled, attended, and no-show. | Clinic staff | Must Have |
| FR-11 | The system shall allow authorized clinic staff to record whether a patient attended or did not attend the appointment. | Clinic staff | Must Have |
| FR-12 | The system shall retain a record of reminder activity and patient appointment actions, including the relevant timestamps and outcomes available to the system. | System / Clinic staff | Should Have |
| FR-13 | The system shall provide basic reports on appointment volume, reminder activity, confirmations, cancellations, rescheduling, attendance, and no-show rates. | Clinic staff | Should Have |
| FR-14 | The system should make unsuccessful reminder delivery or appointment-update cases visible to authorized staff when the integrated services provide the relevant status information. | Clinic staff | Could Have |
| FR-15 | The system shall verify that an appointment is active, the patient's mobile number is valid, and the patient has consented to SMS notifications before submitting a reminder. | System | Must Have |

### 3.1 Functional Requirement Notes

- FR-05 depends on access to current appointment availability and the clinic's scheduling rules. If direct rescheduling is not supported by the existing appointment system, the first release may record a rescheduling request for staff to process.
- FR-08 is intended for short-notice appointments that are created too close to the standard reminder window.
- FR-12 and FR-14 depend on the capabilities of the SMS provider and appointment-system integration. A sent message should not automatically be treated as a delivered or read message.
- The system must not automatically mark an appointment as a no-show just because the patient does not respond to a reminder. Attendance should be recorded through the clinic's attendance process.

## 4. Non-Functional Requirements

Non-functional requirements describe the quality, security, and operational characteristics expected of the system. The measurable targets below are **proposed pilot targets**, not measured performance results. They should be reviewed with the clinic and technical team before implementation.

| ID | Category | Requirement | Proposed Acceptance Target |
|---|---|---|---|
| NFR-01 | Security | Patients must only be able to access their own appointment information. Staff functions must require authorized access. | Patient access is verified using a secure, appointment-specific method; staff access is role-based. |
| NFR-02 | Privacy | The system must collect and display only information necessary for appointment communication and management. | No diagnosis or unrelated medical-record information is exposed through the reminder or self-service interface. Data handling follows applicable legal requirements and clinic policies. |
| NFR-03 | Performance | The patient interface and staff appointment views should respond promptly under normal operating conditions. | Common pages and appointment lookups load within 3 seconds under the agreed pilot load, excluding delays from external services. |
| NFR-04 | Availability | The service should be available when patients need to manage upcoming appointments. | Proposed target: 99.5% monthly availability, excluding planned maintenance and failures outside the system's control. Confirm the service window with the clinic. |
| NFR-05 | Reliability | Reminder and appointment-status processes must avoid unintended duplicate actions and preserve a traceable outcome. | Repeated processing of the same event does not create duplicate appointment changes; failed operations are logged and can be reviewed. |
| NFR-06 | Usability | The self-service interface should be straightforward for patients with different levels of digital confidence. | Patients can view an appointment and complete the main actions using clear labels, a small number of steps, and mobile-friendly screens. Validate through usability testing. |
| NFR-07 | Compatibility | The self-service interface should work on common mobile devices and current mainstream browsers. | Core patient journeys work on agreed mobile and desktop browser versions. |
| NFR-08 | Auditability | Important appointment and status changes must be traceable. | The system records the action, timestamp, resulting status, and user or system actor where applicable. |
| NFR-09 | Maintainability | Authorized administrators should be able to maintain reminder templates and timing settings without changing application code. | Reminder schedules and message templates are configurable by authorized personnel. |
| NFR-10 | Integration | The system must exchange appointment and status information consistently with the clinic's appointment system and the SMS provider. | Integration failures are logged; successful changes are reflected in the connected appointment system or clearly flagged for staff follow-up. |

## 5. Proposed Business Rules and Assumptions

The following rules provide an initial basis for the design. They must be validated with clinic stakeholders before implementation.

| ID | Proposed Rule / Assumption | Rationale |
|---|---|---|
| BR-01 | Send the initial SMS reminder approximately 48 hours before the appointment. | Provides advance notice while leaving time for the patient to act. |
| BR-02 | Send a follow-up reminder approximately 24 hours before the appointment if the patient has not responded and the appointment remains active. | Provides a second opportunity to confirm or manage the appointment. |
| BR-03 | For appointments created less than 48 hours before the appointment time, send the initial reminder shortly after booking. | Avoids missing the reminder window for short-notice appointments. |
| BR-04 | A patient response may result in the appointment being confirmed, cancelled, or rescheduled. | Allows the clinic to distinguish patient intentions and appointment changes. |
| BR-05 | No response to a reminder must not be treated as confirmation of attendance or as proof of a no-show. | Attendance can only be established through the clinic's attendance process. |
| BR-06 | The appointment status should follow a controlled lifecycle, initially: Scheduled, Confirmed, Cancelled, Attended, and No-show. | Provides consistent status tracking for patients and staff. |
| BR-07 | Rescheduling and cancellation are subject to clinic-defined cut-off times, policies, and slot availability. | Prevents the system from offering actions that conflict with clinic operations. |

## 6. Dependencies and Open Questions

The following points need stakeholder or technical confirmation before the requirements can be finalized:

1. **Appointment-system integration:** Does the clinic's existing system provide an API or another reliable way to retrieve appointments, check slot availability, and update appointment statuses?
2. **Patient verification:** What information or verification method should be used to ensure that a patient can access only their own appointment?
3. **Rescheduling process:** Can patients select a new available slot directly, or should they submit a request for clinic staff to process?
4. **Cancellation policy:** How close to the appointment can a patient cancel or reschedule without staff approval?
5. **Reminder configuration:** Are 48-hour and 24-hour reminders appropriate for the clinic, and should timing vary by appointment type?
6. **SMS provider:** Which provider will send messages, and what delivery-status information can it return?
7. **Contact preferences and consent:** How will the clinic maintain accurate phone numbers and handle patients who cannot or do not wish to receive SMS reminders?
8. **Language and accessibility:** Which languages and accessibility needs should the patient interface support?
9. **Staff workflow:** Who is responsible for recording attendance, handling failed updates, and following up on unresolved rescheduling requests?
10. **Reporting definitions:** How will the clinic define and calculate confirmation rate, cancellation rate, rescheduling rate, attendance rate, and no-show rate?

## 7. Requirement Scope and Limitations

The requirements focus on managing **existing appointments**. They do not include finding a doctor, creating a new appointment, consultation, diagnosis, payment, or access to full medical records.

The Medical Appointment No-Shows dataset supports analysis of historical appointment outcomes, waiting periods, SMS receipt, and selected patient attributes. It does not contain reminder send times, message reads or responses, cancellation events, rescheduling events, or appointment-slot availability. Therefore, the proposed reminder schedule, patient actions, integration behavior, and operational targets in this document are design assumptions that require validation; they are not conclusions derived from the dataset.
