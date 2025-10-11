import 'package:flutter/material.dart';
import 'exercise_detail_screen.dart';

class AllExercisesScreen extends StatelessWidget {
  const AllExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 24),
              _buildDescription(),
              const SizedBox(height: 24),
              _buildFilterTags(),
              const SizedBox(height: 24),
              _buildSectionTitle(),
              const SizedBox(height: 16),
              _buildAllExercises(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          padding: EdgeInsets.zero,
        ),
        const Expanded(
          child: Text(
            'Self Care Library',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(width: 40), // Balance the back button
      ],
    );
  }

  Widget _buildDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recommended for University students.',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Quick, evidence- informed exercises tailored for busy schedules.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildFilterTags() {
    final tags = [
      'Under 5 min',
      'Sleep',
      'Study stress',
      'Social anxiety',
      'Mood boost',
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: tags.map((tag) => _buildFilterTag(tag)).toList(),
    );
  }

  Widget _buildFilterTag(String tag) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Text(
        tag,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[700],
        ),
      ),
    );
  }

  Widget _buildSectionTitle() {
    return const Text(
      'Recommended Exercises for you',
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    );
  }

  Widget _buildAllExercises(BuildContext context) {
    final exercises = [
      {
        'icon': Icons.air,
        'title': 'Box Breathing (4-4-4-4)',
        'description': 'Regulate stress before class or exams. Inhale 4s, hold 4s, exhale 4s, hold 4s. X 4 rounds.',
        'duration': '3-4 min',
        'color': Colors.green[50],
        'borderColor': Colors.green[200],
      },
      {
        'icon': Icons.edit,
        'title': 'Brain Dump → Prioritize',
        'description': 'List everything on your mind, then mark top 3. Reduces overwhelm and creates focus.',
        'duration': '5 min',
        'color': Colors.blue[50],
        'borderColor': Colors.blue[200],
      },
      {
        'icon': Icons.music_note,
        'title': 'Lo-Fi Reset Walk',
        'description': 'Put on a calm track and walk one campus block. Notice 5 sights, 4 sounds, 3 sensations.',
        'duration': '6-8 min',
        'color': Colors.purple[50],
        'borderColor': Colors.purple[200],
      },
      {
        'icon': Icons.bedtime,
        'title': 'Sleep Wind-Down Stack',
        'description': 'Dim lights, 2 min stretch, 4-7-8 breath X 4, write tomorrow\'s first task. Phones outside reach.',
        'duration': '7-10 min',
        'color': Colors.indigo[50],
        'borderColor': Colors.indigo[200],
      },
      {
        'icon': Icons.favorite,
        'title': '2-Minute Gratitude Scan',
        'description': 'Name 3 small wins or comforts from today. Mentally thank those involved.',
        'duration': '6-8 min',
        'color': Colors.pink[50],
        'borderColor': Colors.pink[200],
      },
      {
        'icon': Icons.people,
        'title': 'Social Warm-Up',
        'description': 'Before meeting people, rehearse a friendly opener + one question. Aim for 60-second chats.',
        'duration': '4 min',
        'color': Colors.orange[50],
        'borderColor': Colors.orange[200],
      },
      {
        'icon': Icons.local_cafe,
        'title': 'Energy Snack + Water',
        'description': 'Pair protein with fiber (e.g.: yogurt + fruit) and a full glass of water to stabilize energy.',
        'duration': '3 min',
        'color': Colors.brown[50],
        'borderColor': Colors.brown[200],
      },
      {
        'icon': Icons.accessibility_new,
        'title': 'Desk Un-kink',
        'description': 'Neck circles, shoulder rolls, wrist flex/extend, 10 sit-to-stands. Posture reset between study blocks.',
        'duration': '5 min',
        'color': Colors.teal[50],
        'borderColor': Colors.teal[200],
      },
    ];

    return Column(
      children: exercises
          .map((exercise) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _buildExerciseCard(
                  context,
                  icon: exercise['icon'] as IconData,
                  title: exercise['title'] as String,
                  description: exercise['description'] as String,
                  duration: exercise['duration'] as String,
                  backgroundColor: exercise['color'] as Color?,
                  borderColor: exercise['borderColor'] as Color?,
                ),
              ))
          .toList(),
    );
  }

  Widget _buildExerciseCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required String duration,
    Color? backgroundColor,
    Color? borderColor,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ExerciseDetailScreen(
              title: title,
              description: description,
              duration: duration,
              icon: icon,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.green[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: borderColor ?? Colors.green[200]!,
            width: 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: Colors.grey[700],
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                duration,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}