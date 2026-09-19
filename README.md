# ⚡ PowerPay Customer App

PowerPay Customer App is a modern mobile/web application built with **Flutter** that allows electricity customers to manage their electricity bills, make payments, view payment history, and access digital payment receipts from one place.

The application provides customers with a simple and convenient way to monitor their electricity billing information and manage payments digitally.

---

## 🚀 Features

### 📊 Customer Dashboard
- Personalized customer greeting
- Customer profile information
- Account number display
- Outstanding balance
- Number of outstanding bills
- Recent bills
- Last payment information
- Quick access to important actions
- Pull-to-refresh dashboard data

### 🧾 Bills Management
- View current electricity bills
- View historical bills
- View individual bill details
- Billing period information
- Electricity consumption information
- Bill amount and outstanding balance
- Bill payment status
- Due dates

### 💳 Online Payments
- Secure online bill payment
- Paystack payment integration
- Card payment support through Paystack
- Payment initialization
- Payment verification
- Transaction reference tracking
- Payment status updates

### 📜 Payment History
- View previous transactions
- Transaction references
- Payment amounts
- Payment methods
- Payment dates
- Payment status
- Associated bill information

### 🧾 Digital Receipts
- View payment receipts
- Customer information
- Account information
- Billing information
- Payment details
- Transaction reference
- Payment date
- Downloadable receipts

### 🔔 Notifications
- Customer notifications
- Payment-related notifications
- Bill-related notifications

### 👤 Customer Account
- Customer profile
- Account information
- Settings
- Help and support
- About PowerPay

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| Flutter | Frontend application |
| Dart | Programming language |
| Riverpod | State management |
| GoRouter | Navigation |
| Dio | HTTP/API communication |
| Google Fonts | UI typography |
| Paystack | Payment processing |
| REST API | Backend communication |

---

## 🏗️ Architecture

The application follows a structured architecture separating UI, state management, models, repositories, and API communication.

```text
lib/
│
├── models/
│   ├── dashboard_model.dart
│   ├── bill.dart
│   ├── payment_history.dart
│   └── ...
│
├── providers/
│   ├── dashboard_provider.dart
│   ├── payment_provider.dart
│   ├── payment_history_provider.dart
│   └── ...
│
├── repositories/
│   ├── dashboard_repository.dart
│   ├── payment_repository.dart
│   └── ...
│
├── pages/
│   ├── dashboard/
│   ├── bills/
│   ├── payments/
│   ├── receipt/
│   └── ...
│
├── widgets/
│   ├── bill_card.dart
│   ├── summary_card.dart
│   └── ...
│
├── router.dart
└── main.dart