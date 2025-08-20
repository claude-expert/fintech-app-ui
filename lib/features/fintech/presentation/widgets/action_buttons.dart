import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildButton(icon: Icons.account_balance, title: 'Deposit'),

            _buildButton(icon: Icons.swap_horiz, title: 'Transfer'),

            _buildButton(icon: Icons.attach_money, title: 'Withdraw'),

            _buildButton(icon: Icons.apps, title: 'More'),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({required IconData icon, required String title}) =>
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton.outlined(onPressed: () {}, icon: Icon(icon)),

          SizedBox(height: 8),

          Text(title, style: TextStyle(color: Colors.black, fontSize: 13)),
        ],
      );
}
