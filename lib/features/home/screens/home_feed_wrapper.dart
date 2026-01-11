import 'package:flutter/material.dart';
import 'field_feed_screen.dart';
import 'opportunities_screen.dart';

enum HomeFeedMode { field, opportunities }

class HomeFeedWrapper extends StatefulWidget {
  const HomeFeedWrapper({super.key});

  @override
  State<HomeFeedWrapper> createState() => _HomeFeedWrapperState();
}

class _HomeFeedWrapperState extends State<HomeFeedWrapper> {
  HomeFeedMode _mode = HomeFeedMode.field;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              _toggle('Field Feed', _mode == HomeFeedMode.field, () {
                setState(() => _mode = HomeFeedMode.field);
              }),
              _toggle('Opportunities', _mode == HomeFeedMode.opportunities, () {
                setState(() => _mode = HomeFeedMode.opportunities);
              }),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: _mode == HomeFeedMode.field
              ? const FieldFeedScreen()
              : const OpportunitiesScreen(),
        ),
      ],
    );
  }

  Widget _toggle(String label, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF00E5FF) : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: active ? Colors.black : Colors.white54,
            ),
          ),
        ),
      ),
    );
  }
}
