import 'package:flutter/material.dart';

class TransactionList extends StatelessWidget {
  const TransactionList({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(25.0),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Today, Aug 12'),

                Row(children: [Text('All Transactions')]),
              ],
            ),
          ),

          ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 239, 243, 245),
              child: Icon(Icons.fitness_center, color: Colors.purpleAccent),
            ),
            title: Text('Gym'),
            subtitle: Text('Payment'),
            trailing: Text('-\$45.99'),
          ),

          Divider(color: Colors.grey[200]),

          ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 239, 243, 245),
              child: Icon(Icons.account_balance, color: Colors.green),
            ),
            title: Text('Bank of America'),
            subtitle: Text('Deposit'),
            trailing: Text('\$1,320.00', style: TextStyle(color: Colors.green)),
          ),

          Divider(color: Colors.grey[200]),

          ListTile(
            leading: CircleAvatar(
              backgroundColor: Color.fromARGB(255, 239, 243, 245),
              child: Icon(Icons.send, color: Colors.orangeAccent),
            ),
            title: Text('To David Chibueze'),
            subtitle: Text('Sent'),
            trailing: Text('\$499.00'),
          ),
        ],
      ),
    );
  }
}
