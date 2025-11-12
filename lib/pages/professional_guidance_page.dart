import 'package:flutter/material.dart';

class ProfessionalGuidancePage extends StatefulWidget {
  const ProfessionalGuidancePage({super.key});

  @override
  State<ProfessionalGuidancePage> createState() =>
      _ProfessionalGuidancePageState();
}

class _ProfessionalGuidancePageState extends State<ProfessionalGuidancePage> {
  final List<String> _categories = [
    'All',
    'Stress Management',
    'Self-Esteem',
    'Emotional Awareness',
    'Relationship Growth',
    'Workplace Wellness',
    'Anxiety & Depression',
  ];

  String _selectedCategory = 'All';

  final List<Map<String, String>> _articles = [
    {
      'title': 'Understanding Anxiety Triggers and How to Manage Them',
      'author': 'Dr. Sarah Chen',
      'summary':
          'Learn about common anxiety triggers and evidence-based techniques to manage them effectively in daily life.',
      'category': 'Anxiety & Depression',
      'readTime': '7 min read',
    },
    {
      'title': 'Mindfulness Techniques from Clinical Experts',
      'author': 'Dr. James Miller',
      'summary':
          'Discover practical mindfulness exercises used by clinical psychologists to reduce stress and improve mental clarity.',
      'category': 'Stress Management',
      'readTime': '5 min read',
    },
    {
      'title': 'Rebuilding Confidence After Burnout',
      'author': 'Dr. Maya Patel',
      'summary':
          'A comprehensive guide to recognizing burnout signs and rebuilding self-confidence using proven psychological approaches.',
      'category': 'Self-Esteem',
      'readTime': '8 min read',
    },
  ];

  final List<Map<String, String>> _expertTalks = [
    {
      'title': 'The Science of Happiness',
      'expert': 'Dr. Lisa Wong',
      'duration': '18:24',
      'thumbnail': 'happiness_thumb.jpg',
      'category': 'Emotional Awareness',
    },
    {
      'title': 'Breaking the Stigma: Mental Health at Work',
      'expert': 'Dr. Michael Ross',
      'duration': '24:15',
      'thumbnail': 'workplace_thumb.jpg',
      'category': 'Workplace Wellness',
    },
    {
      'title': 'Building Better Relationships',
      'expert': 'Dr. Emma Carter',
      'duration': '21:30',
      'thumbnail': 'relationships_thumb.jpg',
      'category': 'Relationship Growth',
    },
  ];

  final List<Map<String, String>> _podcasts = [
    {
      'title': 'Self-Compassion in Daily Life',
      'host': 'Dr. Rachel Green',
      'duration': '35 min',
      'category': 'Self-Esteem',
    },
    {
      'title': 'How Therapy Works',
      'host': 'Dr. David Cooper',
      'duration': '42 min',
      'category': 'Emotional Awareness',
    },
    {
      'title': 'Building Emotional Resilience',
      'host': 'Dr. Sofia Martinez',
      'duration': '38 min',
      'category': 'Stress Management',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Professional Guidance',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF8B5FBF),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Header Section with Gradient
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF8B5FBF), Color(0xFF9E8BE3)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: const Text(
              'Expert-curated insights, videos, and podcasts — to help you grow with professional knowledge and awareness.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ),

          // Categories
          Container(
            height: 50,
            margin: const EdgeInsets.only(top: 16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() => _selectedCategory = category);
                    },
                    backgroundColor: Colors.white,
                    selectedColor: const Color(0xFF8B5FBF).withOpacity(0.2),
                    labelStyle: TextStyle(
                      color: isSelected
                          ? const Color(0xFF8B5FBF)
                          : Colors.grey[700],
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? const Color(0xFF8B5FBF)
                            : Colors.grey[300]!,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Main Content
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Featured Articles Section
                const Text(
                  'Featured Articles',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 16),
                ..._articles
                    .where((article) =>
                        _selectedCategory == 'All' ||
                        article['category'] == _selectedCategory)
                    .map((article) => _buildArticleCard(article)),

                const SizedBox(height: 32),

                // Expert Talks Section
                const Text(
                  'Expert Talks',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 220,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: _expertTalks
                        .where((talk) =>
                            _selectedCategory == 'All' ||
                            talk['category'] == _selectedCategory)
                        .map((talk) => _buildExpertTalkCard(talk))
                        .toList(),
                  ),
                ),

                const SizedBox(height: 32),

                // Podcasts Section
                const Text(
                  'Podcasts',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 16),
                ..._podcasts
                    .where((podcast) =>
                        _selectedCategory == 'All' ||
                        podcast['category'] == _selectedCategory)
                    .map((podcast) => _buildPodcastCard(podcast)),

                const SizedBox(height: 32),

                // Footer Quote
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF8B5FBF).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    'Knowledge is the first step toward healing — explore and learn at your pace.',
                    style: TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: Color(0xFF666666),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArticleCard(Map<String, String> article) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              article['title']!,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'By ${article['author']}',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              article['summary']!,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  article['readTime']!,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    // TODO: Implement article reading functionality
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Article viewer coming soon!'),
                      ),
                    );
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF8B5FBF),
                  ),
                  child: const Text('Read More'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpertTalkCard(Map<String, String> talk) {
    return Container(
      width: 280,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Video Thumbnail
          Container(
            height: 140,
            decoration: BoxDecoration(
              color: const Color(0xFF8B5FBF).withOpacity(0.1),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.play_circle_outline,
                size: 50,
                color: Color(0xFF8B5FBF),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  talk['title']!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'By ${talk['expert']}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF666666),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color: Color(0xFF666666),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      talk['duration']!,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF666666),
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

  Widget _buildPodcastCard(Map<String, String> podcast) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFF8B5FBF).withOpacity(0.1),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Icon(
                Icons.headphones,
                color: Color(0xFF8B5FBF),
                size: 30,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    podcast['title']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Host: ${podcast['host']}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF666666),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    podcast['duration']!,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.play_circle_outline),
              color: const Color(0xFF8B5FBF),
              iconSize: 36,
              onPressed: () {
                // TODO: Implement podcast playback
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Podcast player coming soon!'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}