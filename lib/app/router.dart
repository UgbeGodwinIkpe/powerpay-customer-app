import 'package:go_router/go_router.dart';
import 'package:powerpay/features/auth/presentation/pages/activate_account.dart';
import 'package:powerpay/features/auth/presentation/pages/create_password.dart';
import 'package:powerpay/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:powerpay/features/auth/presentation/pages/login_page.dart';
import 'package:powerpay/features/auth/presentation/pages/password_created_success_pape.dart';
import 'package:powerpay/features/auth/presentation/pages/password_reset_success_page.dart';
import 'package:powerpay/features/auth/presentation/pages/reset_password_page.dart';
import 'package:powerpay/features/auth/presentation/pages/verification_page.dart';
import 'package:powerpay/features/billing/presentation/pages/bill_detail.dart';
import 'package:powerpay/features/billing/presentation/pages/bill_details_page.dart';
import 'package:powerpay/features/dashboard/models/dashboard_model.dart';
import 'package:powerpay/features/payments/models/payment_arguments.dart';
import 'package:powerpay/features/payments/models/payment_initialize_response.dart';
import 'package:powerpay/features/settings/presentation/pages/about_page.dart';
import 'package:powerpay/features/settings/presentation/pages/help_support_page.dart';
import 'package:powerpay/features/payments/models/payment_history.dart';
import '../features/onboarding/presentation/pages/splash_page.dart';
import '../features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:powerpay/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:powerpay/features/billing/presentation/pages/bills_page.dart';
import 'package:powerpay/features/payments/presentation/pages/payment_page.dart';
import 'package:powerpay/features/payments/presentation/pages/payment_success_page.dart';
import 'package:powerpay/features/payments/presentation/pages/payment_history_page.dart';
import 'package:powerpay/features/payments/presentation/pages/receipt_page.dart';
import 'package:powerpay/features/notifications/presentation/pages/notification_page.dart';
import 'package:powerpay/features/complaints/presentation/pages/complaint_details_page.dart';
import 'package:powerpay/features/complaints/presentation/pages/complaint_type_page.dart';
import 'package:powerpay/features/complaints/presentation/pages/my_complaints_page.dart';
import 'package:powerpay/features/complaints/presentation/pages/complaint_view_page.dart';
import 'package:powerpay/features/profile/presentation/pages/profile_page.dart';
import 'package:powerpay/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:powerpay/features/profile/presentation/pages/change_password_page.dart';
import 'package:powerpay/features/settings/presentation/pages/settings_page.dart';
import 'package:powerpay/features/payments/presentation/pages/paystack_checkout_page.dart';
import 'package:powerpay/features/billing/data/models/bill.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/verification',
        builder: (context, state) => const VerificationPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const AccountActivationPage(), //RegisterPage(),
      ),

      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(), //ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/reset-password',
        builder: (context, state) => const ResetPasswordPage(),
      ),
      GoRoute(
        path: '/password-reset-success',
        builder: (context, state) =>
            const PasswordResetSuccessPage(),
      ),
      GoRoute(
        path: '/password-created-success',
        builder: (context, state) =>
            const PasswordCreatedSuccessPage(),
      ),
      GoRoute(
        path: '/create-password',
        builder: (context, state) => const CreatePasswordPage(), //ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: '/bills',
        builder: (context, state) => const BillsPage(),
      ),
      GoRoute(
        path: '/bill-details',
        builder: (context, state) {
          final bill = state.extra as RecentBill;

          return BillDetailsPage(
            bill: bill,
          );
        },
      ),
      GoRoute(
        path: '/bill-detail',
        builder: (context, state) {
          final bill = state.extra as Bill;

          return BillDetailPage(
            bill: bill,
          );
        },
      ),
      GoRoute(
        path: '/payment',
        builder: (context, state) {
          final args = state.extra as PaymentArguments;

          return PaymentPage(
            arguments: args,
          );
        },
      ),
      GoRoute(
        path: '/payment-success',
        builder: (context, state) => const PaymentSuccessPage(),
      ),
      GoRoute(
        path: '/payment-history',
        builder: (context, state) => const PaymentHistoryPage(),
      ),
      GoRoute(
        path: '/receipt',
        builder: (context, state) {
          final payment = state.extra as PaymentHistory;

          return ReceiptPage(
            payment: payment,
          );
        },
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationPage(),
      ),
      GoRoute(
        path: '/report-complaint',
        builder: (context, state) => const ComplaintTypePage(),
      ),

      GoRoute(
        path: '/complaint-details',
        builder: (context, state) => const ComplaintDetailsPage(),
      ),
      GoRoute(
        path: '/my-complaints',
        builder: (context, state) => const MyComplaintsPage(),
      ),
      GoRoute(
        path: '/complaint-view',
        builder: (context, state) => const ComplaintViewPage(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/edit-profile',
        builder: (context, state) => const EditProfilePage(),
      ),

      GoRoute(
        path: '/change-password',
        builder: (context, state) => const ChangePasswordPage(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: '/help-support',
        builder: (context, state) => const HelpSupportPage(),
      ),

      GoRoute(
        path: '/about',
        builder: (context, state) => const AboutPage(),
      ),
      GoRoute(
        path: "/paystack",
        builder: (context, state) {
          final payment =state.extra as PaymentInitializeResponse;
          return PaystackCheckoutPage(
            payment: payment,
          );
        },
      ),
    ],
  );
}