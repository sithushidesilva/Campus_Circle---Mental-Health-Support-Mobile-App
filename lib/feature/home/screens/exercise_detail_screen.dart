import 'package:flutter/material.dart';

class ExerciseDetailScreen extends StatelessWidget {
  final String title;
  final String description;
  final String duration;
  final IconData icon;

  const ExerciseDetailScreen({
    super.key,
    required this.title,
    required this.description,
    required this.duration,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              _buildHeroImage(),
              _buildContent(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            padding: EdgeInsets.zero,
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildHeroImage() {
    return Container(
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.green[50]!,
            Colors.green[100]!,
          ],
        ),
      ),
      child: Stack(
        children: [
          // Background decorative elements
          Positioned(
            top: 20,
            left: 20,
            child: _buildLeafDecoration(),
          ),
          Positioned(
            top: 10,
            right: 30,
            child: _buildLeafDecoration(),
          ),
          Positioned(
            bottom: 20,
            left: 10,
            child: _buildPlantDecoration(),
          ),
          Positioned(
            bottom: 20,
            right: 20,
            child: _buildHeartDecoration(),
          ),
          Positioned(
            bottom: 30,
            right: 80,
            child: _buildBookDecoration(),
          ),
          Positioned(
            bottom: 40,
            left: 80,
            child: _buildCupDecoration(),
          ),
          
          // Main character
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 140,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(60),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Girl illustration
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.pink[100],
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.pink,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Stress Management',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[700],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeafDecoration() {
    return Container(
      width: 40,
      height: 30,
      decoration: BoxDecoration(
        color: Colors.green[200],
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(20),
          bottomLeft: Radius.circular(20),
        ),
      ),
    );
  }

  Widget _buildPlantDecoration() {
    return Container(
      width: 30,
      height: 50,
      child: Column(
        children: [
          Container(
            width: 20,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.green[300],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
          ),
          Container(
            width: 30,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.brown[300],
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeartDecoration() {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: Colors.yellow[300],
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.favorite,
        color: Colors.orange,
        size: 20,
      ),
    );
  }

  Widget _buildBookDecoration() {
    return Container(
      width: 25,
      height: 20,
      decoration: BoxDecoration(
        color: Colors.blue[200],
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildCupDecoration() {
    return Container(
      width: 20,
      height: 25,
      decoration: BoxDecoration(
        color: Colors.orange[300],
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(10),
          bottomRight: Radius.circular(10),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAuthorInfo(),
          const SizedBox(height: 24),
          _buildArticleContent(),
        ],
      ),
    );
  }

  Widget _buildAuthorInfo() {
    return Row(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.green,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.person,
            color: Colors.white,
            size: 30,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'MoonWhisper',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 2),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Follow',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildArticleContent() {
    final content = _getDetailedContent();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...content.map((paragraph) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Text(
            paragraph,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              height: 1.6,
            ),
            textAlign: TextAlign.justify,
          ),
        )).toList(),
        const SizedBox(height: 32),
        _buildActionButton(),
      ],
    );
  }

  List<String> _getDetailedContent() {
    switch (title) {
      case 'Box Breathing (4-4-4-4)':
        return [
          'In today\'s fast-paced world, stress has become a common companion in our lives. However, managing stress is crucial for our mental and physical well-being. This article provides practical tips and techniques to help you reduce and relieve stress, allowing you to live a happier and healthier life.',
          'Box breathing, also known as square breathing or tactical breathing, is a powerful technique used by Navy SEALs, athletes, and meditation practitioners to quickly calm the nervous system and improve focus.',
          'The technique involves breathing in a specific pattern: inhale for 4 counts, hold for 4 counts, exhale for 4 counts, and hold empty for 4 counts. This creates a "box" pattern, hence the name.',
          'Regular practice of box breathing can help regulate your autonomic nervous system, reduce cortisol levels, and improve your ability to handle stressful situations with greater clarity and composure.',
        ];
      case 'Brain Dump → Prioritize':
        return [
          'In today\'s fast-paced world, stress has become a common companion in our lives. However, managing stress is crucial for our mental and physical well-being. This article provides practical tips and techniques to help you reduce and relieve stress, allowing you to live a happier and healthier life.',
          'The brain dump technique is a simple yet effective method for clearing mental clutter and organizing your thoughts. When your mind feels overwhelmed with tasks, ideas, and worries, this exercise helps create mental space and clarity.',
          'Start by writing down everything that\'s on your mind without filtering or organizing. Then, review your list and identify the top 3 most important or urgent items. This process helps you distinguish between what feels urgent and what\'s actually important.',
          'This technique is particularly effective for students dealing with multiple assignments, deadlines, and life responsibilities. It transforms overwhelming mental chaos into manageable, actionable steps.',
        ];
      default:
        return [
          'In today\'s fast-paced world, stress has become a common companion in our lives. However, managing stress is crucial for our mental and physical well-being. This article provides practical tips and techniques to help you reduce and relieve stress, allowing you to live a happier and healthier life.',
          'This exercise is designed specifically for university students who need quick, evidence-based techniques that fit into busy schedules. The goal is to provide immediate relief while building long-term resilience.',
          'Regular practice of stress management techniques can significantly improve your academic performance, sleep quality, and overall well-being. The key is consistency and finding techniques that work for your lifestyle.',
          'Remember, managing stress is not about eliminating it completely, but learning to respond to it in healthier ways. This exercise is one tool in your wellness toolkit.',
        ];
    }
  }

  Widget _buildActionButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Handle start exercise action
          _showStartExerciseDialog();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Text(
          'Start $duration Exercise',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _showStartExerciseDialog() {
    // This would typically start a guided exercise or timer
    // For now, we'll show a simple dialog
  }
}