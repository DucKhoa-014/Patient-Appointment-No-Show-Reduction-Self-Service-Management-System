# Epic and User Stories

## 1. Purpose

This document translates the functional requirements for the Patient Appointment Reminder and Self-Service Management System into a Jira-ready backlog. It defines the main Epic, user stories, priorities, acceptance criteria, and links back to the functional requirements.

The stories describe the proposed pilot solution. They are not statements about capabilities currently available in the clinic's systems.

## 2. Epic

| Field | Description |
|---|---|
| Epic ID | EPIC-01 |
| Epic Name | Appointment Reminder and Self-Service Management |
| Epic Description | As a clinic, we want to provide patients with timely appointment reminders and a convenient way to view and manage existing appointments, while giving clinic staff visibility into appointment statuses, so that patients can make informed decisions about their appointments and staff can manage attendance more consistently. |
| Business Value | Improve appointment communication, make confirmation and appointment changes easier, and provide better visibility into appointment outcomes. |
| Primary Actors | Patients and clinic staff |
| Dependencies | Access to appointment data and update functions; an SMS service provider; an agreed patient-verification method; clinic policies for rescheduling and cancellation. |
| Scope Boundary | The Epic covers existing appointments only. It excludes new appointment booking, doctor search, consultation, diagnosis, payments, and access to full medical records. |

### Epic-level acceptance criteria

- Patients can receive an eligible SMS reminder and securely access their existing appointment details.
- Patients can confirm, request or complete a reschedule, or cancel an existing appointment according to clinic rules.
- Appointment status changes are recorded and made visible to authorized clinic staff.
- Clinic staff can record attendance outcomes independently of whether a patient responded to a reminder.
- Reminder activity and appointment actions are traceable, and basic operational reports are available where the required data is captured.
- The system does not treat a missing patient response as proof that the patient attended or missed the appointment.

## 3. User Stories

Priorities use the MoSCoW levels from the requirements document. They are initial pilot priorities and should be confirmed with clinic stakeholders.

### US-01 — View existing appointment details

| Field | Description |
|---|---|
| User Story | As a patient, I want to view the details of my existing appointment, so that I can check when and where I am expected to attend. |
| Priority | Must Have |
| Related Requirements | FR-01 |

Acceptance criteria (Gherkin)

```gherkin
Feature: View appointment details

  Scenario: Patient views an existing appointment
    Given a patient has a valid appointment record
    And the patient has completed the required access verification
    When the patient opens the appointment page
    Then the system displays the appointment date and time
    And the system displays other relevant appointment details available from the clinic system

  Scenario: Appointment details cannot be retrieved
    Given a patient has opened the appointment page
    When the system cannot retrieve the appointment details
    Then the system displays a clear message that the information is temporarily unavailable
    And the system does not display incomplete or misleading appointment information
```

### US-02 — Receive an initial SMS reminder

| Field | Description |
|---|---|
| User Story | As a patient, I want to receive an SMS reminder before my appointment, so that I have an opportunity to review my appointment and take action if my plans have changed. |
| Priority | Must Have |
| Related Requirements | FR-02, FR-08; BR-01, BR-03 |

Acceptance criteria (Gherkin)

```gherkin
Feature: Initial appointment reminder

  Scenario: Reminder is scheduled for an upcoming appointment
    Given an appointment is active
    And a valid patient contact number is available
    When the appointment reaches the configured initial reminder time
    Then the system submits an SMS reminder to the SMS provider
    And the reminder includes the appointment information permitted by clinic policy
    And the reminder includes a secure link to the self-service interface

  Scenario: Appointment is created inside the normal reminder lead time
    Given an appointment is created less than the configured reminder lead time before the appointment
    And a valid patient contact number is available
    When the appointment is saved
    Then the system schedules or submits an appropriate reminder shortly after booking
    And the system does not wait for the normal reminder window to pass

  Scenario: No usable contact number is available
    Given an appointment is eligible for a reminder
    And no usable patient contact number is available
    When the reminder process runs
    Then the system does not submit an SMS
    And the case is recorded or surfaced for staff follow-up where supported

  Scenario 4: Patient has not consented to SMS notifications
    Given an appointment is eligible for a reminder
    And the patient has not agreed to receive SMS notifications
    When the reminder process runs
    Then the system does not submit an SMS reminder
    And the appointment remains unchanged
    And the case is handled according to the clinic's notification preferences policy.
```

Business-rule note: The current proposal uses an initial reminder approximately 48 hours before the appointment. This timing is a design assumption and must be confirmed by the clinic.

### US-03 — Access the self-service interface securely

| Field | Description |
|---|---|
| User Story | As a patient, I want to open the self-service interface through a secure link, so that I can access my own appointment without exposing my information to someone else. |
| Priority | Must Have |
| Related Requirements | FR-03; NFR-01, NFR-02 |

Acceptance criteria (Gherkin)

```gherkin
Feature: Secure self-service access

  Scenario: Patient opens a valid secure appointment link
    Given a patient has received an SMS containing a valid secure link
    When the patient opens the link
    And completes the configured verification process
    Then the system displays only the appointment associated with that patient

  Scenario: Patient attempts to access another appointment
    Given a patient has access to a secure link for their own appointment
    When the patient attempts to access an appointment they are not authorized to view
    Then the system denies access
    And the system does not disclose the other patient's appointment information

  Scenario: Secure link or verification is invalid
    Given a patient opens an invalid or unusable secure link
    When the system validates the link or verification details
    Then the system denies access
    And the system displays instructions for contacting the clinic if assistance is required
```

### US-04 — Confirm intention to attend

| Field | Description |
|---|---|
| User Story | As a patient, I want to confirm that I plan to attend my appointment, so that the clinic can see my response in advance. |
| Priority | Must Have |
| Related Requirements | FR-04, FR-09; BR-04, BR-06 |

Acceptance criteria (Gherkin)

```gherkin
Feature: Confirm appointment intention

  Scenario: Patient confirms an active appointment
    Given the patient is viewing an active appointment
    When the patient selects the confirmation action
    And the system successfully records the response
    Then the appointment status changes to Confirmed
    And the patient sees an acknowledgement of the confirmation
    And the updated status is visible to authorized clinic staff

  Scenario: Patient tries to confirm an appointment that is no longer active
    Given the appointment has already been cancelled or otherwise become ineligible for confirmation
    When the patient selects the confirmation action
    Then the system does not change the appointment status to Confirmed
    And the system explains that the appointment can no longer be confirmed through this action
```

Status note: Confirmed means the patient has indicated an intention to attend. It does not mean the patient has attended; attendance is recorded separately by clinic staff.

### US-05 — Request or complete an appointment reschedule

| Field | Description |
|---|---|
| User Story | As a patient, I want to request or complete a reschedule for an existing appointment, so that I can change the appointment when I am no longer available at the original time. |
| Priority | Must Have |
| Related Requirements | FR-05, FR-09; BR-04, BR-07 |

Acceptance criteria (Gherkin)

```gherkin
Feature: Reschedule an existing appointment

  Scenario: Patient selects an available replacement slot
    Given the patient is viewing an active appointment
    And the appointment system provides available slots
    And the requested change is within clinic rescheduling rules
    When the patient selects an available replacement slot and submits the change
    And the appointment system successfully updates the appointment
    Then the system displays the updated appointment details
    And the system records the rescheduled appointment status or outcome
    And the patient sees a confirmation of the change

  Scenario: Direct rescheduling is not supported by the integration
    Given the patient is viewing an active appointment
    And the system cannot directly update appointment slots
    When the patient submits a rescheduling request
    Then the system records the request for clinic staff to process
    And the patient sees an acknowledgement that the request has been submitted
    And the system does not present the request as a completed reschedule

  Scenario: Requested slot is unavailable or the change is outside clinic rules
    Given the patient is attempting to reschedule an appointment
    When the requested slot is unavailable or the request does not meet clinic rules
    Then the system does not update the appointment to the requested slot
    And the system explains that the requested change could not be completed
```

Dependency: Direct rescheduling requires current slot availability and an appointment-system update function. If either is unavailable, the pilot may support a request workflow for staff to process.

### US-06 — Cancel an existing appointment

| Field | Description |
|---|---|
| User Story | As a patient, I want to cancel an existing appointment when I cannot attend, so that the clinic can update the appointment record and manage the released slot. |
| Priority | Must Have |
| Related Requirements | FR-06, FR-09; BR-04, BR-06, BR-07 |

Acceptance criteria (Gherkin)

```gherkin
Feature: Cancel an existing appointment

  Scenario: Patient cancels an eligible appointment
    Given the patient is viewing an active appointment
    And the cancellation is permitted by clinic policy
    When the patient confirms the cancellation action
    And the system successfully records the cancellation
    Then the appointment status changes to Cancelled
    And the patient sees an acknowledgement
    And authorized clinic staff can see the updated status

  Scenario: Cancellation is not permitted
    Given the patient is viewing an appointment that is outside the permitted cancellation conditions
    When the patient attempts to cancel the appointment
    Then the system does not cancel the appointment automatically
    And the system explains how the patient can contact the clinic

  Scenario: Cancellation update fails
    Given the patient has submitted a cancellation request
    When the connected appointment system cannot save the change
    Then the system does not show the cancellation as completed
    And the system informs the patient that the clinic may need to assist
```

### US-07 — Receive a follow-up reminder when there is no response

| Field | Description |
|---|---|
| User Story | As a patient, I want to receive a follow-up reminder when I have not responded to the initial reminder, so that I have another opportunity to review and manage my appointment. |
| Priority | Should Have |
| Related Requirements | FR-07; BR-02, BR-05 |

Acceptance criteria (Gherkin)

```gherkin
Feature: Follow-up appointment reminder

  Scenario: Eligible appointment has no patient response
    Given an active appointment has received an initial reminder
    And the patient has not confirmed, cancelled, or requested a reschedule
    When the configured follow-up reminder time is reached
    Then the system submits a follow-up SMS reminder
    And the reminder includes the secure self-service link

  Scenario: Patient has already responded
    Given an appointment has received an initial reminder
    And the patient has already confirmed, cancelled, or submitted a rescheduling action
    When the follow-up reminder process runs
    Then the system does not send the follow-up reminder

  Scenario: Appointment is no longer active
    Given an appointment has been cancelled or otherwise become ineligible
    When the follow-up reminder process runs
    Then the system does not send a follow-up reminder
```

Business-rule note: The current proposal uses a follow-up reminder approximately 24 hours before the appointment. The timing and definition of a response must be confirmed with the clinic.

### US-08 — Monitor appointment statuses

| Field | Description |
|---|---|
| User Story | As clinic staff, I want to view appointments and their current statuses, so that I can monitor upcoming appointments and identify cases that may need attention. |
| Priority | Must Have |
| Related Requirements | FR-10; NFR-01 |

Acceptance criteria (Gherkin)

```gherkin
Feature: Staff appointment status view

  Scenario: Authorized staff member views appointment statuses
    Given a staff member has successfully signed in with an authorized staff role
    When the staff member opens the appointment management view
    Then the system displays appointments available to that staff member
    And each appointment displays its current status
    And the statuses include Scheduled, Confirmed, Cancelled, Attended, and No-show where applicable

  Scenario: Unauthorized user attempts to open the staff view
    Given a user does not have an authorized staff role
    When the user attempts to open the staff appointment view
    Then the system denies access
```

### US-09 — Record appointment attendance outcome

| Field | Description |
|---|---|
| User Story | As authorized clinic staff, I want to record whether a patient attended an appointment, so that the final appointment outcome is accurately reflected in the system. |
| Priority | Must Have |
| Related Requirements | FR-11; BR-05, BR-06; NFR-08 |

Acceptance criteria (Gherkin)

```gherkin
Feature: Record attendance outcome

  Scenario: Staff records that the patient attended
    Given an appointment is awaiting an attendance outcome
    And the staff member is authorized to update attendance
    When the staff member records the patient as Attended
    Then the appointment status is updated to Attended
    And the system records who made the update and when

  Scenario: Staff records that the patient did not attend
    Given an appointment is awaiting an attendance outcome
    And the staff member is authorized to update attendance
    When the staff member records the patient as No-show
    Then the appointment status is updated to No-show
    And the system records who made the update and when

  Scenario: Patient did not respond to a reminder
    Given a patient has not responded to an SMS reminder
    When the appointment attendance outcome has not yet been recorded by staff
    Then the system does not automatically mark the appointment as No-show
```

### US-10 — Retain reminder and patient-action history

| Field | Description |
|---|---|
| User Story | As clinic staff, I want reminder activity and patient appointment actions to be recorded, so that I can review what happened when following up on an appointment. |
| Priority | Should Have |
| Related Requirements | FR-12; NFR-05, NFR-08 |

Acceptance criteria (Gherkin)

```gherkin
Feature: Appointment activity history

  Scenario: Reminder activity is recorded
    Given the system submits an SMS reminder to the SMS provider
    When the provider returns the available submission or delivery information
    Then the system records the reminder event and its timestamp
    And the system stores the returned outcome where available

  Scenario: Patient action is recorded
    Given a patient confirms, cancels, or submits a rescheduling action
    When the system processes the action
    Then the system records the action and its timestamp
    And the system records the resulting status or request outcome

  Scenario: Repeated event is processed
    Given the system receives the same event more than once
    When the event is processed
    Then the system avoids creating duplicate appointment changes
    And the event history remains traceable
```

Data note: A submitted or delivered SMS must not be described as read by the patient unless the service provides evidence of that specific event.

### US-11 — View basic appointment performance reports

| Field | Description |
|---|---|
| User Story | As clinic staff or an authorized manager, I want to view basic appointment and reminder reports, so that I can monitor appointment outcomes and review how the process is performing. |
| Priority | Should Have |
| Related Requirements | FR-13 |

Acceptance criteria (Gherkin)

```gherkin
Feature: Appointment performance reports

  Scenario: Authorized user views an appointment report
    Given an authorized staff member opens the reporting area
    When the report is generated for the selected reporting period
    Then the report displays available appointment volume and attendance outcomes
    And the report displays no-show rate using the agreed calculation

  Scenario: Reminder and patient-action data is available
    Given reminder, confirmation, cancellation, and rescheduling events have been recorded
    When the authorized user views the report
    Then the report includes the available reminder and patient-action measures
    And the report distinguishes unavailable data from a value of zero

  Scenario: No records exist for the selected period
    Given no appointment records exist for the selected reporting period
    When the report is generated
    Then the system displays an appropriate no-data message
    And the system does not present missing values as zero-rate results
```

### US-12 — Identify reminder delivery and integration issues

| Field | Description |
|---|---|
| User Story | As clinic staff, I want unsuccessful reminder delivery or appointment-update cases to be visible when the connected services provide this information, so that I can follow up on cases that may need manual attention. |
| Priority | Could Have |
| Related Requirements | FR-14; NFR-10 |

Acceptance criteria (Gherkin)

```gherkin
Feature: Surface service and integration issues

  Scenario: SMS provider reports a delivery failure
    Given an eligible reminder has been submitted to the SMS provider
    When the provider returns a delivery-failure status
    Then the system records the failure outcome
    And the failure is visible to authorized staff

  Scenario: Appointment update fails
    Given a patient submits an appointment change
    When the connected appointment system reports that the update failed
    Then the system records the failure
    And the system does not display the requested change as completed
    And the case is visible to authorized staff for follow-up

  Scenario: External service provides no delivery status
    Given an SMS has been submitted to the provider
    And the provider does not return delivery information
    When the system displays the reminder history
    Then the reminder is shown as submitted or with the appropriate known status
    And the system does not label the message as delivered or read without evidence

### US-13 – Review and Process Rescheduling Requests

| Field | Description |
|---|---|
| User Story | As clinic staff, I want to review patient rescheduling requests and approve or decline them, so that appointment changes follow clinic scheduling policies. |
```

## 4. User Story and Requirement Traceability

This table links each user story to the functional requirements in `05_Functional_and_Non_Functional_Requirements.md`.

| User Story | Related Functional Requirements | Priority |
|---|---|---|
| US-01 — View existing appointment details | FR-01 | Must Have |
| US-02 — Receive an initial SMS reminder | FR-02, FR-08 | Must Have |
| US-03 — Access the self-service interface securely | FR-03 | Must Have |
| US-04 — Confirm intention to attend | FR-04, FR-09 | Must Have |
| US-05 — Request or complete an appointment reschedule | FR-05, FR-09 | Must Have |
| US-06 — Cancel an existing appointment | FR-06, FR-09 | Must Have |
| US-07 — Receive a follow-up reminder | FR-07 | Should Have |
| US-08 — Monitor appointment statuses | FR-10 | Must Have |
| US-09 — Record appointment attendance outcome | FR-11 | Must Have |
| US-10 — Retain reminder and patient-action history | FR-12 | Should Have |
| US-11 — View basic appointment performance reports | FR-13 | Should Have |
| US-12 — Identify reminder delivery and integration issues | FR-14 | Could Have |

## 5. Cross-Cutting Non-Functional Requirements

The following non-functional requirements apply across multiple stories rather than representing standalone patient-facing features:

- Security and privacy (NFR-01, NFR-02): Patients can only access their own appointment information. Staff functions require authorized access. Only information needed for appointment management should be exposed.
- Performance and availability (NFR-03, NFR-04): The proposed pilot targets are a 3-second response time for common pages and lookups under the agreed load, and 99.5% monthly availability. These targets require stakeholder and technical validation.
- Reliability (NFR-05): Repeated event processing must not create duplicate appointment changes. Failures must be logged for review.
- Usability and compatibility (NFR-06, NFR-07): Patient journeys should use clear labels, a limited number of steps, and mobile-friendly screens. Supported devices and browsers must be agreed and tested.
- Auditability (NFR-08): Important actions must retain the action, timestamp, resulting status, and actor where applicable.
- Maintainability and integration (NFR-09, NFR-10): Authorized personnel should be able to maintain reminder settings and templates. Integration failures must be logged, and unresolved changes must be clearly flagged.

## 6. Backlog Notes and Items to Confirm

Before the backlog is treated as implementation-ready, the product owner or clinic stakeholders should confirm:

1. Whether the first release will perform direct rescheduling or submit requests for staff to process.
2. The clinic's cancellation and rescheduling cut-off rules.
3. Whether the proposed 48-hour initial and 24-hour follow-up reminders are suitable.
4. The patient-verification method and secure-link expiry rules.
5. Which SMS provider statuses are available (submitted, delivered, failed, or other provider-defined statuses).
6. Which staff roles may view appointments, update attendance, and access reports.
7. The definitions and reporting rules for confirmation, cancellation, rescheduling, attendance, and no-show rates.

These items are dependencies or policy decisions, not details that can be inferred from the Medical Appointment No-Shows dataset.

## 7. Suggested Jira Backlog Structure

Create one Epic and add the stories below as child issues. The IDs in this document are proposed reference IDs for organizing the case study; Jira will assign its own issue keys when the items are created.

| Jira Issue Type | Proposed Reference | Summary |
|---|---|---|
| Epic | EPIC-01 | Appointment Reminder and Self-Service Management |
| Story | US-01 | View existing appointment details |
| Story | US-02 | Receive an initial SMS reminder |
| Story | US-03 | Access the self-service interface securely |
| Story | US-04 | Confirm intention to attend |
| Story | US-05 | Request or complete an appointment reschedule |
| Story | US-06 | Cancel an existing appointment |
| Story | US-07 | Receive a follow-up reminder when there is no response |
| Story | US-08 | Monitor appointment statuses |
| Story | US-09 | Record appointment attendance outcome |
| Story | US-10 | Retain reminder and patient-action history |
| Story | US-11 | View basic appointment performance reports |
| Story | US-12 | Identify reminder delivery and integration issues |

Suggested Jira workflow: To Do → In Progress → In Review → Done.

Definition of Done (initial proposal): A story is considered Done when its acceptance criteria have been met, the relevant tests have passed, role and privacy checks have been completed where applicable, failures are handled or logged, and the Product Owner or designated stakeholder has accepted the result.
