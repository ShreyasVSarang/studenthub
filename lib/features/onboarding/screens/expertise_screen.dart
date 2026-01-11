import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ExpertiseScreen extends ConsumerStatefulWidget {
  const ExpertiseScreen({super.key});

  @override
  ConsumerState<ExpertiseScreen> createState() => _ExpertiseScreenState();
}

class _ExpertiseScreenState extends ConsumerState<ExpertiseScreen> {
  String _selectedField = 'Computer Science';
  final List<String> _skills = ['Flutter', 'Python', 'UI Design'];
  final TextEditingController _skillController = TextEditingController();

  void _addSkill(String value) {
    final skill = value.trim();
    if (skill.isEmpty) return;

    if (!_skills.contains(skill)) {
      setState(() => _skills.add(skill));
    }
    _skillController.clear();
  }

  void _removeSkill(String skill) {
    setState(() => _skills.remove(skill));
  }

  void _finishOnboarding() {
    // Final onboarding step → go to home
    context.go('/home');
  }

  @override
  void dispose() {
    _skillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const Spacer(),
                  const Text(
                    'Step 2 of 2',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white54,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Progress bar (100%)
              Container(
                height: 3,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF00E5FF),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              const SizedBox(height: 32),

              // Title
              RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    TextSpan(text: 'Define your '),
                    TextSpan(
                      text: 'Expertise',
                      style: TextStyle(color: Color(0xFF00E5FF)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Field section
              Row(
                children: const [
                  Icon(Icons.school, color: Color(0xFF00E5FF), size: 18),
                  SizedBox(width: 8),
                  Text(
                    'The Field',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Field cards
              Row(
                children: [
                  _FieldCard(
                    title: 'Computer\nScience',
                    icon: Icons.computer,
                    selected: _selectedField == 'Computer Science',
                    onTap: () =>
                        setState(() => _selectedField = 'Computer Science'),
                  ),
                  const SizedBox(width: 12),
                  _FieldCard(
                    title: 'Design',
                    icon: Icons.palette_outlined,
                    selected: _selectedField == 'Design',
                    onTap: () => setState(() => _selectedField = 'Design'),
                  ),
                  const SizedBox(width: 12),
                  _FieldCard(
                    title: 'Marketing',
                    icon: Icons.trending_up,
                    selected: _selectedField == 'Marketing',
                    onTap: () => setState(() => _selectedField = 'Marketing'),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Skills section
              Row(
                children: const [
                  Icon(Icons.flash_on, color: Color(0xFF00E5FF), size: 18),
                  SizedBox(width: 8),
                  Text(
                    'What are your skills?',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Skill chips
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _skills
                    .map(
                      (skill) => Chip(
                        label: Text(skill),
                        backgroundColor: const Color(0xFF2C2C2C),
                        labelStyle: const TextStyle(
                          color: Color(0xFF00E5FF),
                          fontSize: 12,
                        ),
                        deleteIcon: const Icon(
                          Icons.close,
                          size: 16,
                          color: Color(0xFF00E5FF),
                        ),
                        onDeleted: () => _removeSkill(skill),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    )
                    .toList(),
              ),

              const SizedBox(height: 16),

              // Add skill field
              TextField(
                controller: _skillController,
                onSubmitted: _addSkill,
                decoration: const InputDecoration(
                  hintText: 'Type to add skills...',
                  prefixIcon: Icon(Icons.search),
                ),
              ),

              const SizedBox(height: 28),

              // Proof section
              Row(
                children: const [
                  Icon(Icons.link, color: Color(0xFF00E5FF), size: 18),
                  SizedBox(width: 8),
                  Text(
                    'The Proof',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              TextField(
                decoration: const InputDecoration(
                  hintText: 'GitHub / Portfolio Link (Optional)',
                  prefixIcon: Icon(Icons.public),
                ),
              ),

              const SizedBox(height: 40),

              // Enter Hub button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _finishOnboarding,
                  child: const Text('Enter the Hub →'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _FieldCard({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 110,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF1A2E2E) : const Color(0xFF121212),
            borderRadius: BorderRadius.circular(24),
            border: selected
                ? Border.all(color: const Color(0xFF00E5FF), width: 1)
                : null,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: selected ? const Color(0xFF00E5FF) : Colors.white54,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: selected ? const Color(0xFF00E5FF) : Colors.white70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
