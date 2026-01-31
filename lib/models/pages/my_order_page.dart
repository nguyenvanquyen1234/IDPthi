import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/order.dart';
import '../widgets/order_form.dart';
import '../widgets/order_table.dart';
import '../widgets/search_box.dart';

class MyOrderPage extends StatefulWidget {
  const MyOrderPage({super.key});

  @override
  State<MyOrderPage> createState() => _MyOrderPageState();
}

class _MyOrderPageState extends State<MyOrderPage> {
  String jsonString = '''
  [{"Item":"A1000","ItemName":"Iphone 15","Price":1200,"Currency":"USD","Quantity":1},
   {"Item":"A1001","ItemName":"Iphone 16","Price":1500,"Currency":"USD","Quantity":1}]
  ''';

  List<Order> orders = [];
  List<Order> filteredOrders = [];

  @override
  void initState() {
    super.initState();
    loadOrders();
  }

  void loadOrders() {
    final List data = json.decode(jsonString);
    orders = data.map((e) => Order.fromJson(e)).toList();
    filteredOrders = orders;
  }

  void addOrder(Order order) {
    setState(() {
      orders.add(order);
      filteredOrders = orders;
    });
  }

  void deleteOrder(int index) {
    setState(() {
      orders.removeAt(index);
      filteredOrders = orders;
    });
  }

  void search(String keyword) {
    setState(() {
      filteredOrders = keyword.isEmpty
          ? orders
          : orders
              .where((o) =>
                  o.itemName.toLowerCase().contains(keyword.toLowerCase()))
              .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FPT Aptech'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'My Order',
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange),
            ),
            const SizedBox(height: 20),

            OrderForm(onAdd: addOrder),
            const SizedBox(height: 20),

            SearchBox(onSearch: search),
            const SizedBox(height: 20),

            OrderTable(
              orders: filteredOrders,
              onDelete: deleteOrder,
            ),
          ],
        ),
      ),
    );
  }
}
