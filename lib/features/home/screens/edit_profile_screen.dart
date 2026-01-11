import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../onboarding/provider/onboarding_provider.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _skillController;
  late TextEditingController _proofController;

  String? _selectedField;
  late List<String> _skills;

  static const List<String> fields = [
    'Computer Science',
    'Data & AI',
    'Design',
    'Marketing & Growth',
    'Business & Strategy',
    'Finance & Accounting',
    'Product Management',
    'Cybersecurity',
    'Electronics & Hardware',
    'Mechanical / Civil',
    'Content & Media',
    'Research & Academia',
  ];

  @override
  void initState() {
    super.initState();
    final state = ref.read(onboardingProvider);

    _nameController = TextEditingController(text: state.fullName ?? '');
    _proofController = TextEditingController(text: state.proof ?? '');
    _skillController = TextEditingController();

    _selectedField = state.field;
    _skills = List.from(state.skills ?? []);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _skillController.dispose();
    _proofController.dispose();
    super.dispose();
  }

  void _addSkill(String value) {
    final skill = value.trim();
    if (skill.isEmpty || _skills.contains(skill)) return;

    setState(() {
      _skills.add(skill);
      _skillController.clear();
    });
  }

  void _save() {
    ref.read(onboardingProvider.notifier).updateProfile(
          fullName: _nameController.text.trim(),
          field: _selectedField!,
          skills: _skills,
          proof: _proofController.text.trim(),
        );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final canSave = _nameController.text.isNotEmpty && _selectedField != null;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  const Text(
                    'Edit Profile',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: canSave ? _save : null,
                    child: const Text(
                      'Save',
                      style: TextStyle(color: Color(0xFF00E5FF)),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Name
              const Text(
                'Full Name',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              _InputField(
                controller: _nameController,
                hint: 'Your name',
                onChanged: (_) => setState(() {}),
              ),

              const SizedBox(height: 24),

              // Field
              const Text(
                'Primary Field',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: fields.map((field) {
                  final selected = field == _selectedField;

                  return GestureDetector(
                    onTap: () {
                      setState(() => _selectedField = field);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFF00E5FF).withOpacity(0.15)
                            : const Color(0xFF1A1A1A),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: selected
                              ? const Color(0xFF00E5FF)
                              : Colors.transparent,
                        ),
                      ),
                      child: Text(
                        field,
                        style: TextStyle(
                          fontSize: 12,
                          color: selected
                              ? const Color(0xFF00E5FF)
                              : Colors.white54,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 24),

              // Skills
              const Text(
                'Skills',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              Wrap(
                spacing: 8,
                children: _skills
                    .map(
                      (skill) => Chip(
                        label: Text(skill),
                        onDeleted: () {
                          setState(() => _skills.remove(skill));
                        },
                      ),
                    )
                    .toList(),
              ),

              const SizedBox(height: 8),

              TextField(
                controller: _skillController,
                onSubmitted: _addSkill,
                decoration: const InputDecoration(
                  hintText: 'Add a skill and press enter',
                ),
              ),

              const SizedBox(height: 24),

              // Proof
              const Text(
                'Portfolio / Proof (optional)',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              _InputField(
                controller: _proofController,
                hint: 'GitHub / Portfolio / LinkedIn',
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: canSave ? _save : null,
                  child: const Text(
                    'Save Changes',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String>? onChanged;

  const _InputField({
    required this.controller,
    required this.hint,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(24),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white38),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        ),
      ),
    );
  }
}
