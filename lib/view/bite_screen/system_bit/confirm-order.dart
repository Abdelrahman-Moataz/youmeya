import 'package:youmeya/consent/consent.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:youmeya/consent/store_api.dart';
import 'package:youmeya/view/home_secreen/home_screen.dart';
import 'package:youmeya/view/nav_bar/nav_bar.dart';

import '../../../consent/strings.dart';

class ConfirmationPage extends StatelessWidget {
  final Map<String, dynamic> bid;
  final String serviceName;

  ConfirmationPage({required this.bid, required this.serviceName});

  Future<void> confirmAndSubmitBid(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;
    final String? userUID = user?.uid;

    final orderData = {
      "service": serviceName,
      "provider_name": bid["provider"],
      "price": bid["price"],
      "time": DateTime.now().toIso8601String(),
      "user_uid": userUID,
    };

    try {
      // Save to Firebase
      await FirebaseFirestore.instance.collection('bidding').add(orderData);
      print("Bid successfully added to Firebase");

      // Send to WooCommerce API
      // The store credentials live in the API function, never in the app.
      final wooCommerceResponse = await StoreApi.createBid(orderData);

      if (wooCommerceResponse.statusCode == 201) {
        print("Bid successfully added to WooCommerce");
      } else {
        print("Failed to add bid to WooCommerce: ${wooCommerceResponse.statusCode}");
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.bidConfirmed)),
      );
    } catch (error) {
      print("Error submitting bid: $error");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.bidFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.confirmBid),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l10n.serviceValue("$serviceName"),
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text(context.l10n.providerValue("${bid["provider"]}"),
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text(context.l10n.priceValue("${bid["price"]}"),
                style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text(
                context.l10n.timeValue(
                    "${DateTime.now().toLocal().toString()}"),
                style: const TextStyle(fontSize: 18)),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () { confirmAndSubmitBid(context);
                Get.to( NavBar(currentIndex: 0.obs));
                },
              child: Text(context.l10n.confirmAndSubmit),
            ),
          ],
        ),
      ),
    );
  }
}

