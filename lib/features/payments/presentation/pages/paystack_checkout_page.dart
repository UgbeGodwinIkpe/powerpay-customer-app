import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:powerpay/features/dashboard/providers/dashboard_provider.dart';
import 'package:powerpay/features/payments/models/payment_initialize_response.dart';
import 'package:powerpay/features/payments/providers/payment_provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
 
class PaystackCheckoutPage extends ConsumerStatefulWidget {
  final PaymentInitializeResponse payment;

  const PaystackCheckoutPage({
    super.key,
    required this.payment,
  });

  @override
  ConsumerState<PaystackCheckoutPage> createState() =>
      _PaystackCheckoutPageState();
}

class _PaystackCheckoutPageState
    extends ConsumerState<PaystackCheckoutPage> {

  late final WebViewController controller;
  

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(

          onNavigationRequest: (request) async {
            final url = request.url;

            if (url.contains("payment-success")) {

              final error = await ref
                  .read(paymentProvider.notifier)
                  .verifyPayment(
                    reference: widget.payment.reference,
                  );

              if (error == null) {

                await ref.read(dashboardProvider.notifier).loadDashboard();

                context.go("/payment-success");

              } else {

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(error)),
                );
              }

              return NavigationDecision.prevent;
            }

            if (url.contains("cancel")) {

              context.pop();

              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.payment.authorizationUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Payment"),
      ),
      body: WebViewWidget(
        controller: controller,
      ),
    );
  }
}