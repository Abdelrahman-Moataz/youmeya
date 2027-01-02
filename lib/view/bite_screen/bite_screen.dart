import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:velocity_x/velocity_x.dart';
import 'dart:convert';

import 'package:youmeya/consent/firebase_consts.dart';
import 'package:youmeya/consent/store_api.dart';
import 'package:youmeya/l10n/l10n.dart';
import 'package:youmeya/view/bite_screen/push-data.dart';

class BiteScreen extends StatefulWidget {
  @override
  _BiteScreenState createState() => _BiteScreenState();
}

class _BiteScreenState extends State<BiteScreen> {
  List<Map<String, dynamic>> orders = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchOrderData();
  }

  String? errorMessage;

  Future<void> fetchOrderData() async {
    final http.Response response;
    try {
      // The store credentials live in the API function, never in the app.
      response = await StoreApi.listOrders();
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
      return;
    }

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      // Sort orders by ID in descending order
      orders = List<Map<String, dynamic>>.from(data);
      orders.sort((a, b) => b['id'].compareTo(a['id']));

      setState(() {
        orders = List<Map<String, dynamic>>.from(data);
        isLoading = false;
      });
    } else {
      setState(() {
        errorMessage =
            context.l10n.couldNotLoadOrders("${response.statusCode}");
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.ordersTitle),
        ),
        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: fetchOrderData, // Triggers data refresh on pull-down
                child: orders.isEmpty
                    ? Center(child: Text(context.l10n.noOrdersFound))
                    : ListView.builder(
                        itemCount: orders.length,
                        itemBuilder: (context, index) {
                          final order = orders[index];
                          return Card(
                            margin: const EdgeInsets.all(10),
                            child: ListTile(
                              title: Text(context.l10n
                                  .orderIdLabel("${order['id']}")),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(context.l10n
                                      .statusLabel("${order['status']}")),
                                  Text(context.l10n
                                      .currencyLabel("${order['currency']}")),
                                  Text(context.l10n
                                      .totalLabel("${order['total']}")),
                                  Text(context.l10n.dateCreatedLabel(
                                      "${order['date_created']}")),
                                ],
                              ),
                            ),
                          ).onTap((){
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => SubmitDataPage()),
                            );


                          });
                        },
                      ),
              ));
  }
}
