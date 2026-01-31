import 'package:flutter/material.dart';
import '../models/order.dart';

class OrderForm extends StatefulWidget {
  final Function(Order) onAdd;

  const OrderForm({super.key, required this.onAdd});

  @override
  State<OrderForm> createState() => _OrderFormState();
}

class _OrderFormState extends State<OrderForm> {
  final itemCtrl = TextEditingController();
  final nameCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();
  String currency = 'USD';

  void submit() {
    if (itemCtrl.text.isEmpty ||
        nameCtrl.text.isEmpty ||
        priceCtrl.text.isEmpty ||
        qtyCtrl.text.isEmpty) return;

    widget.onAdd(
      Order(
        item: itemCtrl.text,
        itemName: nameCtrl.text,
        price: int.parse(priceCtrl.text),
        currency: currency,
        quantity: int.parse(qtyCtrl.text),
      ),
    );

    itemCtrl.clear();
    nameCtrl.clear();
    priceCtrl.clear();
    qtyCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: TextField(controller: itemCtrl, decoration: const InputDecoration(labelText: 'Item'))),
            const SizedBox(width: 10),
            Expanded(child: TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Item Name'))),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: TextField(controller: priceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Price'))),
            const SizedBox(width: 10),
            Expanded(child: TextField(controller: qtyCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Quantity'))),
            const SizedBox(width: 10),
            Expanded(
              child: DropdownButtonFormField(
                value: currency,
                items: ['USD', 'VND', 'EUR']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => currency = v!),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton(
            onPressed: submit,
            child: const Text('Add Item'),
          ),
        ),
      ],
    );
  }
}
