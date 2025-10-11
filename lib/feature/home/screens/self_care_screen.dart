import 'package:flutter/material.dart';
import 'all_exercises_screen.dart';
import 'exercise_detail_screen.dart';

class SelfCareScreen extends StatefulWidget {
  const SelfCareScreen({super.key});

  @override
  State<SelfCareScreen> createState() => _SelfCareScreenState();
}

class _SelfCareScreenState extends State<SelfCareScreen> {
  final List<String> _selectedFilters = [];

  final List<Map<String, dynamic>> _filterOptions = [
    {'label': 'Under 5 min', 'value': 'under_5_min'},
    {'label': 'Sleep', 'value': 'sleep'},
    {'label': 'Study stress', 'value': 'study_stress'},
    {'label': 'Social anxiety', 'value': 'social_anxiety'},
    {'label': 'Mood boost', 'value': 'mood_boost'},
  ];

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
              _buildHeader(),
              const SizedBox(height: 24),
              _buildDescription(),
              const SizedBox(height: 24),
              _buildFilters(),
              const SizedBox(height: 24),
              _buildRecommendedExercises(),
              const SizedBox(height: 24),
              _buildRecommendedArticles(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          padding: EdgeInsets.zero,
        ),
        const SizedBox(width: 8),
        const Text(
          'Self Care Library',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recommended for University students.',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Quick, evidence- informed exercises tailored for busy schedules.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildFilters() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _filterOptions.map((filter) {
        final isSelected = _selectedFilters.contains(filter['value']);
        return GestureDetector(
          onTap: () {
            setState(() {
              if (isSelected) {
                _selectedFilters.remove(filter['value']);
              } else {
                _selectedFilters.add(filter['value']);
              }
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue[100] : Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.grey[300]!,
              ),
            ),
            child: Text(
              filter['label'],
              style: TextStyle(
                color: isSelected ? Colors.blue : Colors.grey[700],
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildRecommendedExercises() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recommended Exercises for you',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        _buildExerciseCard(
          icon: Icons.air,
          title: 'Box Breathing (4-4-4-4)',
          description: 'Regulate stress before class or exams. Inhale 4s, hold 4s, exhale 4s, hold 4s. X 4 rounds.',
          duration: '3-4 min',
          color: Colors.blue[50]!,
          iconColor: Colors.blue,
        ),
        const SizedBox(height: 12),
        _buildExerciseCard(
          icon: Icons.psychology_outlined,
          title: 'Brain Dump → Prioritize',
          description: 'List everything on your mind, then mark top 3. Reduces overwhelm and creates focus.',
          duration: '5 min',
          color: Colors.green[50]!,
          iconColor: Colors.green,
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AllExercisesScreen(),
                ),
              );
            },
            child: const Text(
              'Find more',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExerciseCard({
    required IconData icon,
    required String title,
    required String description,
    required String duration,
    required Color color,
    required Color? iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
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
              color: iconColor,
              size: 20,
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
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[700],
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              duration,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedArticles() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recommended Articles for you',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildArticleCard(
                imagePath: 'assets/images/stress_management.jpg',
                title: 'Stress Management: How to Reduce and Relieve Stress',
                fallbackColor: Colors.blue[100]!,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildArticleCard(
                imagePath: 'assets/images/meditation.jpg',
                title: 'Meditation For Stress Relief',
                fallbackColor: Colors.green[100]!,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildArticleCard({
    required String imagePath,
    required String title,
    required Color fallbackColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              color: fallbackColor,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: const Icon(
              Icons.article_outlined,
              size: 40,
              color: Colors.white,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.black,
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

}