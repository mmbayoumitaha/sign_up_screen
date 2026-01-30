import 'package:flutter/material.dart';

class ValidationRow extends StatelessWidget {
  const ValidationRow({super.key, required this.text, required this.isValid});

  final String text;
  final bool isValid;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.cancel,
            color: isValid ? Colors.green : Colors.red,
            size: 20,
          ),
          SizedBox(width: 10),
          Text(
            text,
            style: TextStyle(color: isValid ? Colors.green : Colors.red),
          ),
        ],
      ),
    );
    ;
  }
}
