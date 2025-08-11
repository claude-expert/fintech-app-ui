import 'package:flutter/material.dart';

class ActionBtns extends StatelessWidget {
  const ActionBtns({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        height: 100,
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 239, 243, 245),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _actionButton(icon: Icons.account_balance, label: 'Deposit'),
            _actionButton(icon: Icons.swap_horiz, label: 'Transfer'),
            _actionButton(icon: Icons.attach_money, label: 'Withdraw'),
            _actionButton(icon: Icons.apps_sharp, label: 'More'),
          ],
        ),
      ),
    );
  }

  Widget _actionButton({required IconData icon, required String label}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton.outlined(
          onPressed: () {},
          icon: Icon(icon, color: Color.fromARGB(255, 16, 80, 98)),
        ),

        SizedBox(height: 8),

        Text(
          label,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
