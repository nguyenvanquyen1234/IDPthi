import 'package:flutter/material.dart';
import '../models/order.dart';

class OrderTable extends StatelessWidget {
  final List<Order> orders;
  final Function(int) onDelete;

  const OrderTable({
    super.key,
    required this.orders,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: orders.asMap().entries.map((e) {
        return ListTile(
          leading: Text('${e.key + 1}'),
          title: Text(e.value.itemName),
          subtitle: Text('${e.value.price} ${e.value.currency}'),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => onDelete(e.key),
          ),
        );
      }).toList(),
    );
  }
}
