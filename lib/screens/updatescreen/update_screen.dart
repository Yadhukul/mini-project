// import 'package:flutter/material.dart';
// import 'package:income_expense/functions/add.dart';
// import 'package:income_expense/model/transaction_model.dart';

// class UpdateScreen extends StatefulWidget {
//   final TransactionModel transaction;

//   const UpdateScreen({super.key, required this.transaction});

//   @override
//   State<UpdateScreen> createState() => _UpdateScreenState();
// }

// class _UpdateScreenState extends State<UpdateScreen> {
//   final _nameController = TextEditingController();
//   final _amountController = TextEditingController();
//   final _dateController = TextEditingController();
//   String? _selectedType;

//   @override
//   void initState() {
//     super.initState();

//     _nameController.text = widget.transaction.name;
//     _amountController.text = widget.transaction.amount;
//     _dateController.text = widget.transaction.date;
//     _selectedType = widget.transaction.type;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Update Transaction')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextFormField(
//               controller: _nameController,
//               decoration: const InputDecoration(labelText: 'Name'),
//             ),
//             const SizedBox(height: 10),
//             TextFormField(
//               controller: _amountController,
//               keyboardType: TextInputType.number,
//               decoration: const InputDecoration(labelText: 'Amount'),
//             ),
//             const SizedBox(height: 10),
//             TextFormField(
//               controller: _dateController,
//               decoration: const InputDecoration(labelText: 'Date'),
//             ),
//             const SizedBox(height: 10),
//             DropdownButtonFormField<String>(
//               value: _selectedType,
//               items: const [
//                 DropdownMenuItem(value: 'Income', child: Text('Income')),
//                 DropdownMenuItem(value: 'Expense', child: Text('Expense')),
//               ],
//               onChanged: (value) {
//                 setState(() {
//                   _selectedType = value;
//                 });
//               },
//               decoration: const InputDecoration(labelText: 'Type'),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () async {
//                 if (_nameController.text.isEmpty ||
//                     _amountController.text.isEmpty ||
//                     _dateController.text.isEmpty ||
//                     _selectedType == null) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(content: Text("Please fill all fields")),
//                   );
//                   return;
//                 }

//                 final updatedTransaction = TransactionModel(
//                   name: _nameController.text,
//                   amount: _amountController.text,
//                   date: _dateController.text,
//                   type: _selectedType!,
//                 );

//                 if (widget.transaction.id != null) {
//                   await updaion(widget.transaction.id!, updatedTransaction);
//                 }

//                 Navigator.pop(context);
//               },
//               child: const Text('Update'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
