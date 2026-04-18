import 'package:flutter/material.dart';
import '../widgets/result_box.dart';

class PlanResultScreen extends StatefulWidget {
  final String subject;
  final String remainingTopics;
  final String topicsPerDay;
  final String sessionsPerDay;
  final String availableMinutes;
  final String statusMessage;
  final String motivationText;

  const PlanResultScreen({
    super.key,
    required this.subject,
    required this.remainingTopics,
    required this.topicsPerDay,
    required this.sessionsPerDay,
    required this.availableMinutes,
    required this.statusMessage,
    required this.motivationText,
  });

  @override
  State<PlanResultScreen> createState() => _PlanResultScreenState();
}

class _PlanResultScreenState extends State<PlanResultScreen> {
  final TextEditingController _day1Controller = TextEditingController();
  final TextEditingController _day2Controller = TextEditingController();
  final TextEditingController _day3Controller = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _day1Controller.dispose();
    _day2Controller.dispose();
    _day3Controller.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _savePlan() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Your custom study plan is ready.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Your Study Plan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF4F46E5),
                          Color(0xFF7C3AED),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.subject,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'This page shows your generated study summary and lets you write your own study session schedule.',
                          style: TextStyle(
                            color: Colors.white,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Generated Plan Summary',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ResultBox(
                          title: 'Remaining Topics',
                          value: widget.remainingTopics,
                          icon: Icons.assignment_outlined,
                        ),
                        const SizedBox(height: 12),
                        ResultBox(
                          title: 'Topics Per Day',
                          value: widget.topicsPerDay,
                          icon: Icons.trending_up_rounded,
                        ),
                        const SizedBox(height: 12),
                        ResultBox(
                          title: 'Sessions Per Day',
                          value: widget.sessionsPerDay,
                          icon: Icons.timelapse_rounded,
                        ),
                        const SizedBox(height: 12),
                        ResultBox(
                          title: 'Available Minutes Per Day',
                          value: widget.availableMinutes,
                          icon: Icons.schedule_rounded,
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF7E8),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            widget.statusMessage,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEFFAF4),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            widget.motivationText,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 18,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Write Your Own Study Session Schedule',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'You can organize your own sessions here based on the generated plan.',
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 16),

                        TextField(
                          controller: _day1Controller,
                          maxLines: 2,
                          decoration: InputDecoration(
                            labelText: 'Day 1 Plan',
                            hintText:
                                'Example: Chapter 1, 5:00 PM - 6:00 PM, revision 15 min',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        TextField(
                          controller: _day2Controller,
                          maxLines: 2,
                          decoration: InputDecoration(
                            labelText: 'Day 2 Plan',
                            hintText:
                                'Example: Chapter 2, solve exercises, review notes',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        TextField(
                          controller: _day3Controller,
                          maxLines: 2,
                          decoration: InputDecoration(
                            labelText: 'Day 3 Plan',
                            hintText:
                                'Example: Chapter 3, summary writing, practice questions',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        TextField(
                          controller: _notesController,
                          maxLines: 4,
                          decoration: InputDecoration(
                            labelText: 'Extra Notes',
                            hintText:
                                'Write reminders, exam tips, or extra session details',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            onPressed: _savePlan,
                            icon: const Icon(Icons.save_alt_rounded),
                            label: const Text('Save Session Plan'),
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}