import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:velocity_x/velocity_x.dart';
import 'dart:convert';

import 'package:youmeya/consent/firebase_consts.dart';
import 'package:youmeya/consent/store_api.dart';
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
        errorMessage = "Could not load orders (${response.statusCode}).";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Orders'),
        ),
        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: fetchOrderData, // Triggers data refresh on pull-down
                child: orders.isEmpty
                    ? const Center(child: Text('No orders found'))
                    : ListView.builder(
                        itemCount: orders.length,
                        itemBuilder: (context, index) {
                          final order = orders[index];
                          return Card(
                            margin: const EdgeInsets.all(10),
                            child: ListTile(
                              title: Text('Order ID: ${order['id']}'),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Status: ${order['status']}'),
                                  Text('Currency: ${order['currency']}'),
                                  Text('Total: ${order['total']}'),
                                  Text(
                                      'Date Created: ${order['date_created']}'),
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
