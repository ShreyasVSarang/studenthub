import 'package:flutter/material.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;
  bool _showFieldFeed = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top Tabs
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF121212),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    _TopTab(
                      label: 'Field Feed',
                      active: _showFieldFeed,
                      onTap: () => setState(() => _showFieldFeed = true),
                    ),
                    _TopTab(
                      label: 'Opportunities',
                      active: !_showFieldFeed,
                      onTap: () => setState(() => _showFieldFeed = false),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Feed
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  _PostCard(
                    username: '@alex_coder',
                    subtitle: 'Computer Science · Year 2',
                    time: '20m ago',
                    content:
                        'Finally figured out the recursion issue in the Python assignment. '
                        'The base case was off by one. Check this out:',
                    code: '''
def factorial(n):
    # base case fixed
    if n == 0:
        return 1
    return n * factorial(n-1)

print(factorial(5))
''',
                    likes: 24,
                    comments: 5,
                  ),
                  _PostCard(
                    username: '@design_sarah',
                    subtitle: 'UX Design · Year 3',
                    time: '1h ago',
                    content: 'Found this amazing library for UI components. '
                        'It matches our project perfectly. The neo-brutalism style '
                        'is exactly what we need for the hackathon!',
                    likes: 12,
                    comments: 2,
                  ),
                  _PostCard(
                    username: '@jd_dev',
                    subtitle: 'Engineering',
                    time: '3h ago',
                    content: 'Anyone want to study for the Algo exam later? '
                        'I’ll be at the library around 6 PM.',
                    likes: 8,
                    comments: 3,
                  ),
                  SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF00E5FF),
        foregroundColor: Colors.black,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: const Color(0xFF000000),
        selectedItemColor: const Color(0xFF00E5FF),
        unselectedItemColor: Colors.white38,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Alerts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _TopTab extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _TopTab({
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
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? const Color(0xFF00E5FF) : Colors.transparent,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: active ? Colors.black : Colors.white54,
            ),
          ),
        ),
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  final String username;
  final String subtitle;
  final String time;
  final String content;
  final String? code;
  final int likes;
  final int comments;

  const _PostCard({
    required this.username,
    required this.subtitle,
    required this.time,
    required this.content,
    this.code,
    required this.likes,
    required this.comments,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                const CircleAvatar(
                  radius: 16,
                  backgroundColor: Color(0xFF2C2C2C),
                  child: Icon(Icons.person, size: 16),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        username,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.white54,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.white38,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Content
            Text(
              content,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),

            if (code != null) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  code!,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                    color: Color(0xFF00E5FF),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 12),

            // Actions
            Row(
              children: [
                Icon(Icons.arrow_upward, size: 18, color: Colors.white54),
                const SizedBox(width: 4),
                Text(
                  likes.toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white54,
                  ),
                ),
                const SizedBox(width: 16),
                Icon(Icons.chat_bubble_outline,
                    size: 16, color: Colors.white54),
                const SizedBox(width: 4),
                Text(
                  comments.toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white54,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.bookmark_border,
                    size: 18, color: Colors.white54),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
