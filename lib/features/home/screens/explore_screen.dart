import 'package:flutter/material.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Search bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: Colors.white54),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Search projects, people...',
                    style: TextStyle(color: Colors.white38),
                  ),
                ),
                Icon(Icons.tune, color: Colors.white54),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Matched Projects
          const _SectionHeader(
            title: 'Matched for your Skills',
            action: 'See All',
          ),

          const SizedBox(height: 12),

          SizedBox(
            height: 220,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                _ProjectCard(),
                SizedBox(width: 12),
                _ProjectCard(),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // People
          const _SectionHeader(
            title: 'People to Collaborate With',
            action: 'See All',
          ),

          const SizedBox(height: 12),

          SizedBox(
            height: 96,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                _PersonAvatar(name: 'Sarah', role: 'CS Major'),
                _PersonAvatar(name: 'Mike', role: 'Design'),
                _PersonAvatar(name: 'Jessica', role: 'Business'),
                _PersonAvatar(name: 'Alex', role: 'Engineer'),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Tools
          const _SectionHeader(title: 'Recommended Tools'),

          const SizedBox(height: 12),

          const _ToolTile(
            name: 'Figma',
            description: 'Design & Prototyping',
          ),
          const _ToolTile(
            name: 'VS Code',
            description: 'Development Environment',
          ),
          const _ToolTile(
            name: 'Notion',
            description: 'Productivity & Notes',
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? action;

  const _SectionHeader({required this.title, this.action});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        if (action != null)
          Text(
            action!,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF00E5FF),
            ),
          ),
      ],
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 96,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(16),
            ),
            alignment: Alignment.center,
            child: const Text(
              'Preview',
              style: TextStyle(color: Colors.white38),
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'AI Chatbot Project',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Looking for: Python, UI Design',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white70,
            ),
          ),
          const Spacer(),
          Container(
            alignment: Alignment.center,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFF00E5FF),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text(
              'View Project',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PersonAvatar extends StatelessWidget {
  final String name;
  final String role;

  const _PersonAvatar({
    required this.name,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 28,
            backgroundColor: Color(0xFF1A1A1A),
            child: Icon(Icons.person, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            name,
            style: const TextStyle(fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            role,
            style: const TextStyle(
              fontSize: 10,
              color: Colors.white54,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ToolTile extends StatelessWidget {
  final String name;
  final String description;

  const _ToolTile({
    required this.name,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.extension, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white54,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.white38),
        ],
      ),
    );
  }
}
