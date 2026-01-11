import 'package:flutter/material.dart';

class FieldFeedScreen extends StatelessWidget {
  const FieldFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Empty-safe for now
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 3,
      itemBuilder: (_, i) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF121212),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Text(
            'Offline demo post.\nReal data will appear here.',
            style: TextStyle(color: Colors.white70),
          ),
        );
      },
    );
  }
}
