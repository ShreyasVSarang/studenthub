import 'package:flutter/material.dart';

class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  const Text(
                    'Project Details',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.share_outlined),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Title
                  const Text(
                    'AR Navigation App',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Goal: Create an indoor navigation system for campus '
                    'buildings using AR markers to help new students find '
                    'their classrooms easily.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Tech Stack
                  const Text(
                    'Technical Stack',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  const Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _TechChip('Flutter'),
                      _TechChip('Unity'),
                      _TechChip('ARKit'),
                      _TechChip('Firebase'),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Team Roles
                  const Row(
                    children: [
                      Text(
                        'Team Roles',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Spacer(),
                      Text(
                        '2 positions left',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white54,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  const _RoleTile(
                    role: 'Mobile Dev',
                    description: 'Flutter & Dart proficiency',
                    open: true,
                  ),

                  const _RoleTile(
                    role: '3D Designer',
                    description: 'Filled by Alex M.',
                    open: false,
                  ),

                  const _RoleTile(
                    role: 'UX Researcher',
                    description: 'Campus mapping experience',
                    open: true,
                  ),

                  const SizedBox(height: 24),

                  // Preview
                  Container(
                    height: 160,
                    decoration: BoxDecoration(
                      color: const Color(0xFF121212),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'Campus Map Data Preview',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ),
                ],
              ),
            ),

            // CTA
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Interest expressed successfully'),
                      ),
                    );
                  },
                  child: const Text(
                    'Express Interest →',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TechChip extends StatelessWidget {
  final String label;

  const _TechChip(this.label);

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: const Color(0xFF1A1A1A),
      labelStyle: const TextStyle(color: Colors.white70),
    );
  }
}

class _RoleTile extends StatelessWidget {
  final String role;
  final String description;
  final bool open;

  const _RoleTile({
    required this.role,
    required this.description,
    required this.open,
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  role,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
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
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: open
                  ? const Color(0xFF00E5FF).withOpacity(0.15)
                  : Colors.white10,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              open ? 'OPEN' : 'FILLED',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: open ? const Color(0xFF00E5FF) : Colors.white38,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
