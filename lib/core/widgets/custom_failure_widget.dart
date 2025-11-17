import 'package:flutter/material.dart';

class CustomFailureWidget extends StatelessWidget {
  final String message;

  const CustomFailureWidget({
    Key? key,
    required this.message,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.redAccent,
          ),
        ),
      ),
    );
  }
}
