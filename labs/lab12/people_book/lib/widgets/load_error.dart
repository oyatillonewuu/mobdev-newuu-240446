import 'package:flutter/material.dart';

class LoadErrorWidget extends StatelessWidget {
  const LoadErrorWidget({
    super.key,
    required this.onRetry,
    required this.errorMessage,
  });

  final Future<void> Function() onRetry;
  final String errorMessage;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .center,
      crossAxisAlignment: .center,
      spacing: 30.0,
      children: [
        Text(errorMessage, textAlign: .center),
        ElevatedButton(onPressed: onRetry, child: const Text("Retry")),
      ],
    );
  }
}
