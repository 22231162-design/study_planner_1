import 'package:flutter/material.dart';
import '../widgets/input_field.dart';
import '../widgets/result_box.dart';
import 'plan_result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _daysLeftController = TextEditingController();
  final TextEditingController _totalTopicsController = TextEditingController();
  final TextEditingController _finishedTopicsController =
      TextEditingController();
  final TextEditingController _hoursPerDayController = TextEditingController();
  final TextEditingController _sessionLengthController =
      TextEditingController(text: '45');

  String subjectTitle = 'Your Subject';
  String remainingTopics = '-';
  String topicsPerDay = '-';
  String sessionsPerDay = '-';
  String estimatedMinutes = '-';
  String statusMessage = 'Fill in the details and press Generate Plan.';
  String motivationText = 'Start small and stay consistent.';

  void _generatePlan() {
    final String subject = _subjectController.text.trim();
    final int daysLeft = int.tryParse(_daysLeftController.text.trim()) ?? 0;
    final int totalTopics = int.tryParse(_totalTopicsController.text.trim()) ?? 0;
    final int finishedTopics =
        int.tryParse(_finishedTopicsController.text.trim()) ?? 0;
    final double hoursPerDay =
        double.tryParse(_hoursPerDayController.text.trim()) ?? 0;
    final int sessionLength =
        int.tryParse(_sessionLengthController.text.trim()) ?? 0;

    if (subject.isEmpty ||
        daysLeft <= 0 ||
        totalTopics <= 0 ||
        finishedTopics < 0 ||
        finishedTopics > totalTopics ||
        hoursPerDay <= 0 ||
        sessionLength <= 0) {
      setState(() {
        subjectTitle = 'Invalid Input';
        remainingTopics = '-';
        topicsPerDay = '-';
        sessionsPerDay = '-';
        estimatedMinutes = '-';
        statusMessage =
            'Please enter valid values. Finished topics must not be greater than total topics.';
        motivationText = 'Check your values and try again.';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid data first.'),
        ),
      );
      return;
    }

    final int remaining = totalTopics - finishedTopics;
    final double perDay = remaining / daysLeft;
    final int minutesAvailable = (hoursPerDay * 60).round();
    final double dailySessions = minutesAvailable / sessionLength;

    String planStatus;
    String motivation;

    if (remaining == 0) {
      planStatus = 'Amazing! You already completed all topics.';
      motivation = 'You can now revise and practice calmly.';
    } else if (perDay <= 1 && dailySessions >= 2) {
      planStatus = 'Your plan looks balanced and realistic.';
      motivation = 'You are in a very good position to finish on time.';
    } else if (perDay <= 2 && dailySessions >= 3) {
      planStatus = 'Your plan is possible, but needs daily commitment.';
      motivation = 'Stay focused and avoid skipping study days.';
    } else {
      planStatus =
          'Your plan is tight. You may need more study hours or shorter sessions.';
      motivation = 'Start today and adjust your schedule early.';
    }

    setState(() {
      subjectTitle = subject;
      remainingTopics = remaining.toString();
      topicsPerDay = perDay.toStringAsFixed(1);
      sessionsPerDay = dailySessions.toStringAsFixed(1);
      estimatedMinutes = minutesAvailable.toString();
      statusMessage = planStatus;
      motivationText = motivation;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PlanResultScreen(
          subject: subject,
          remainingTopics: remaining.toString(),
          topicsPerDay: perDay.toStringAsFixed(1),
          sessionsPerDay: dailySessions.toStringAsFixed(1),
          availableMinutes: minutesAvailable.toString(),
          statusMessage: planStatus,
          motivationText: motivation,
        ),
      ),
    );
  }

  void _resetFields() {
    _subjectController.clear();
    _daysLeftController.clear();
    _totalTopicsController.clear();
    _finishedTopicsController.clear();
    _hoursPerDayController.clear();
    _sessionLengthController.text = '45';

    setState(() {
      subjectTitle = 'Your Subject';
      remainingTopics = '-';
      topicsPerDay = '-';
      sessionsPerDay = '-';
      estimatedMinutes = '-';
      statusMessage = 'Fill in the details and press Generate Plan.';
      motivationText = 'Start small and stay consistent.';
    });
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _daysLeftController.dispose();
    _totalTopicsController.dispose();
    _finishedTopicsController.dispose();
    _hoursPerDayController.dispose();
    _sessionLengthController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isWide = width >= 850;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Study Sprint Planner',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _buildInputCard()),
                        const SizedBox(width: 16),
                        Expanded(child: _buildResultCard()),
                      ],
                    )
                  : Column(
                      children: [
                        _buildHeaderBanner(),
                        const SizedBox(height: 16),
                        _buildInputCard(),
                        const SizedBox(height: 16),
                        _buildResultCard(),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderBanner() {
    return Container(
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
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Plan your study smarter',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Enter your subject details and get a simple daily study plan instantly.',
            style: TextStyle(
              color: Colors.white,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputCard() {
    return Container(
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
            'Enter Study Information',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'This app helps you break your syllabus into manageable daily targets.',
            style: TextStyle(
              color: Colors.grey.shade700,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 18),
          InputField(
            label: 'Subject Name',
            hint: 'Example: Mobile App Development',
            controller: _subjectController,
            keyboardType: TextInputType.text,
            icon: Icons.book_rounded,
          ),
          InputField(
            label: 'Days Left Until Exam',
            hint: 'Example: 12',
            controller: _daysLeftController,
            keyboardType: TextInputType.number,
            icon: Icons.calendar_month_rounded,
          ),
          InputField(
            label: 'Total Topics / Chapters',
            hint: 'Example: 10',
            controller: _totalTopicsController,
            keyboardType: TextInputType.number,
            icon: Icons.menu_book_rounded,
          ),
          InputField(
            label: 'Finished Topics',
            hint: 'Example: 3',
            controller: _finishedTopicsController,
            keyboardType: TextInputType.number,
            icon: Icons.check_circle_outline_rounded,
          ),
          InputField(
            label: 'Study Hours Per Day',
            hint: 'Example: 2.5',
            controller: _hoursPerDayController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            icon: Icons.access_time_rounded,
          ),
          InputField(
            label: 'Session Length (minutes)',
            hint: 'Example: 45',
            controller: _sessionLengthController,
            keyboardType: TextInputType.number,
            icon: Icons.timer_rounded,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _generatePlan,
                  icon: const Icon(Icons.auto_graph_rounded),
                  label: const Text('Generate Plan'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _resetFields,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Reset'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard() {
    return Column(
      children: [
        if (MediaQuery.of(context).size.width >= 850) _buildHeaderBanner(),
        if (MediaQuery.of(context).size.width >= 850) const SizedBox(height: 16),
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
              Text(
                subjectTitle,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Your instant study summary',
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 18),
              ResultBox(
                title: 'Remaining Topics',
                value: remainingTopics,
                icon: Icons.assignment_outlined,
              ),
              const SizedBox(height: 12),
              ResultBox(
                title: 'Topics Per Day',
                value: topicsPerDay,
                icon: Icons.trending_up_rounded,
              ),
              const SizedBox(height: 12),
              ResultBox(
                title: 'Sessions Per Day',
                value: sessionsPerDay,
                icon: Icons.timelapse_rounded,
              ),
              const SizedBox(height: 12),
              ResultBox(
                title: 'Available Minutes Per Day',
                value: estimatedMinutes,
                icon: Icons.schedule_rounded,
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF7E8),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.lightbulb_rounded,
                      color: Colors.orange.shade800,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        statusMessage,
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
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFFAF4),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.favorite_rounded,
                      color: Colors.green.shade700,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        motivationText,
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
            ],
          ),
        ),
      ],
    );
  }
}