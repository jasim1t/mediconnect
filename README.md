# 🏥 Mediconnect – Doctor Consultation & Booking Application

Mediconnect is a Flutter-based Doctor Consultation & Appointment Booking application built using Clean Architecture and BLoC state management with Firebase backend integration.

The system supports role-based access for:

- 👩‍⚕️ Patients
- 👨‍⚕️ Doctors
- 👨‍💼 Admin

---

## 🚀 Features

### 🔐 Authentication
- Firebase Email & Password Authentication
- Role-based login (Patient / Doctor / Admin)
- Secure Firestore user management
- Doctor registration requires Admin approval

---

### 👨‍💼 Admin
- View pending doctor registrations
- Approve or reject doctors
- Real-time updates using Firestore streams

---

### 👨‍⚕️ Doctor
- Register with specialization
- Toggle online/offline availability
- Manage time slots
- View dashboard overview

---

### 👩‍⚕️ Patient
- View approved doctors
- View available time slots
- Book appointment
- Slot automatically marked as booked

---

## 🏗 Architecture

The project follows **Clean Architecture + BLoC** pattern.
lib/
├── core/
│ ├── error/
│ ├── usecases/
│ └── constants/
│
├── features/
│ ├── auth/
│ │ ├── data/
│ │ ├── domain/
│ │ └── presentation/
│ │
│ ├── admin/
│ ├── doctor/
│ └── patient/
│
└── main.dart

### Layers

**Presentation**
- UI
- BLoC (state management)

**Domain**
- Entities
- Usecases
- Repository contracts

**Data**
- Models
- Remote data sources
- Repository implementations

---

## 🗄 Firestore Database Structure

### 🔹 users Collection
users/{uid}
name
email
role (patient / doctor / admin)
approved (boolean)
specialization (doctor only)
isOnline (boolean)
createdAt

---

### 🔹 Doctor Slots (Subcollection)

---

### 🔹 bookings Collection

---

## 🔄 Booking Flow

1. Patient selects approved doctor
2. Patient views available slots (isBooked == false)
3. Patient books slot
4. Transaction:
    - Slot marked as isBooked = true
    - Booking document created

---

## 🔐 Firestore Security Rules (Development Version)

```js
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    match /users/{userId} {
      allow read: if request.auth != null;

      allow write: if request.auth != null
        && request.auth.uid == userId;

      match /slots/{slotId} {
        allow read: if request.auth != null;
        allow write: if request.auth != null;
      }
    }

    match /bookings/{bookingId} {
      allow create: if request.auth != null;
      allow read: if request.auth != null;
    }
  }
}