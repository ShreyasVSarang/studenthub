import 'package:flutter/material.dart';

enum OpportunitySort { recommended, newest }

class OpportunitiesScreen extends StatefulWidget {
  const OpportunitiesScreen({super.key});

  @override
  State<OpportunitiesScreen> createState() => _OpportunitiesScreenState();
}

class _OpportunitiesScreenState extends State<OpportunitiesScreen> {
  OpportunitySort _sort = OpportunitySort.recommended;
  final Set<String> _filters = {'All'};

  static const List<String> filters = [
    'All',
    'Python',
    'UI/UX',
    'Marketing',
    'Backend',
    'Data',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 12),

          // Header
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(Icons.menu),
                Spacer(),
                Text(
                  'Opportunities',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                Icon(Icons.notifications_none),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Sort toggle
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                _SortButton(
                  label: 'Recommended',
                  active: _sort == OpportunitySort.recommended,
                  onTap: () {
                    setState(() {
                      _sort = OpportunitySort.recommended;
                    });
                  },
                ),
                _SortButton(
                  label: 'Newest',
                  active: _sort == OpportunitySort.newest,
                  onTap: () {
                    setState(() {
                      _sort = OpportunitySort.newest;
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: filters.map((f) {
                final selected = _filters.contains(f);

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(f),
                    selected: selected,
                    selectedColor: const Color(0xFF00E5FF).withOpacity(0.15),
                    backgroundColor: const Color(0xFF1A1A1A),
                    labelStyle: TextStyle(
                      color:
                          selected ? const Color(0xFF00E5FF) : Colors.white54,
                    ),
                    onSelected: (_) {
                      setState(() {
                        if (f == 'All') {
                          _filters
                            ..clear()
                            ..add('All');
                        } else {
                          _filters.remove('All');
                          _filters.contains(f)
                              ? _filters.remove(f)
                              : _filters.add(f);
                        }
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 12),

          // Opportunities list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: const [
                OpportunityCard(
                  title: 'AI Resume Builder',
                  description:
                      'Building a tool to help students automate job applications.',
                  duration: '4 Weeks',
                  complexity: 'Intermediate',
                  tech: ['Firebase', 'Node.js'],
                  role: 'Backend Dev',
                ),
                OpportunityCard(
                  title: 'Campus Event Map',
                  description:
                      'Real-time interactive map for university events.',
                  duration: '8 Weeks',
                  complexity: 'Advanced',
                  tech: ['React Native', 'Figma'],
                  role: 'UI/UX Designer',
                ),
                OpportunityCard(
                  title: 'EcoTrack',
                  description:
                      'Analyzing campus waste data for sustainability.',
                  duration: '3 Weeks',
                  complexity: 'Beginner',
                  tech: ['Python'],
                  role: 'Data Analyst',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SortButton extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _SortButton({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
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

class OpportunityCard extends StatelessWidget {
  final String title;
  final String description;
  final String duration;
  final String complexity;
  final List<String> tech;
  final String role;

  const OpportunityCard({
    super.key,
    required this.title,
    required this.description,
    required this.duration,
    required this.complexity,
    required this.tech,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF00E5FF).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'NEED: $role',
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF00E5FF),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _MetaItem(Icons.schedule, duration),
              const SizedBox(width: 12),
              _MetaItem(Icons.bar_chart, complexity),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: tech
                .map(
                  (t) => Chip(
                    label: Text(t),
                    backgroundColor: const Color(0xFF1A1A1A),
                    labelStyle: const TextStyle(color: Colors.white54),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () {},
              child: const Text(
                'APPLY TO TEAM',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetaItem(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: const Color(0xFF00E5FF)),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.white54,
          ),
        ),
      ],
    );
  }
}
