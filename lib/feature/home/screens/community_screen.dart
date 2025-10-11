import 'package:flutter/material.dart';
import 'create_post_screen.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _selectedTags = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildTabContent(), // All
                  _buildTabContent(), // Trending
                  _buildTabContent(), // New
                  _buildTabContent(), // Explore
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildPostCreationSection(),
          const SizedBox(height: 16),
          _buildPostsList(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.black),
          ),
          const Expanded(
            child: Text(
              'Community',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Row(
            children: [
              _buildUserAvatar(Colors.green),
              const SizedBox(width: 8),
              _buildUserAvatar(Colors.blue),
              const SizedBox(width: 8),
              _buildUserAvatar(Colors.orange),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUserAvatar(Color color) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: const Icon(
        Icons.person,
        color: Colors.white,
        size: 16,
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      color: Colors.white,
      child: TabBar(
        controller: _tabController,
        labelColor: Colors.black,
        unselectedLabelColor: Colors.grey,
        indicatorColor: Colors.grey[300],
        indicatorWeight: 1,
        labelStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.normal,
        ),
        tabs: const [
          Tab(text: 'All'),
          Tab(text: 'Trending'),
          Tab(text: 'New'),
          Tab(text: 'Explore'),
        ],
      ),
    );
  }

  Widget _buildPostCreationSection() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.orange,
                child: const Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Share how you\'re feeling or ask a question.....',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildTagChip('😊 Mood', false),
              const SizedBox(width: 8),
              _buildTagChip('📚 Study', false),
              const SizedBox(width: 8),
              _buildTagChip('😴 Sleep', false),
              const SizedBox(width: 16),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CreatePostScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    ),
                    child: const Text('Post'),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTagChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue[100] : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected ? Colors.blue : Colors.grey[300]!,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.blue : Colors.grey[600],
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildPostsList() {
    return Column(
      children: [
        _buildPost(
          username: 'Anonymous',
          timeAgo: '10m ago',
          category: 'Study tips',
          content: 'Anyone else feeling overwhelmed balancing labs and part-time work? What helps you stay on track?',
          likes: 24,
          comments: 10,
          isBookmarked: false,
          avatarColor: Colors.teal,
        ),
        _buildPost(
          username: 'Anonymous',
          timeAgo: '10m ago',
          category: 'Study tips',
          content: 'Sharing a 3 minute breathing video that helped me when I was nervous before a presentation.',
          likes: 59,
          comments: 31,
          isBookmarked: false,
          avatarColor: Colors.red,
          hasImage: true,
        ),
        _buildPost(
          username: 'Anonymous',
          timeAgo: '10m ago',
          category: 'Study tips',
          content: 'Struggling to sleep after late study sessions. I\'ll share a routine founded by myself.',
          likes: 154,
          comments: 41,
          isBookmarked: false,
          avatarColor: Colors.blue,
          bulletPoints: [
            'Finish Studying with a Cool-Down (5-10 min).',
            'Reduce Screen Light.',
            'Read a light book, journal, or listen to calm music for 10-15 min.',
            'Keep your room dark, dry, quiet, and slightly cool.',
            'Herbal tea (chamomile, lavender) or warm milk to help relax your body.',
            'Do a light stretch, deep breathing, or short meditation to signal your brain that work is over.',
          ],
          additionalText: 'Hope this would help you ...',
        ),
      ],
    );
  }

  Widget _buildPost({
    required String username,
    required String timeAgo,
    required String category,
    required String content,
    required int likes,
    required int comments,
    required bool isBookmarked,
    required Color avatarColor,
    bool hasImage = false,
    List<String>? bulletPoints,
    String? additionalText,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: avatarColor,
                child: const Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                username,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                timeAgo,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                category,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
          if (bulletPoints != null) ...[
            const SizedBox(height: 8),
            ...bulletPoints.map((point) => Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('• ', style: TextStyle(fontSize: 14)),
                  Expanded(
                    child: Text(
                      point,
                      style: const TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  ),
                ],
              ),
            )),
          ],
          if (additionalText != null) ...[
            const SizedBox(height: 8),
            Text(
              additionalText,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ],
          if (hasImage) ...[
            const SizedBox(height: 12),
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Icon(
                  Icons.play_circle_filled,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Row(
                children: [
                  const Icon(Icons.favorite_border, size: 18, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    likes.toString(),
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Row(
                children: [
                  const Icon(Icons.chat_bubble_outline, size: 18, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    comments.toString(),
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
              const Spacer(),
              Icon(
                isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                size: 20,
                color: Colors.grey[600],
              ),
            ],
          ),
        ],
      ),
    );
  }

}