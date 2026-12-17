# 3. Reminder Process Analysis

## 3.1 Purpose

This section explains what the proposed system should do before, during, and after an appointment reminder is sent. The aim is to make sure that reminders reach eligible patients at the right time and that patients have a straightforward way to manage their appointments.

The process focuses on the main features proposed for this project: automated SMS reminders, appointment confirmation, rescheduling, cancellation, and attendance tracking.

## 3.2 Before the reminder (BR)

Before sending a reminder, the system needs to identify upcoming appointments and check that each one is eligible for a notification. It should also prepare the message to send to the patient.

| ID | Activity | Description | Expected result |
|---|---|---|---|
| BR-01 | Find upcoming appointments | Check the appointment schedule and identify appointments that are approaching. | The system has a list of appointments that may need a reminder. |
| BR-02 | Check appointment status | Make sure each appointment is still active and has not been cancelled. | Cancelled appointments are left out of the reminder process. |
| BR-03 | Check patient contact details | Check that the patient has a mobile number and that it is in a valid format. | The system can identify appointments with a usable contact number. |
| BR-04 | Check SMS preferences | Check whether the patient has agreed to receive SMS notifications. | Reminders are sent only to patients who are eligible to receive them. |
| BR-05 | Set the reminder time | Work out when the reminder should be sent based on the appointment date and time. | Each eligible appointment has a scheduled reminder time. |
| BR-06 | Prepare the message | Create a message with the appointment date, time, clinic information, and a secure link to manage the appointment. | The reminder is ready to be sent. |

### Proposed reminder timing

For the first version of the system, the project will use the following timings as working assumptions:

- Send the first reminder 48 hours before the appointment.
- When an appointment is booked less than 48 hours before it starts, send the first reminder shortly after booking (proposed: within 5 minutes).
- Send one follow-up reminder 24 hours before the appointment if the patient has not responded and the appointment is still active.

These timings are proposed business rules for the case study, not findings from the historical dataset. They should be configurable to suit the clinic's needs. For appointments booked less than 24 hours in advance, the clinic would need to define whether a follow-up reminder is appropriate.

## 3.3 During the reminder (DR)

Once the reminder is prepared, the system sends it to the patient's registered mobile number. The message should give the patient enough information to identify the appointment and provide a simple way to review or manage it.

| ID | Activity | Description | Expected result |
|---|---|---|---|
| DR-01 | Send the SMS reminder | Send the prepared message to the patient's registered mobile number through the SMS provider. | The reminder request is submitted to the SMS provider. |
| DR-02 | Record the notification result | Save the sending attempt, its timestamp, and any delivery status returned by the SMS provider. | The clinic can see whether a message was sent, delivered, or failed when that information is provided by the SMS service. |
| DR-03 | Show appointment details | When the patient opens the secure link, display the appointment date, time, and clinic information. | The patient can review the appointment before choosing what to do. |
| DR-04 | Offer appointment options | Let the patient confirm, reschedule, or cancel the appointment. | The patient can choose the option that best fits their situation. |
| DR-05 | Check the patient's request | Before making a change, check that the appointment is still active and that the requested action is allowed. | Invalid, expired, or outdated requests are not processed. |

### What can the patient do?

After opening the link, the patient can choose one of the following options:

| Patient action | How the system should respond |
|---|---|
| **Confirm** | Change the appointment status to `Confirmed` and record when the patient confirmed it. |
| **Reschedule** | Allow patients to select a preferred alternative date and time and submit a rescheduling request. The original appointment remains unchanged while the request is pending. Clinic staff review the request and approve or decline it based on availability and clinic policies. |
| **Cancel** | Ask the patient to confirm the cancellation. Once confirmed, change the appointment status to `Cancelled` and release the slot. |
| **Take no action** | Leave the appointment unchanged. If it is still eligible, the system may send the planned follow-up reminder. |

## 3.4 After the reminder (AR)

After the patient responds—or if they do not respond—the system needs to keep the appointment record up to date. Clinic staff should also be able to see the latest appointment status and record whether the patient attended.

| ID | Activity | Description | Expected result |
|---|---|---|---|
| AR-01 | Save the patient's response | Record whether the patient confirmed, rescheduled, or cancelled the appointment, including the time of the action. | The system keeps a record of the patient's response. |
| AR-02 | Update the appointment status | Change the appointment record to reflect the action taken. | The appointment shows its latest valid status. |
| AR-03 | Update appointment availability | Release the original slot after a successful reschedule or cancellation. For a reschedule, reserve the new slot as part of the same successful transaction. | The appointment schedule reflects the latest availability. |
| AR-04 | Send a confirmation message | Send a confirmation SMS after an appointment has been successfully confirmed, rescheduled, or cancelled. | The patient receives confirmation that the action was completed. |
| AR-05 | Handle patients who do not respond | Check whether the patient has responded by the follow-up reminder time. | A follow-up is sent only to eligible patients who have not already confirmed, rescheduled, or cancelled. |
| AR-06 | Record the attendance outcome | After the appointment time, allow an authorized staff member to mark the appointment as `Attended` or `No-show`. | The final attendance outcome is recorded. |
| AR-07 | Review process results | Track reminder activity, patient responses, appointment changes, and attendance outcomes. | The clinic can review how the process is being used and whether no-show rates change over time. |

## 3.5 Appointment Statuses

To avoid confusion, the system should use a consistent set of statuses that show where each appointment is in its lifecycle.

| Status | Meaning |
|---|---|
| `Scheduled` | The appointment has been booked, but the patient has not confirmed it. |
| `Confirmed` | The patient has confirmed that they intend to attend. |
| `Cancelled` | The appointment has been cancelled. |
| `Attended` | The patient attended the appointment. |
| `No-show` | The patient did not attend the appointment. |

A patient who does not respond to a reminder should remain in the `Scheduled` status. No response does not automatically mean that the patient has missed the appointment. The clinic should record `Attended` or `No-show` after the appointment, based on the actual attendance outcome.

## 3.6 Key Business Rules and Assumptions

The following rules will guide the initial design. They are working assumptions for this case study and should be confirmed with the clinic before any real implementation.

1. The system sends SMS reminders only when the patient has a valid mobile number and has agreed to receive SMS notifications.
2. The system does not send reminders for appointments that have been cancelled.
3. The first reminder is scheduled for 48 hours before the appointment. For appointments booked less than 48 hours in advance, the system sends the reminder shortly after booking, as described above.
4. A follow-up reminder is sent 24 hours before the appointment only when the appointment is still active and the patient has not responded. The clinic should define how this rule applies to appointments booked less than 24 hours in advance.
5. When a patient reschedules, the system must secure the new slot before releasing the original one. This prevents the patient from losing the original appointment if the new slot cannot be reserved.
6. If the selected slot is no longer available, the system informs the patient and leaves the original appointment unchanged.
7. After a successful cancellation or rescheduling, the system sends a confirmation message and cancels reminders linked to the old appointment time.
8. A patient who does not respond remains in the `Scheduled` status until the clinic records the appointment outcome.
9. Reminder and appointment times follow the clinic's configured local time zone.
10. The system validates secure appointment links before showing or changing appointment information.

## 3.7 Data Limitations

The Medical Appointment No-Shows dataset helps us understand past appointment attendance, but it does not contain all the information needed to evaluate the full reminder process.

| Information needed | Available in dataset? | Why it matters |
|---|---|---|
| Appointment booking date | Yes (`ScheduledDay`) | Helps calculate how long patients wait between booking and the appointment. |
| Appointment date | Yes (`AppointmentDay`) | Shows when the patient was expected to attend. |
| Whether an SMS was recorded | Yes (`SMS_received`) | Allows no-show rates to be compared by SMS status. |
| Exact SMS sending time | No | Needed to determine how far in advance the reminder was sent. |
| Confirmed SMS delivery status | No | Needed to distinguish a sending attempt from successful delivery. |
| Whether the patient read the message | No | Helps establish whether the reminder was seen. |
| Patient confirmation or response | No | Needed to measure how patients respond to reminders. |
| Rescheduling or cancellation history | No | Needed to understand appointment changes made before the appointment date. |
| Separate final attendance status | Not available as a full appointment-status history | Needed to follow the appointment through each stage of its lifecycle. |

Because of these gaps, the dataset can be used to establish a historical no-show baseline and identify patterns worth investigating. However, it cannot show how patients currently respond to reminders or prove that reminders directly cause attendance to improve.

## 3.8 Summary

The proposed reminder process has three stages:

1. **Before the reminder:** The system identifies upcoming appointments, checks patient contact details and SMS preferences, schedules the reminder, and prepares the message.
2. **During the reminder:** The system sends the SMS and gives the patient a secure way to view the appointment and confirm, reschedule, or cancel it.
3. **After the reminder:** The system records the patient's response, updates the appointment and available slots, sends any required confirmation or follow-up messages, and allows clinic staff to record the final attendance outcome.

This process will be the starting point for the To-be workflow diagram and the user stories developed in the next stage of the project.
