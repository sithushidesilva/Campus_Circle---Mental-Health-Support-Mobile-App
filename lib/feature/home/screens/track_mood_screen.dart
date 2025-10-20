import 'package:flutter/material.dart';

class TrackMoodScreen extends StatefulWidget {
  const TrackMoodScreen({super.key});

  @override
  State<TrackMoodScreen> createState() => _TrackMoodScreenState();
}

class _TrackMoodScreenState extends State<TrackMoodScreen> {
  String _selectedMood = '';
  double _moodStrength = 0.4; // 40% strength
  String _selectedTimeframe = 'Weekly';
  final TextEditingController _moodDescriptionController = TextEditingController();

  // Mock mood data for the chart
  final List<MoodData> _weeklyMoodData = [
    MoodData('Mon', 0.7, '😊'),
    MoodData('Tue', 0.9, '😊'),
    MoodData('Wed', 0.95, '😊'),
    MoodData('Thu', 0.3, '😔'),
    MoodData('Fri', 0.2, '😰'),
    MoodData('Sat', 0.85, '😊'),
    MoodData('Sun', 0.6, '😊'),
  ];

  @override
  void dispose() {
    _moodDescriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF2C3E50)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Track My Mood',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2C3E50),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // How Are You Feeling Today section
            _buildMoodSelection(),
            
            const SizedBox(height: 24),
            
            // Mood Strength section
            _buildMoodStrength(),
            
            const SizedBox(height: 24),
            
            // AI Mood Checker section
            _buildAIMoodChecker(),
            
            const SizedBox(height: 24),
            
            // AI Suggestion Tips
            _buildAISuggestionTips(),
            
            const SizedBox(height: 24),
            
            // Save Mood button
            _buildSaveMoodButton(),
            
            const SizedBox(height: 32),
            
            // Mood Chart section
            _buildMoodChart(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildMoodSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'How Are You Feeling Today ?',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2C3E50),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildMoodOption('😊', 'Fantastic', 'fantastic'),
            _buildMoodOption('😌', 'Calm', 'calm'),
            _buildMoodOption('😰', 'Stressed', 'stressed'),
            _buildMoodOption('😢', 'Lonely', 'lonely'),
          ],
        ),
      ],
    );
  }

  Widget _buildMoodOption(String emoji, String label, String value) {
    final isSelected = _selectedMood == value;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMood = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2ECC71).withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isSelected ? Border.all(color: const Color(0xFF2ECC71), width: 2) : null,
        ),
        child: Column(
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isSelected ? const Color(0xFF2ECC71) : const Color(0xFF7F8C8D),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodStrength() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'How Strong Is Your Mood?',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 16),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: const Color(0xFF2ECC71),
              inactiveTrackColor: const Color(0xFF82E5AA).withOpacity(0.3),
              thumbColor: const Color(0xFF2ECC71),
              overlayColor: const Color(0xFF2ECC71).withOpacity(0.2),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
              trackHeight: 8,
            ),
            child: Slider(
              value: _moodStrength,
              min: 0.0,
              max: 1.0,
              onChanged: (value) {
                setState(() {
                  _moodStrength = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIMoodChecker() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'AI Mood Checker',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _moodDescriptionController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Describe what\'s on your mind',
              hintStyle: TextStyle(
                color: Color(0xFF7F8C8D),
                fontSize: 14,
              ),
              border: InputBorder.none,
            ),
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.psychology,
                  color: Color(0xFF7F8C8D),
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'AI will analyze your text and provide insights',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF7F8C8D),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                Text(
                  '😐',
                  style: TextStyle(fontSize: 20),
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Detected Mood',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2C3E50),
                      ),
                    ),
                    Text(
                      'Neutral',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2C3E50),
                      ),
                    ),
                    Text(
                      'Signals: Balance tone, Moderate energy',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF7F8C8D),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAISuggestionTips() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF2ECC71).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2ECC71).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'AI Suggestion Tips',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF2ECC71),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'It looks like you\'re stressed, would you like some relaxation tips?',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF2C3E50),
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveMoodButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Handle save mood
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Mood saved successfully!'),
              backgroundColor: Color(0xFF2ECC71),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2ECC71),
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Save Mood',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildMoodChart() {
    return Column(
      children: [
        // Timeframe selector
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFF2ECC71).withOpacity(0.1),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              _buildTimeframeOption('Weekly'),
              _buildTimeframeOption('Monthly'),
              _buildTimeframeOption('Annual'),
            ],
          ),
        ),
        
        const SizedBox(height: 24),
        
        // Date range
        const Text(
          'April 21-27',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2C3E50),
          ),
        ),
        
        const SizedBox(height: 24),
        
        // Chart
        Container(
          height: 200,
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: _weeklyMoodData.map((data) => _buildChartBar(data)).toList(),
          ),
        ),
        
        // Navigation arrows
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: () {},
              icon: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.chevron_left,
                  color: Color(0xFF7F8C8D),
                ),
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF7F8C8D),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeframeOption(String timeframe) {
    final isSelected = _selectedTimeframe == timeframe;
    
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTimeframe = timeframe;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF2ECC71) : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            timeframe,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : const Color(0xFF2ECC71),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChartBar(MoodData data) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Emoji on top of bar
        Text(
          data.emoji,
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 4),
        // Bar
        Container(
          width: 20,
          height: data.value * 120, // Max height 120
          decoration: BoxDecoration(
            color: _getBarColor(data.value),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(height: 8),
        // Day label
        Text(
          data.day,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF7F8C8D),
          ),
        ),
      ],
    );
  }

  Color _getBarColor(double value) {
    if (value > 0.7) return const Color(0xFF2ECC71); // Green for good moods
    if (value > 0.4) return const Color(0xFFFFD93D); // Yellow for neutral
    if (value > 0.2) return const Color(0xFFFF6B35); // Orange for low
    return const Color(0xFFE74C3C); // Red for very low
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Home', false),
          _buildNavItem(Icons.people, 'Community', false),
          _buildNavItem(Icons.self_improvement, 'Self Care', true),
          _buildNavItem(Icons.settings, 'Settings', false),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF2ECC71).withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? const Color(0xFF2ECC71) : const Color(0xFF7F8C8D),
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isActive ? const Color(0xFF2ECC71) : const Color(0xFF7F8C8D),
            ),
          ),
        ],
      ),
    );
  }
}

class MoodData {
  final String day;
  final double value;
  final String emoji;

  MoodData(this.day, this.value, this.emoji);
}