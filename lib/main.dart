  
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'pages/schedule_session_page.dart';
import 'pages/assesment_page.dart';
import 'pages/expert_connect_page.dart';
import 'pages/history_center_page.dart';
import 'pages/wallet_page.dart';
import 'pages/meditation_page.dart';
import 'pages/wellness_plan_page.dart';
import 'pages/journal_page.dart';
import 'pages/reports_analytics_page.dart';
import 'pages/insights_reports_page.dart';
import 'pages/mindcare_booster_page.dart';
import 'pages/breathing_page.dart';
import 'pages/music_page.dart';
import 'pages/affirmations_page.dart';
import 'pages/professional_guidance_page.dart';
import 'pages/upcoming_sessions_page.dart';
import 'pages/settings_page_clean.dart';
import 'pages/advanced_care_support_page.dart';
import 'pages/support_group_page_new.dart';
import 'pages/wellness_journal_page.dart';

void main() {
  runApp(const SoulSupportApp());
}

class SoulSupportApp extends StatelessWidget {
  const SoulSupportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Soul Support',
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
          child: child!,
        );
      },
      theme: ThemeData.dark().copyWith(
        primaryColor: _Palette.primary,
        scaffoldBackgroundColor: _Palette.bg,
        appBarTheme: const AppBarTheme(
          backgroundColor: _Palette.primary,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        textTheme: const TextTheme(bodyMedium: TextStyle(color: _Palette.text)),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: _Palette.primary,
        ),
      ),
      routes: {
        '/': (_) => const SplashScreen(),
        '/onboarding': (_) => const OnboardingPage(),
        '/dashboard': (_) => const DashboardPage(),
        '/profile': (_) => const ProfilePage(),
        '/about': (_) => const AboutPage(),
        '/reports': (_) => const ReportsAnalyticsPage(),
        '/settings': (_) => const SettingsPage(),
        '/terms': (_) => const TermsPage(),
        '/privacy': (_) => const PrivacyPage(),
        '/contact': (_) => ContactPage(),
  '/history': (_) => const HistoryCenterPage(),
        '/schedule': (_) => const ScheduleSessionPage(),
        '/assessment': (_) => const AIAssessmentPage(),
        '/expert-connect': (_) => const ExpertConnectPage(),
        '/meditation': (_) => const MeditationPage(),
        '/wellness-plan': (_) => const MyWellnessPlanPage(),
        '/journal': (_) => const MyJournalPage(),
        '/professional-guidance': (_) => const ProfessionalGuidancePage(),
        '/upcoming': (_) => const UpcomingSessionsPage(),
        '/insights-reports': (_) => const InsightsReportsPage(),
        '/mindcare-booster': (_) => const MindCareBoosterPage(),
        '/breathing': (_) => const BreathingPage(),
        '/music': (_) => const MusicPage(),
        '/affirmations': (_) => const AffirmationsPage(),
        '/advanced-care-support': (_) => const AdvancedCareSupportPage(),
        '/support-groups': (_) => const SupportGroupsPage(),
        '/wellness-journal': (_) => const WellnessJournalPage(),
      },
      initialRoute: '/',
    );
  }
}

/* ---------- Palette ---------- */
class _Palette {
  static const primary = Color(
    0xFF8B5FBF,
  ); // Calm lavender - promotes tranquility
  static const accent = Color(0xFF4AC6B7); // Soft teal - mental clarity
  static const bg = Color(0xFFFDFBFF); // Serene white background
  static const cardBg = Color(0xFFFFFFFF); // Pure white for readability
  static const text = Color(0xFF1A1B41); // Deep indigo - gentle contrast
  static const subtext = Color(0xFF6B6B8E); // Muted purple - secondary info
  static const soft = Color(0xFFF0EBFF); // Light lavender - gentle highlighting
  static const border = Color(0xFFF5F3FF); // Barely purple - subtle dividers
}

/* ---------- 1. SPLASH SCREEN ---------- */
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();

    // Navigate to onboarding after 3 seconds
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/onboarding');
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF8B5FBF), // Calm lavender
              Color(0xFF4AC6B7), // Soft teal
            ],
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Image.asset(
                          'assets/images/img.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Soul Support',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Because every mind deserves peace.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      fontStyle: FontStyle.italic,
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

/* ---------- 2. ONBOARDING PAGE ---------- */
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _slides = [
    {
      'title': 'Understand Your Emotions',
      'subtitle': 'Track your mood and reflect each day.',
      'icon': 'sentiment_satisfied_alt',
    },
    {
      'title': 'Connect Confidentially',
      'subtitle': 'Chat with verified counsellors anytime.',
      'icon': 'verified_user',
    },
    {
      'title': 'Grow Mindfully',
      'subtitle': 'Relax, journal, and recharge your soul.',
      'icon': 'self_improvement',
    },
  ];

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'sentiment_satisfied_alt':
        return Icons.sentiment_satisfied_alt;
      case 'verified_user':
        return Icons.verified_user;
      case 'self_improvement':
        return Icons.self_improvement;
      default:
        return Icons.favorite;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFEDEBFF), Color(0xFFFBFAFF)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: _slides.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24.0,
                        vertical: 20.0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              color: _Palette.primary.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              _getIcon(_slides[index]['icon']!),
                              size: 60,
                              color: _Palette.primary,
                            ),
                          ),
                          const SizedBox(height: 30),
                          Text(
                            _slides[index]['title']!,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: _Palette.text,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _slides[index]['subtitle']!,
                            style: const TextStyle(
                              fontSize: 15,
                              color: _Palette.subtext,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _slides.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentPage == index ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? _Palette.primary
                          : _Palette.primary.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_currentPage < _slides.length - 1) {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        Navigator.pushReplacementNamed(context, '/dashboard');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _Palette.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      _currentPage < _slides.length - 1
                          ? 'Next'
                          : 'Get Started',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

/* ---------- Dashboard Page ---------- */
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  double _moodValue = 3; // 1-5
  int _walletMinutes = 45; // mock talk-time in minutes
  final String _username = 'Adi';

  Map<String, dynamic> profile = {
    'name': 'Adi',
    'email': '',
    'phone': '',
    'age': null,
    'gender': '',
    'preferences': '',
  };

  int calculateProfileCompletion() {
    int total = profile.keys.length;
    int filled = profile.values.where((v) {
      if (v == null) return false;
      if (v is String && v.trim().isEmpty) return false;
      return true;
    }).length;
    return ((filled / total) * 100).round();
  }

  Future<void> _openProfile() async {
    final updated = await Navigator.pushNamed(
      context,
      '/profile',
      arguments: profile,
    );
    if (updated is Map<String, dynamic>) {
      setState(() {
        profile = updated;
      });
    } else {
      setState(() {}); // refresh to update avatar/name shown in profile header
    }
  }

  void _openWallet() {
    // Open a full page for Wallet instead of the bottom sheet
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WalletPage(
          minutes: _walletMinutes,
          onRecharge: (int add) {
            setState(() {
              _walletMinutes += add;
            });
          },
        ),
      ),
    );
  }

  void _openChatbot() {
    if (_walletMinutes <= 0) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Low Talk-time'),
          content: const Text(
            "You're running low on talk-time. Recharge to continue sessions.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _openWallet();
              },
              child: const Text('Recharge'),
            ),
          ],
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChatWithCounsellorPage()),
    );
  }

  String moodEmoji(double v) {
    final int val = v.round();
    const map = {1: '😢', 2: '😞', 3: '😐', 4: '🙂', 5: '😄'};
    return map[val] ?? '🙂';
  }

  @override
  Widget build(BuildContext context) {
    int profileCompletion = calculateProfileCompletion();
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu_rounded),
              onPressed: () => Scaffold.of(context).openDrawer(),
            );
          },
        ),
        titleSpacing: 0.0,
        title: const Text(
          'Soul Support',
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Stack(
              children: [
                const Icon(
                  Icons.account_balance_wallet_outlined,
                  color: Color.fromARGB(255, 79, 228, 33),
                ),
                if (_walletMinutes > 0)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: CircleAvatar(
                      radius: 7,
                      backgroundColor: const Color.fromARGB(255, 240, 104, 13),
                      child: Text(
                        '${(_walletMinutes ~/ 10)}',
                        style: const TextStyle(
                          fontSize: 8,
                          color: Color.fromARGB(255, 230, 216, 216),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: _openWallet,
          ),
          IconButton(
            icon: CircleAvatar(
              backgroundColor: const Color.fromARGB(255, 244, 16, 244),
              child: Text(
                _username.isNotEmpty ? _username[0].toUpperCase() : 'U',
              ),
            ),
            onPressed: _openProfile,
          ),
          const SizedBox(width: 8),
        ],
      ),
      drawer: _buildDrawer(profileCompletion),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth > 600 ? screenWidth * 0.1 : 16,
                    vertical: 14,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back, $_username! 🌞',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: _Palette.text,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'How are you feeling today?',
                        style: TextStyle(color: _Palette.text),
                      ),
                      const SizedBox(height: 12),

                      Card(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: List.generate(5, (i) {
                                  final idx = i + 1;
                                  final colors = [
                                    [
                                      Color(0xFFFEE3E2),
                                      Color(0xFFFFB7B6),
                                    ], // Sad
                                    [
                                      Color(0xFFE8EAF2),
                                      Color(0xFFCED3E5),
                                    ], // Unhappy
                                    [
                                      Color(0xFFF5F3FF),
                                      Color(0xFFE9E5FF),
                                    ], // Neutral
                                    [
                                      Color(0xFFE2F5EA),
                                      Color(0xFFBFE5CE),
                                    ], // Happy
                                    [
                                      Color(0xFFFFECB8),
                                      Color(0xFFFFE08C),
                                    ], // Very Happy
                                  ][i];
                                  final emoji = [
                                    '😢',
                                    '😞',
                                    '😐',
                                    '🙂',
                                    '😄',
                                  ][i];
                                  return GestureDetector(
                                    onTap: () {
                                      setState(
                                        () => _moodValue = idx.toDouble(),
                                      );
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text('Mood updated: $emoji'),
                                        ),
                                      );
                                    },
                                    child: Column(
                                      children: [
                                        const SizedBox(height: 2),
                                        Container(
                                          padding: const EdgeInsets.all(8),
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                              colors: colors,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: colors[0].withOpacity(
                                                  0.3,
                                                ),
                                                blurRadius: 8,
                                                spreadRadius: 1,
                                              ),
                                            ],
                                          ),
                                          child: Text(
                                            emoji,
                                            style: const TextStyle(
                                              fontSize: 24,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        if (_moodValue.round() == idx)
                                          Container(
                                            width: 6,
                                            height: 6,
                                            decoration: const BoxDecoration(
                                              color: _Palette.primary,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                      ],
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 12),
                              Slider(
                                value: _moodValue,
                                min: 1,
                                max: 5,
                                divisions: 4,
                                label: moodEmoji(_moodValue),
                                onChanged: (v) =>
                                    setState(() => _moodValue = v),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Mood: ${moodEmoji(_moodValue)}'),
                                  Text(
                                    'Today\'s note: ${_moodValue.round() >= 4 ? 'Feeling okay' : 'Need support'}',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 14),
                      const SizedBox(height: 16),

                      // Moved "Upcoming" card directly below the mood box
                      Card(
                        color: const Color(0xFFDCD6FF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 1,
                        child: SizedBox(
                          height: 80,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Text(
                                  'Upcoming',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () => _openFeature('View Plan'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: Colors.black,
                                  ),
                                  child: const Text('View'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      const Text(
                        'QUICK ACCESS',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: _Palette.text,
                        ),
                      ),
                      const Text(
                        'Essential Wellness Services',
                        style: TextStyle(fontSize: 16, color: _Palette.subtext),
                      ),
                      const SizedBox(height: 20),
                      GridView.count(
                        crossAxisCount: screenWidth > 600 ? 3 : 2,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: screenWidth > 600 ? 1.2 : 1,
                        children: [
                          _QuickCard(
                            icon: Icons.calendar_today,
                            title: 'Schedule Session',
                            subtitle: 'Book Appointment',
                            iconColor: Colors.blue,
                            onTap: () => _openFeature('Schedule'),
                          ),
                          _QuickCard(
                            icon: Icons.psychology,
                            title: 'Mental Health',
                            subtitle: 'Take Assessment',
                            iconColor: _Palette.primary,
                            onTap: () => _openFeature('Mental Health'),
                          ),
                          _QuickCard(
                            icon: Icons.person_outline,
                            title: 'Expert Connect',
                            subtitle: 'Find Counsellor',
                            iconColor: const Color.fromARGB(255, 194, 35, 212),
                            onTap: () => _openFeature('Expert Connect'),
                          ),
                          _QuickCard(
                            icon: Icons.self_improvement,
                            title: 'Meditation',
                            subtitle: 'Start Session',
                            iconColor: Colors.teal,
                            onTap: () => _openFeature('Meditation'),
                          ),
                            _QuickCard(
                              icon: Icons.note_alt_outlined,
                              title: 'Wellness Journal',
                              subtitle: 'Track Progress',
                              iconColor: Colors.indigo,
                              onTap: () => Navigator.pushNamed(context, '/wellness-journal'),
                            ),
                          _QuickCard(
                            icon: Icons.groups_outlined,
                            title: 'Support Groups',
                            subtitle: 'Join Community',
                            iconColor: const Color.fromARGB(255, 23, 88, 157),
                            onTap: () => Navigator.pushNamed(context, '/support-groups'),
                          ),
                        ],
                      ),

                      // Reduced spacing between Quick Access and Advanced Care
                      const SizedBox(height: 8),
                      WellnessExtras(onOpenFeature: _openFeature),
                      const SizedBox(height: 12),
                      const SizedBox(height: 60),
                    ],
                  ),
                ),
              ),

              Container(
                decoration: const BoxDecoration(
                  color: _Palette.cardBg,
                  border: Border(top: BorderSide(color: _Palette.border)),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _FooterItem(
                      icon: Icons.description,
                      label: 'T&C',
                      onTap: () => Navigator.pushNamed(context, '/terms'),
                    ),
                    _FooterItem(
                      icon: Icons.lock,
                      label: 'Privacy',
                      onTap: () => Navigator.pushNamed(context, '/privacy'),
                    ),
                    _FooterItem(
                      icon: Icons.rule,
                      label: 'Guidelines',
                      onTap: () => _openFeature('Guidelines'),
                    ),
                    _FooterItem(
                      icon: Icons.info_outline,
                      label: 'About',
                      onTap: () => Navigator.pushNamed(context, '/about'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 80,
            right: 18,
            child: FloatingChatWidget(onTap: _openChatbot),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(int profileCompletion) {
    return Drawer(
      child: Container(
        color: const Color.fromARGB(255, 255, 250, 253),
        width:
            MediaQuery.of(context).size.width *
            (MediaQuery.of(context).size.width > 600 ? 0.3 : 0.85),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: _Palette.primary),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: Color.fromARGB(255, 246, 23, 190),
                    child: Text('A'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Adi',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text('Profile Completion: $profileCompletion%'),
                        const SizedBox(height: 6),
                        LinearProgressIndicator(
                          value: profileCompletion / 100,
                          backgroundColor: Colors.grey[200],
                          color: _Palette.primary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            _drawerTile('Dashboard', Icons.home, () => Navigator.pop(context)),
            _drawerTile('Connect with Counsellor', Icons.chat, _openChatbot),
            _drawerTile(
              'History Center',
              Icons.history,
              () => Navigator.pushNamed(context, '/history'),
            ),
            _drawerTile(
              'My Wellness Plan',
              Icons.insights,
              () => _openFeature('My Wellness Plan'),
            ),
            _drawerTile(
              'Reports & Analytics',
              Icons.bar_chart,
              () => Navigator.pushNamed(context, '/reports'),
            ),
            _drawerTile(
              'My Journal',
              Icons.book,
              () => _openFeature('My Journal'),
            ),
            _drawerTile(
              'Schedule',
              Icons.calendar_today,
              () => _openFeature('Schedule'),
            ),
            _drawerTile(
              'Professional Guidance',
              Icons.medical_services,
              () => _openFeature('Professional Guidance'),
            ),
            const Divider(),
            _drawerTile(
              'Settings',
              Icons.settings,
              () => Navigator.pushNamed(context, '/settings'),
            ),
            _drawerTile(
              'About Us',
              Icons.info,
              () => Navigator.pushNamed(context, '/about'),
            ),
            _drawerTile(
              'Terms & Conditions',
              Icons.article,
              () => Navigator.pushNamed(context, '/terms'),
            ),
            _drawerTile(
              'Privacy Policy',
              Icons.lock,
              () => Navigator.pushNamed(context, '/privacy'),
            ),
            _drawerTile(
              'Contact & Feedback',
              Icons.contact_support,
              () => Navigator.pushNamed(context, '/contact'),
            ),
            _drawerTile('Logout', Icons.exit_to_app, () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logged out (demo)')),
              );
            }),
          ],
        ),
      ),
    );
  }

  ListTile _drawerTile(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: _Palette.primary),
      title: Text(title, style: const TextStyle(color: Colors.black)),
      onTap: onTap,
    );
  }

  void _openFeature(String name) {
    // Navigate to the Schedule Session page instead of showing a modal
    if (name == 'Schedule') {
      Navigator.pushNamed(context, '/schedule');
      return;
    }

    // Navigate to AI Assessment page
    if (name == 'Mental Health' ||
        name == 'AI Assessment' ||
        name == 'Assessment') {
      Navigator.pushNamed(context, '/assessment');
      return;
    }

    // Navigate to Expert Connect page
    if (name == 'Expert Connect') {
      Navigator.pushNamed(context, '/expert-connect');
      return;
    }

    // Navigate to Meditation page
    if (name == 'Meditation') {
      Navigator.pushNamed(context, '/meditation');
      return;
    }

    // Navigate to My Wellness Plan page
    if (name == 'My Wellness Plan') {
      Navigator.pushNamed(context, '/wellness-plan');
      return;
    }

    // Navigate to My Journal page
    if (name == 'My Journal' || name == 'Journal') {
      Navigator.pushNamed(context, '/journal');
      return;
    }

    // Navigate to Professional Guidance page
    if (name == 'Professional Guidance' || name == 'Guidelines') {
      Navigator.pushNamed(context, '/professional-guidance');
      return;
    }

    // Navigate to Reports & Analytics page
    if (name == 'Reports & Analytics') {
      Navigator.pushNamed(context, '/reports');
      return;
    }

    // Navigate to Insights & Reports page
    if (name == 'Insights & Reports') {
      Navigator.pushNamed(context, '/insights-reports');
      return;
    }

    // Navigate to MindCare Booster page
    if (name == 'MindCare Booster') {
      Navigator.pushNamed(context, '/mindcare-booster');
      return;
    }

    // Navigate to Upcoming Sessions page
    if (name == 'View Plan' || name == 'Upcoming') {
      Navigator.pushNamed(context, '/upcoming');
      return;
    }

    final Map<String, String> featureContents = {
      'My Wellness Plan':
          'Personalized daily mental-wellness roadmap.\n\n'
          'Section 1: "Daily Tasks"\n'
          '• Meditation (10 min)\n'
          '• Drink 2 L Water\n'
          '• Gratitude Note\n\n'
          'Section 2: "Weekly Goals"\n'
          '• No social media after 10 PM\n'
          '• 3 Workout Days\n\n'
          'Progress bar shows completion percentage. "Add Custom Task" button available.',
      'Reports & Analytics':
          'Visual insights about your progress.\n\n'
          '• Graph: Mood Trends (7-day / 30-day)\n'
          '• Chart: Most completed wellness tasks\n'
          '• Counter: Total sessions attended\n'
          '• Insight card: "You felt better 4 times this week — great job!"\n\n'
          'See your journey through data, visualized simply.',
      'My Journal':
          'Safe personal space for emotional reflection.\n\n'
          '• Add new entry (title, text, tags)\n'
          '• List of past entries with dates\n'
          '• Search or filter by tags\n\n'
          'Your private space to record thoughts and feelings.',
      'Schedule':
          'Manage upcoming counselling sessions or self-care reminders.\n\n'
          '• Calendar view\n'
          '• List of upcoming appointments + reminders\n'
          '• "Add New Event" button\n'
          '• Option: "Notify me 30 mins before session"\n\n'
          'Never miss an important wellness moment.',
      'Professional Guidance':
          'Resource hub for expert mental-health content.\n\n'
          'Explore:\n'
          '• Articles\n'
          '• Podcasts\n'
          '• Videos\n\n'
          'Each with title, short description, and read/listen/watch button.',
      'Schedule session':
          'Book a counselling session for your convenient time.\n\n'
          'Select:\n'
          '• Date\n'
          '• Time slot\n'
          '• Session duration (30 / 45 / 60 mins)\n'
          '• Optional: choose counsellor or "auto assign"\n\n'
          'Confirms booking via email/notification. Syncs with counsellor\'s calendar.',
      'Mental Health':
          'AI-Based Assessment to help self-evaluate mental well-being.\n\n'
          'Answer 10–15 emotional health questions like:\n'
          '• "I\'ve been feeling anxious or restless lately."\n'
          '• "I have trouble concentrating."\n\n'
          'AI calculates score → categorizes results (Normal / Mild / Moderate / Severe).\n'
          'Generates recommendation or next step.',
      'Expert Connect':
          'Find and connect with counsellors based on your preferences.\n\n'
          'Filter by:\n'
          '• Male / Female counsellor\n'
          '• Expertise (Stress, Relationship, Career, Depression, etc.)\n'
          '• Rating or Language preference\n\n'
          'View counsellor profile & schedule session. AI suggests best counsellor match using your assessment.',
      'Meditation':
          'Guided relaxation using AI-generated meditation and ambient music.\n\n'
          'Categories:\n'
          '• Relaxation\n'
          '• Sleep\n'
          '• Focus\n'
          '• Gratitude\n'
          '• Breathing\n\n'
          'AI-generated voice and Mubert music provide guided experience.',
      'Journal':
          'Space for logging emotions and experiences.\n\n'
          '• Add entry → Title, Note, Mood emoji\n'
          '• View past entries\n'
          '• Option to mark as 3-day journal or weekly summary\n\n'
          'AI suggests writing prompts and provides tone feedback.',
      'Support Groups':
          'Engage with a safe and anonymous community.\n\n'
          'Choose groups:\n'
          '• Anxiety\n'
          '• Career Stress\n'
          '• Relationships\n'
          '• General Wellness\n\n'
          'Post thoughts anonymously. Comment and support other members.',
      'View Plan':
          'Quick view of your wellness journey.\n\n'
          '• Today\'s tasks and goals\n'
          '• Progress indicators\n'
          '• Next scheduled activities\n'
          '• Quick actions to start/complete tasks',
      'Insights & Reports':
          'Weekly mood trend snapshot + activity summary.\n\n'
          '• Your overall wellness looks balanced this week\n'
          '• Activity completion stats\n'
          '• Mood trend line\n'
          '• Recommended next steps based on your data',
      'MindCare Booster':
          'Quick 1–2 minute instant wellness activities.\n\n'
          'Choose from:\n'
          '• Deep breathing cue (animation + audio)\n'
          '• Short music burst (AI-generated calm sound)\n'
          '• Positive affirmation (text/voice)\n\n'
          '"Breathe in peace... exhale stress... you\'re doing great."',
      'Advanced Care Support':
          'Counsellor-guided pathway to specialized care.\n\n'
          'Appears when counsellor recommends doctor consultation:\n'
          '• View recommended specialist\n'
          '• See available appointment slots\n'
          '• Book consultation directly\n\n'
          'Private, professional, and supportive transition to deeper care.',
      'Recharge Room':
          'Your personal self-care space for relaxation.\n\n'
          'Choose your recharge mode:\n'
          '• Breathing: AI-guided deep breathing with animation\n'
          '• Music: Calming ambient or instrumental tracks\n'
          '• Affirmations: Spoken or written positive messages\n\n'
          'AI suggests duration based on your mood data.',
      'Guidelines': 'Community and usage guidelines will appear here.',
    };

    final content =
        featureContents[name] ??
        'This is a placeholder for "$name". Integrate actual feature here.';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.4,
        minChildSize: 0.2,
        maxChildSize: 0.9,
        builder: (context, controller) => Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  controller: controller,
                  child: Text(
                    content,
                    style: const TextStyle(fontSize: 14, color: Colors.black),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Close',
                    style: TextStyle(color: Colors.black),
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

/* ---------- Small Widgets ---------- */

class _QuickCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color? iconColor;
  final VoidCallback onTap;

  const _QuickCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: _Palette.cardBg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: _Palette.border, width: 1),
      ),
      elevation: 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _Palette.soft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 32,
                  color: iconColor ?? _Palette.accent,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: _Palette.text,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 13, color: _Palette.subtext),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _FooterItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: _Palette.primary, size: 20),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

/* ---------- Wallet Bottom Sheet ---------- */
class WalletSheet extends StatefulWidget {
  final int minutes;
  final ValueChanged<int> onRecharge;
  const WalletSheet({required this.minutes, required this.onRecharge});
  @override
  State<WalletSheet> createState() => _WalletSheetState();
}

class _WalletSheetState extends State<WalletSheet> {
  // _money holds the selected cash amount (e.g. 100, 200, 300)
  int _money = 100;
  final TextEditingController _customCtrl = TextEditingController();

  // Conversion: 1 money unit = 0.1 minute. We use minutes = money ~/ 10 so
  // ₹100 -> 10 minutes, ₹200 -> 20 minutes, etc. (assumption; adjust if needed)
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Wallet',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text('Add cash to your wallet:'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: [100, 200, 300].map((e) {
              final selected = _money == e;
              return ChoiceChip(
                label: Text('₹$e'),
                selected: selected,
                onSelected: (_) => setState(() {
                  _money = e;
                  _customCtrl.clear();
                }),
                selectedColor: _Palette.primary,
              );
            }).toList(),
          ),

          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _customCtrl,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  cursorColor: _Palette.primary,
                  decoration: const InputDecoration(
                    hintText: 'Custom amount (e.g. 150)',
                    hintStyle: TextStyle(color: Colors.white54),
                    border: OutlineInputBorder(),
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                  ),
                  onChanged: (v) {
                    final parsed = int.tryParse(v) ?? 0;
                    if (parsed > 0) setState(() => _money = parsed);
                  },
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () {
                  _customCtrl.clear();
                  setState(() => _money = 100);
                },
                child: const Text('Reset'),
              ),
            ],
          ),

          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final minutesToAdd = (_money ~/ 10).clamp(1, 1000000);
                widget.onRecharge(minutesToAdd);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _Palette.primary,
              ),
              child: Text('Recharge ₹$_money'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _customCtrl.dispose();
    super.dispose();
  }
}

/* ---------- Chatbot Page (Full Implementation) ---------- */

class ChatWithCounsellorPage extends StatefulWidget {
  const ChatWithCounsellorPage({super.key});

  @override
  State<ChatWithCounsellorPage> createState() => _ChatWithCounsellorPageState();
}

class _ChatWithCounsellorPageState extends State<ChatWithCounsellorPage>
    with SingleTickerProviderStateMixin {
  String _currentFlow = 'questionnaire'; // 'questionnaire', 'actions', 'chat'

  int _currentQuestionIndex = 0;
  final List<Question> _questions = [
    Question(
      text: 'What type of concern are you experiencing?',
      options: [
        'Work stress',
        'Relationship issues',
        'Anxiety',
        'Family problems',
        'Others',
      ],
    ),
    Question(
      text: 'How long have you been feeling this way?',
      options: [
        'Less than a week',
        '1-2 weeks',
        '2-4 weeks',
        'More than a month',
        'Others',
      ],
    ),
    Question(
      text: 'What would help you most right now?',
      options: [
        'Someone to talk to',
        'Coping strategies',
        'Understanding my feelings',
        'Immediate support',
        'Others',
      ],
    ),
  ];

  final List<String?> _answers = [null, null, null];
  final TextEditingController _othersController = TextEditingController();
  bool _showOthersInput = false;

  bool _showGreeting = true;

  final List<ChatMessage> _chatMessages = [];
  final TextEditingController _chatInputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted && _showGreeting) {
        setState(() => _showGreeting = false);
      }
    });
  }

  @override
  void dispose() {
    _othersController.dispose();
    _chatInputController.dispose();
    _scrollController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _selectOption(int questionIndex, String option) {
    setState(() {
      _answers[questionIndex] = option;
      _showOthersInput = option == 'Others';
      if (option != 'Others') _othersController.clear();
    });

    if (option != 'Others') {
      Future.delayed(const Duration(milliseconds: 400), _moveToNextQuestion);
    }
  }

  void _moveToNextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _showOthersInput = false;
      });
    } else {
      setState(() => _currentFlow = 'actions');
    }
  }

  void _continueFromOthers() {
    if (_othersController.text.trim().isNotEmpty) {
      _answers[_currentQuestionIndex] = _othersController.text.trim();
      _moveToNextQuestion();
    }
  }

  void _startChat() {
    setState(() => _currentFlow = 'chat');
    Future.delayed(const Duration(milliseconds: 500), () {
      _addCounsellorMessage(
        "Hello! I'm here to support you. Thank you for sharing your concerns. How are you feeling right now?",
      );
    });
  }

  void _startCall() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: Colors.white,
        title: const Row(
          children: [
            Icon(Icons.phone, color: _Palette.primary),
            SizedBox(width: 8),
            Text('Call Counsellor'),
          ],
        ),
        content: const Text(
          'A counsellor will call you shortly. Please make sure you\'re in a comfortable and private space.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Call initiated (demo mode)'),
                  backgroundColor: _Palette.primary,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _Palette.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Start Call'),
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    final text = _chatInputController.text.trim();
    if (text.isEmpty) return;

    setState(() => _chatMessages.add(ChatMessage(text: text, isUser: true)));
    _chatInputController.clear();
    _scrollToBottom();

    Future.delayed(const Duration(milliseconds: 800), () {
      _addCounsellorMessage(_generateCounsellorResponse(text));
    });
  }

  void _addCounsellorMessage(String text) {
    setState(() => _chatMessages.add(ChatMessage(text: text, isUser: false)));
    _scrollToBottom();
  }

  String _generateCounsellorResponse(String userMessage) {
    final lowerMessage = userMessage.toLowerCase();
    final responses = [
      "I understand. It takes courage to share what you're going through. Can you tell me more about how this is affecting your daily life?",
      "Thank you for opening up. Your feelings are valid, and it's okay to feel this way. What would you like to focus on today?",
      "I hear you. Let's work through this together. Is there a specific moment or situation that triggers these feelings?",
      "You're not alone in this. Many people experience similar challenges. What coping strategies have you tried so far?",
      "I appreciate you sharing that with me. How do you feel when you think about seeking support?",
    ];

    if (lowerMessage.contains('stress') ||
        lowerMessage.contains('overwhelmed')) {
      return "Stress can be really challenging. Let's explore some relaxation techniques. Have you tried deep breathing or mindfulness exercises?";
    } else if (lowerMessage.contains('sad') ||
        lowerMessage.contains('depressed')) {
      return "I'm sorry you're feeling this way. Remember that your feelings matter. How long have you been feeling like this?";
    } else if (lowerMessage.contains('anxiety') ||
        lowerMessage.contains('worried')) {
      return "Anxiety can feel overwhelming, but there are ways to manage it. Can you identify what triggers your anxiety?";
    } else if (lowerMessage.contains('thank')) {
      return "You're very welcome. I'm here whenever you need support. Is there anything else you'd like to discuss?";
    }

    return responses[DateTime.now().millisecond % responses.length];
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget _buildGreeting() {
    if (_showGreeting) {
      return FadeTransition(
        opacity: _fadeAnimation,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _Palette.primary,
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.sentiment_satisfied_alt,
                  size: 60,
                  color: _Palette.primary,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Hello! 👋',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'I\'m here to help you today',
                style: TextStyle(fontSize: 18, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildQuestionnaire() {
    if (_currentFlow != 'questionnaire') return const SizedBox.shrink();

    return FadeTransition(
      opacity: _fadeAnimation,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                margin: const EdgeInsets.only(bottom: 24),
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _Palette.primary,
                      blurRadius: 15,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.sentiment_satisfied_alt,
                  size: 45,
                  color: _Palette.primary,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [
                  BoxShadow(
                    color: _Palette.primary,
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _questions[_currentQuestionIndex].text,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 20),
                  ..._questions[_currentQuestionIndex].options.map((option) {
                    final isSelected =
                        _answers[_currentQuestionIndex] == option;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        onTap: () =>
                            _selectOption(_currentQuestionIndex, option),
                        borderRadius: BorderRadius.circular(16),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? _Palette.primary : _Palette.bg,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected
                                  ? _Palette.primary
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isSelected
                                        ? _Palette.primary
                                        : Colors.grey[400]!,
                                    width: 2,
                                  ),
                                  color: isSelected
                                      ? _Palette.primary
                                      : Colors.transparent,
                                ),
                                child: isSelected
                                    ? const Icon(
                                        Icons.check,
                                        size: 16,
                                        color: Colors.white,
                                      )
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  option,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                    color: Colors.grey[800],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                  if (_showOthersInput) ...[
                    const SizedBox(height: 16),
                    TextField(
                      controller: _othersController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Please describe your concern...',
                        filled: true,
                        fillColor: _Palette.bg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: _Palette.primary,
                            width: 2,
                          ),
                        ),
                        contentPadding: const EdgeInsets.all(16),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _continueFromOthers,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _Palette.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Continue',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _questions.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentQuestionIndex == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentQuestionIndex >= index
                        ? _Palette.primary
                        : Colors.grey[300],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    if (_currentFlow != 'actions') return const SizedBox.shrink();

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: _Palette.primary,
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.sentiment_satisfied_alt,
                  size: 60,
                  color: _Palette.primary,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'Thank you for sharing!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'How would you like to connect?',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 70,
                child: ElevatedButton(
                  onPressed: _startChat,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _Palette.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.chat_bubble_outline, size: 28),
                      SizedBox(width: 12),
                      Text(
                        '🗨️ Chat with Us',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 70,
                child: ElevatedButton(
                  onPressed: _startCall,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: _Palette.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: const BorderSide(color: _Palette.primary, width: 2),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.phone_outlined, size: 28),
                      SizedBox(width: 12),
                      Text(
                        '📞 Call with Us',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChatInterface() {
    if (_currentFlow != 'chat') return const SizedBox.shrink();

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(16),
            itemCount: _chatMessages.length,
            itemBuilder: (context, index) =>
                _buildChatBubble(_chatMessages[index]),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey,
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _chatInputController,
                    maxLines: null,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      hintText: 'Type your message...',
                      filled: true,
                      fillColor: _Palette.bg,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: _Palette.primary,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _sendMessage,
                    icon: const Icon(Icons.send, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChatBubble(ChatMessage message) {
    final isUser = message.isUser;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: _Palette.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.sentiment_satisfied_alt,
                size: 20,
                color: _Palette.primary,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUser ? _Palette.primary : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(isUser ? 20 : 0),
                  bottomRight: Radius.circular(isUser ? 0 : 20),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.grey,
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  fontSize: 15,
                  color: isUser ? Colors.white : Colors.grey[800],
                  height: 1.4,
                ),
              ),
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 8),
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: _Palette.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person,
                size: 20,
                color: _Palette.primary,
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Chat with Counsellor',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black),
        ),
        backgroundColor: _Palette.primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        leading: _currentFlow == 'chat'
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    _currentFlow = 'actions';
                    _chatMessages.clear();
                  });
                },
              )
            : null,
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _showGreeting
            ? _buildGreeting()
            : _currentFlow == 'questionnaire'
            ? _buildQuestionnaire()
            : _currentFlow == 'actions'
            ? _buildActionButtons()
            : _buildChatInterface(),
      ),
    );
  }
}

class Question {
  final String text;
  final List<String> options;
  Question({required this.text, required this.options});
}

class ChatMessage {
  final String text;
  final bool isUser;
  ChatMessage({required this.text, required this.isUser});
}

/* ---------- Profile Page (with black headers; Account removed) ---------- */
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late Map<String, dynamic> profile;
  bool _initialized = false;

  final _formKey = GlobalKey<FormState>();

  final _firstNameCtrl = TextEditingController();
  final _middleNameCtrl = TextEditingController();
  final _lastNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  String _gender = '';

  int _calcCompletion() {
    final fields = [
      _firstNameCtrl.text,
      _middleNameCtrl.text,
      _lastNameCtrl.text,
      _emailCtrl.text,
      _phoneCtrl.text,
      _ageCtrl.text,
      _gender,
    ];
    final filled = fields.where((s) => s.isNotEmpty).length;
    return ((filled / fields.length) * 100).round();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final args = ModalRoute.of(context)!.settings.arguments;
      profile = (args is Map<String, dynamic>)
          ? Map<String, dynamic>.from(args)
          : {};
      final fullName = profile['name'] ?? '';
      final nameParts = fullName.split(' ');
      _firstNameCtrl.text = nameParts.isNotEmpty ? nameParts[0] : '';
      _middleNameCtrl.text = nameParts.length > 2 ? nameParts[1] : '';
      _lastNameCtrl.text = nameParts.length > 1 ? nameParts.last : '';
      _emailCtrl.text = profile['email'] ?? '';
      _phoneCtrl.text = profile['phone'] ?? '';
      _ageCtrl.text = profile['age']?.toString() ?? '';
      _gender = profile['gender'] ?? '';
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _middleNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _ageCtrl.dispose();
    super.dispose();
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      final fullName = [
        _firstNameCtrl.text,
        _middleNameCtrl.text,
        _lastNameCtrl.text,
      ].where((s) => s.isNotEmpty).join(' ');

      final updated = {
        'name': fullName,
        'email': _emailCtrl.text,
        'phone': _phoneCtrl.text,
        'age': int.tryParse(_ageCtrl.text),
        'gender': _gender,
      };
      Navigator.pop(context, updated);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Profile saved')));
    }
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: _Palette.subtext),
      border: const OutlineInputBorder(),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: _Palette.border),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: _Palette.primary),
      ),
      filled: true,
      fillColor: _Palette.cardBg,
    );
  }

  @override
  Widget build(BuildContext context) {
    final completion = _calcCompletion();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile', style: TextStyle(color: Colors.black)),
        backgroundColor: const Color.fromARGB(255, 220, 133, 245),
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: const Color.fromARGB(255, 85, 68, 239),
              child: Text(
                _firstNameCtrl.text.isNotEmpty
                    ? _firstNameCtrl.text[0].toUpperCase()
                    : 'U',
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _firstNameCtrl.text.isNotEmpty
                  ? [
                      _firstNameCtrl.text,
                      _middleNameCtrl.text,
                      _lastNameCtrl.text,
                    ].where((s) => s.isNotEmpty).join(' ')
                  : 'Your Name',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Profile Completion: $completion%',
                  style: const TextStyle(color: Colors.black),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: LinearProgressIndicator(
                    value: completion / 100,
                    color: _Palette.primary,
                    backgroundColor: Colors.grey[300],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 8, bottom: 4),
                      child: Text(
                        'Personal Information',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    TextFormField(
                      controller: _firstNameCtrl,
                      decoration: _inputDecoration('First Name'),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? 'Enter first name'
                          : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _middleNameCtrl,
                      decoration: _inputDecoration('Middle Name'),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _lastNameCtrl,
                      decoration: _inputDecoration('Last Name'),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? 'Enter last name'
                          : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _ageCtrl,
                      decoration: _inputDecoration('Age'),
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      value: _gender.isNotEmpty ? _gender : null,
                      items: ['Male', 'Female', 'Other']
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text(
                                e,
                                style: const TextStyle(color: Colors.black),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _gender = v ?? ''),
                      decoration: _inputDecoration('Gender'),
                      dropdownColor: Colors.white,
                      style: const TextStyle(color: Colors.black),
                    ),

                    const Padding(
                      padding: EdgeInsets.only(top: 18, bottom: 4),
                      child: Text(
                        'Contact Details',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    TextFormField(
                      controller: _emailCtrl,
                      decoration: _inputDecoration('Email'),
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) =>
                          v == null || v.trim().isEmpty ? 'Enter email' : null,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _phoneCtrl,
                      decoration: _inputDecoration('Phone Number'),
                      keyboardType: TextInputType.phone,
                    ),

                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _saveProfile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _Palette.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Save Changes'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------- About/Terms/Privacy/Contact pages ---------- */

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us', style: TextStyle(color: Colors.black)),
        backgroundColor: const Color.fromARGB(255, 109, 201, 243),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            Text('Our Vision', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(
              'To bring mental peace and support through technology and empathy.',
            ),
            SizedBox(height: 12),
            Text('Our Approach', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(
              'AI + professional counselling synergy for continuous wellbeing.',
            ),
            SizedBox(height: 12),
            Text('Our Team', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(
              'Certified psychologists, clinical advisors, and wellness coaches.',
            ),
            SizedBox(height: 12),
            Text('Ethics', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('Confidentiality, safety, and no forced disclosure.'),
            SizedBox(height: 12),
            Text('Contact Info', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('support@example.com'),
            SizedBox(height: 20),
            Text('Location: Hyderabad, India'),
          ],
        ),
      ),
    );
  }
}

class TermsPage extends StatelessWidget {
  final String demoText =
      'Terms & Conditions content placeholder. Use the actual legal content you prepared here (T&C, crisis protocol, privacy exceptions, limitations of liability).';

  const TermsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Terms & Conditions',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: const Color.fromARGB(255, 44, 205, 189),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(child: Text(demoText)),
      ),
    );
  }
}

class PrivacyPage extends StatelessWidget {
  final String demoText =
      'Privacy Policy placeholder. Explain how data is stored, shared, and emergency disclosure flow.';

  const PrivacyPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Privacy Policy',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: const Color.fromARGB(255, 75, 214, 235),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(child: Text(demoText)),
      ),
    );
  }
}

class ContactPage extends StatelessWidget {
  final _controller = TextEditingController();

  ContactPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Contact & Feedback',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: const Color.fromARGB(255, 101, 217, 235),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Send us a message or request help.'),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText: 'Write your message...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Message sent (demo)')),
                );
                _controller.clear();
              },
              child: const Text('Send'),
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------- Wellness Extras (Updated with Blue Icons) ---------- */
class WellnessExtras extends StatelessWidget {
  final ValueChanged<String> onOpenFeature;
  const WellnessExtras({super.key, required this.onOpenFeature});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: _Palette.cardBg,
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: () {
                // Navigate to the full Advanced Care Support page instead of showing a dialog
                Navigator.pushNamed(context, '/advanced-care-support');
              },
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                leading: Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: _Palette.soft,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(
                    child: Icon(Icons.health_and_safety, color: _Palette.primary, size: 24),
                  ),
                ),
                title: const Text(
                  'Advanced Care Support',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: _Palette.text,
                  ),
                ),
                subtitle: const Text(
                  'Professional guidance when you need it',
                  style: TextStyle(color: _Palette.subtext),
                ),
                trailing: const Icon(Icons.chevron_right, color: _Palette.subtext),
              ),
            ),
          ),
          const SizedBox(
            height: 8,
          ), // Reduced spacing between Advanced Care and next cards
          // Responsive layout: side-by-side on wide screens, stacked on narrow screens
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 600;
              final leftCard = InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/insights-reports');
                },
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: _Palette.border),
                  ),
                  elevation: 3,
                  color: const Color(
                    0xFFF5F9FF,
                  ), // Soft blue-white for Insights
                  child: SizedBox(
                    height: 160,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E4D8C), // Classic navy blue
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF1E4D8C).withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.insights,
                            size: 48,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Insights & Reports',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              );

              final rightCard = InkWell(
                onTap: () {
                  Navigator.pushNamed(context, '/mindcare-booster');
                },
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: _Palette.border),
                  ),
                  elevation: 3,
                  color: const Color(0xFFFFFAF5), // Warm white for MindCare
                  child: SizedBox(
                    height: 160,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(0xFF8E44AD),
                                Color(0xFF2C3E50),
                              ], // Deep purple to slate
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF8E44AD).withOpacity(0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.bolt,
                              size: 52,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: Colors.black26,
                                  blurRadius: 8,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'MindCare Booster',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              );

              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: leftCard),
                    const SizedBox(width: 12),
                    Expanded(child: rightCard),
                  ],
                );
              }

              // Mobile view - also side by side
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: leftCard),
                  const SizedBox(width: 12),
                  Expanded(child: rightCard),
                ],
              );
            },
          ),
          const SizedBox(
            height: 8,
          ), // Reduced spacing between card pair and Recharge Room
          Card(
            color: _Palette.cardBg,
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recharge Room',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: _Palette.text,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _RechargePill(
                        icon: Icons.self_improvement,
                        label: 'Breathing',
                        onTap: () => Navigator.pushNamed(context, '/breathing'),
                      ),
                      _RechargePill(
                        icon: Icons.music_note,
                        label: 'Music',
                        onTap: () => Navigator.pushNamed(context, '/music'),
                      ),
                      _RechargePill(
                        icon: Icons.record_voice_over,
                        label: 'Affirmations',
                        onTap: () => Navigator.pushNamed(context, '/affirmations'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12), // Reduced bottom spacing
        ],
      ),
    );
  }
}

class _RechargePill extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  const _RechargePill({required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: _Palette.soft,
            child: Icon(icon, color: _Palette.primary, size: 26),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: _Palette.subtext)),
        ],
      ),
    );
  }
}

/* ---------- Floating Chatbot Widget ---------- */
class FloatingChatWidget extends StatelessWidget {
  final VoidCallback onTap;
  const FloatingChatWidget({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 64,
        height: 64,
        decoration: const BoxDecoration(
          color: Color(0xFF25D366),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: const Center(
          child: Icon(Icons.headset_mic, size: 28, color: Colors.white),
        ),
      ),
    );
  }
}

/* ---------- History Center Page ---------- */
// HistoryCenterPage moved to a dedicated file: lib/pages/history_center_page.dart









































// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

// void main() {
//   runApp(const SoulSupportApp());
// }

// class SoulSupportApp extends StatelessWidget {
//   const SoulSupportApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Soul Support',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         colorSchemeSeed: const Color(0xFF6C63FF),
//         brightness: Brightness.light,
//         scaffoldBackgroundColor: Colors.white,
//       ),
//       initialRoute: '/login',
//       routes: {
//         '/login': (_) => const LoginPage(),
//         '/signup': (_) => const SignUpPage(),
//         '/forgot': (_) => const ForgotPasswordPage(), 
//       },
//     );
//   }
// }

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _userCtrl = TextEditingController(); // email or phone
//   final _passCtrl = TextEditingController();
//   bool _obscure = true;
//   bool _hasPasswordText = false;

//   @override
//   void initState() {
//     super.initState();
//     _passCtrl.addListener(() {
//       setState(() {
//         _hasPasswordText = _passCtrl.text.isNotEmpty;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _userCtrl.dispose();
//     _passCtrl.dispose();
//     super.dispose();
//   }

//   String? _validateUser(String? v) {
//     if (v == null || v.trim().isEmpty) return 'Enter email or phone number';
//     final s = v.trim();
//     final isEmail = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(s);
//     final isPhone = RegExp(r'^[0-9+()\-\s]{7,}$').hasMatch(s);
//     if (!isEmail && !isPhone) return 'Enter a valid email or phone';
//     return null;
//   }

//   String? _validatePassword(String? v) {
//     if (v == null || v.isEmpty) return 'Enter your password';
//     if (v.length < 6) return 'Password must be at least 6 characters';
//     return null;
//   }

//   void _submit() {
//     if (_formKey.currentState!.validate()) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Logged in (demo)')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     return Scaffold(
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24),
//           child: ConstrainedBox(
//             constraints: BoxConstraints(maxWidth: size.width > 500 ? 420 : 500),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 Card(
//                   elevation: 1,
//                   clipBehavior: Clip.antiAlias,
//                   child: Padding(
//                     padding: const EdgeInsets.all(20),
//                     child: Form(
//                       key: _formKey,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.stretch,
//                         children: [
//                           // Logo inside the same card
//                           Semantics(
//                             label: 'Soul Support logo',
//                             child: Padding(
//                               padding: const EdgeInsets.only(bottom: 16),
//                               child: Image.asset(
//                                 'macos/Flutter/images/image2.jpg', // update if needed
//                                 height: 140,
//                                 fit: BoxFit.contain,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 8),

//                           TextFormField(
//                             controller: _userCtrl,
//                             keyboardType: TextInputType.emailAddress,
//                             decoration: const InputDecoration(
//                               labelText: 'Email or phone number',
//                               prefixIcon: Icon(Icons.person_outline),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.all(Radius.circular(25)),
//                               ),
//                               enabledBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.all(Radius.circular(25)),
//                                 borderSide: BorderSide(color: Colors.grey),
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.all(Radius.circular(25)),
//                                 borderSide: BorderSide(color: Colors.blue, width: 2),
//                               ),
//                             ),
//                             validator: _validateUser,
//                           ),
//                           const SizedBox(height: 16),
//           TextFormField(
//             controller: _passCtrl,
//             obscureText: _obscure,
//             decoration: InputDecoration(
//               labelText: 'Password',
//               prefixIcon: const Icon(Icons.lock_outline),
//               border: const OutlineInputBorder(
//                 borderRadius: BorderRadius.all(Radius.circular(25)),
//               ),

//               enabledBorder: const OutlineInputBorder(
//                 borderRadius: BorderRadius.all(Radius.circular(25)),
//                 borderSide: BorderSide(color: Colors.grey),
//               ),
//               focusedBorder: const OutlineInputBorder(
//                 borderRadius: BorderRadius.all(Radius.circular(25)),
//                 borderSide: BorderSide(color: Colors.blue, width: 2),
//               ),
//               suffixIcon: _hasPasswordText ? IconButton(
//                 onPressed: () => setState(() => _obscure = !_obscure),
//                 icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
//               ) : null,
//             ),
//             validator: _validatePassword,
//           ),
//                           const SizedBox(height: 8),
//                           Align(
//                             alignment: Alignment.centerRight,
//                             child: TextButton(
//                               onPressed: () => Navigator.pushNamed(context, '/forgot'),
//                               child: const Text('Forgot password?'),
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           FilledButton.icon(
//                             onPressed: _submit,
//                             icon: const Icon(Icons.login),
//                             label: const Text('Sign in'),
//                           ),
//                           const SizedBox(height: 12),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               const Text("Don't have an account?"),
//                               TextButton(
//                                 onPressed: () => Navigator.pushNamed(context, '/signup'),
//                                 child: const Text('Sign up'),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class SignUpPage extends StatefulWidget {
//   const SignUpPage({super.key});

//   @override
//   State<SignUpPage> createState() => _SignUpPageState();
// }

// class _SignUpPageState extends State<SignUpPage> {
//   int _currentStep = 0;

//   // Step 0: Basic info
//   final _basicFormKey = GlobalKey<FormState>();
//   final _firstCtrl = TextEditingController();
//   final _middleCtrl = TextEditingController();
//   final _lastCtrl = TextEditingController();
//   final _ageCtrl = TextEditingController();
//   final _phoneCtrl = TextEditingController();
//   final _emailCtrl = TextEditingController();

//   final List<String> _genders = const ['Male', 'Female', 'Other', 'Prefer not to say'];
//   String? _selectedGender;

//   // Country shortcuts with dial codes (e.g., IN (+91))
//   final List<Map<String, String>> _dialCodes = const [ 
//     {'country': 'US', 'code': '+1'},
//     {'country': 'UK', 'code': '+44'},
//     {'country': 'AU', 'code': '+61'},
//     {'country': 'IN', 'code': '+91'},
//     {'country': 'AE', 'code': '+971'},
//   ];
//   Map<String, String> _selectedDial = const {'country': 'IN', 'code': '+91'};
//   String get fullPhone => '${_selectedDial['code']} ${_phoneCtrl.text.trim()}';

//   // Step 1: OTP
//   final _otpFormKey = GlobalKey<FormState>();
//   final _otpCtrl = TextEditingController();
//   bool _otpSent = false;
//   bool _otpVerified = false;
//   String _mockOtp = '123456'; // Demo only
  

//   // Step 2: Password + Terms
//   final _passwordFormKey = GlobalKey<FormState>();
//   final _passCtrl = TextEditingController();
//   final _confirmCtrl = TextEditingController();
//   bool _agree = false;
//   bool _obscure1 = true;
//   bool _obscure2 = true;
//   bool _hasPasswordText1 = false;
//   bool _hasPasswordText2 = false;

//   @override
//   void initState() {
//     super.initState();
//     _passCtrl.addListener(() {
//       setState(() {
//         _hasPasswordText1 = _passCtrl.text.isNotEmpty;
//       });
//     });
//     _confirmCtrl.addListener(() {
//       setState(() {
//         _hasPasswordText2 = _confirmCtrl.text.isNotEmpty;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _firstCtrl.dispose();
//     _middleCtrl.dispose();
//     _lastCtrl.dispose();
//     _ageCtrl.dispose();
//     _phoneCtrl.dispose();
//     _emailCtrl.dispose();
//     _otpCtrl.dispose();
//     _passCtrl.dispose();
//     _confirmCtrl.dispose();
//     super.dispose();
//   }

//   void _sendOtp() {
//     if (_basicFormKey.currentState!.validate()) {
//       setState(() {
//         _otpSent = true;
//         _currentStep = 1;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('OTP sent to email (demo: 123456)')),
//       );
//     }
//   }

//   void _verifyOtp() {
//     if (_otpFormKey.currentState!.validate()) {
//       if (_otpCtrl.text.trim() == _mockOtp) {
//         _handleVerified();
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Invalid OTP')),
//         );
//       }
//     }
//   }

//   void _handleVerified() {
//     setState(() => _otpVerified = true);
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(content: Text('Email verified')),
//     );
//   }

//   void _completeSignup() {
//     if (!_otpVerified) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please verify your email OTP first')),
//       );
//       return;
//     }
//     if (_passwordFormKey.currentState!.validate()) {
//       if (!_agree) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('You must agree to Terms & Privacy')),
//         );
//         return;
//       }
//       final fullName = [
//         _firstCtrl.text.trim(),
//         _lastCtrl.text.trim(),
//       ].where((s) => s.isNotEmpty).join(' ');
//       final payloadPhone = fullPhone;

//       // TODO: call backend API with fullName, payloadPhone, _emailCtrl.text, _passCtrl.text
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Account created for $fullName (phone: $payloadPhone) (demo)')),
//       );
//       Navigator.pop(context);
//     }
//   }

//   // ===== Validators =====
//   String? _validateFirst(String? v) {
//     if (v == null || v.trim().isEmpty) return 'Enter first name';
//     if (v.trim().length < 2) return 'Too short';
//     return null;
//   }

//   String? _validateLast(String? v) {
//     if (v == null || v.trim().isEmpty) return 'Enter last name';
//     if (v.trim().length < 2) return 'Too short';
//     return null;
//   }

//   String? _validatePhone(String? v) {
//     if (v == null || v.trim().isEmpty) return 'Enter phone number';
//     final cleaned = v.replaceAll(RegExp(r'[^0-9]'), '');
//     if (cleaned.length < 6) return 'Enter a valid phone number';
//     return null;
//   }

//   String? _validateAge(String? v) {
//     if (v == null || v.trim().isEmpty) return 'Enter your age';
//     final n = int.tryParse(v.trim());
//     if (n == null) return 'Enter a valid age';
//     if (n <= 0 || n > 120) return 'Enter a realistic age';
//     return null;
//   }

//   String? _validateEmail(String? v) {
//     if (v == null || v.trim().isEmpty) return 'Enter your email';
//     final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
//     return ok ? null : 'Enter a valid email';
//   }

//   String? _validateOtp(String? v) {
//     if (!_otpSent) return 'Tap "Send OTP" first';
//     if (v == null || v.trim().isEmpty) return 'Enter the OTP';
//     if (v.trim().length != 6) return 'OTP must be 6 digits';
//     return null;
//   }

//   String? _validatePassword(String? v) {
//     if (v == null || v.isEmpty) return 'Enter a password';
//     if (v.length < 8) return 'Use at least 8 characters';
//     if (!RegExp(r'[A-Z]').hasMatch(v)) return 'Add at least 1 uppercase letter';
//     if (!RegExp(r'[0-9]').hasMatch(v)) return 'Add at least 1 number';
//     return null;
//   }

//   String? _validateConfirm(String? v) {
//     if (v == null || v.isEmpty) return 'Confirm your password';
//     if (v != _passCtrl.text) return 'Passwords do not match';
//     return null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final steps = <Step>[
//       Step(
//         title: const Text('Basic info'),
//         isActive: _currentStep >= 0,
//         state: _currentStep > 0 ? StepState.complete : StepState.indexed,
//         content: Form(
//           key: _basicFormKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: _firstCtrl,
//                 textInputAction: TextInputAction.next,
//                 textCapitalization: TextCapitalization.words,
//                 decoration: const InputDecoration(
//                   labelText: 'First name',
//                   prefixIcon: Icon(Icons.badge_outlined),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                   ),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.grey),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.blue, width: 2),
//                   ),
//                 ),
//                 validator: _validateFirst,
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _middleCtrl,
//                 textInputAction: TextInputAction.next,
//                 textCapitalization: TextCapitalization.words,
//                 decoration: const InputDecoration(
//                   labelText: 'Middle name',
//                   prefixIcon: Icon(Icons.badge_outlined),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                   ),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.grey),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.blue, width: 2),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _lastCtrl,
//                 textInputAction: TextInputAction.next,
//                 textCapitalization: TextCapitalization.words,
//                 decoration: const InputDecoration(
//                   labelText: 'Last name',
//                   prefixIcon: Icon(Icons.badge_outlined),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                   ),
//                   enabledBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.grey),
//                   ),
//                   focusedBorder: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.blue, width: 2),
//                   ),
//                 ),
//                 validator: _validateLast,
//               ),
//               const SizedBox(height: 12),

//               // Age and Gender row (responsive)
//               LayoutBuilder(
//                 builder: (context, constraints) {
//                   // On narrow screens stack vertically, otherwise place side-by-side with flexible widths
//                   if (constraints.maxWidth < 420) {
//                     return Column(
//                       children: [
//                         TextFormField(
//                           controller: _ageCtrl,
//                           keyboardType: TextInputType.number,
//                           inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//                           textInputAction: TextInputAction.next,
//                           decoration: const InputDecoration(
//                             labelText: 'Age',
//                             prefixIcon: Icon(Icons.cake_outlined),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.grey),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.blue, width: 2),
//                             ),
//                           ),
//                           validator: _validateAge,
//                         ),
//                         const SizedBox(height: 12),
//                         DropdownButtonFormField<String?>(
//                           value: _selectedGender,
//                           decoration: const InputDecoration(
//                             labelText: 'Gender',
//                             prefixIcon: Icon(Icons.transgender_outlined),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.grey),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.blue, width: 2),
//                             ),
//                           ),
//                           items: _genders.map((g) => DropdownMenuItem<String>(value: g, child: Text(g))).toList(),
//                           onChanged: (v) => setState(() => _selectedGender = v),
//                           validator: (v) => (v == null || v.isEmpty) ? 'Select gender' : null,
//                         ),
//                       ],
//                     );
//                   }

//                   return Row(
//                     children: [
//                       Flexible(
//                         flex: 1,
//                         child: TextFormField(
//                           controller: _ageCtrl,
//                           keyboardType: TextInputType.number,
//                           inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//                           textInputAction: TextInputAction.next,
//                           decoration: const InputDecoration(
//                             labelText: 'Age',
//                             prefixIcon: Icon(Icons.cake_outlined),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.grey),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.blue, width: 2),
//                             ),
//                           ),
//                           validator: _validateAge,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Flexible(
//                         flex: 2,
//                         child: DropdownButtonFormField<String?>(
//                           value: _selectedGender,
//                           decoration: const InputDecoration(
//                             labelText: 'Gender',
//                             prefixIcon: Icon(Icons.transgender_outlined),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.grey),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.blue, width: 2),
//                             ),
//                           ),
//                           items: _genders.map((g) => DropdownMenuItem<String>(value: g, child: Text(g))).toList(),
//                           onChanged: (v) => setState(() => _selectedGender = v),
//                           validator: (v) => (v == null || v.isEmpty) ? 'Select gender' : null,
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               ),
//               const SizedBox(height: 12),

//               // Country shortcut + phone row (responsive)
//               LayoutBuilder(
//                 builder: (context, constraints) {
//                   // Stack vertically on narrow screens
//                   if (constraints.maxWidth < 420) {
//                     return Column(
//                       children: [
//                         DropdownButtonFormField<Map<String, String>>(
//                           value: _selectedDial,
//                           decoration: const InputDecoration(
//                             labelText: 'Code',
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.grey),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.blue, width: 2),
//                             ),
//                           ),
//                           items: _dialCodes.map((c) {
//                             final label = '${c['country']} (${c['code']})';
//                             return DropdownMenuItem<Map<String, String>>(
//                               value: c,
//                               child: Text(label),
//                             );
//                           }).toList(),
//                           onChanged: (v) => setState(() => _selectedDial = v ?? _selectedDial),
//                         ),
//                         const SizedBox(height: 12),
//                         TextFormField(
//                           controller: _phoneCtrl,
//                           keyboardType: TextInputType.phone,
//                           textInputAction: TextInputAction.next,
//                           decoration: const InputDecoration(
//                             labelText: 'Phone number',
//                             prefixIcon: Icon(Icons.phone_outlined),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.grey),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.blue, width: 2),
//                             ),
//                           ),
//                           validator: _validatePhone,
//                         ),
//                       ],
//                     );
//                   }

//                   // Side-by-side on wider screens
//                   return Row(
//                     children: [
//                       SizedBox(
//                         width: 110,
//                         child: DropdownButtonFormField<Map<String, String>>(
//                             value: _selectedDial,
//                             decoration: const InputDecoration(
//                               labelText: 'Code',
//                               contentPadding: EdgeInsets.symmetric(horizontal: 12),
//                               border: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.grey),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.blue, width: 2),
//                             ),
//                           ),
//                           items: _dialCodes.map((c) {
//                             final label = '${c['country']} (${c['code']})';
//                             return DropdownMenuItem<Map<String, String>>(
//                               value: c,
//                               child: Text(label),
//                             );
//                           }).toList(),
//                           onChanged: (v) => setState(() => _selectedDial = v ?? _selectedDial),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Flexible(
//                         flex: 3,
//                         child: TextFormField(
//                           controller: _phoneCtrl,
//                           keyboardType: TextInputType.phone,
//                           textInputAction: TextInputAction.next,
//                           decoration: const InputDecoration(
//                             labelText: 'Phone number',
//                             prefixIcon: Icon(Icons.phone_outlined),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.grey),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.all(Radius.circular(25)),
//                               borderSide: BorderSide(color: Colors.blue, width: 2),
//                             ),
//                           ),
//                           validator: _validatePhone,
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               ),
//               const SizedBox(height: 12),

//               TextFormField(
//                 controller: _emailCtrl,
//                 keyboardType: TextInputType.emailAddress,
//                 decoration: InputDecoration(
//                   labelText: 'Email',
//                   prefixIcon: const Icon(Icons.alternate_email_outlined),
//                   border: const OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                   ),
//                   enabledBorder: const OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.grey),
//                   ),
//                   focusedBorder: const OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.blue, width: 2),
//                   ),
//                   suffixIcon: InkWell(
//                     onTap: _sendOtp,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
//                       child: Text(
//                         'Send OTP',
//                         style: TextStyle(
//                           color: Theme.of(context).colorScheme.primary,
//                           fontWeight: FontWeight.w600,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 validator: _validateEmail,
//               ),
//             ],
//           ),
//         ),
//       ),
//       Step(
//         title: const Text('Verify email'),
//         isActive: _currentStep >= 1,
//         state: _otpVerified
//             ? StepState.complete
//             : (_currentStep > 1 ? StepState.error : StepState.indexed),
//         content: Form(
//           key: _otpFormKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Text(
//                     'Verify OTP Now',
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: Theme.of(context).colorScheme.onSurface,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     'Enter the 5-Digit Code Sent to You',
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.normal,
//                       color: Theme.of(context).colorScheme.onSurfaceVariant,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               OtpBoxField(
//                 length: 6,
//                 validator: _validateOtp,
//                 onChanged: (v) => _otpCtrl.text = v,
//                 onCompleted: (v) => _otpCtrl.text = v,
//               ),
//               const SizedBox(height: 12),
//               FilledButton(
//                 onPressed: _verifyOtp,
//                 child: const Text('Verify OTP'),
//               ),
//               const SizedBox(height: 12),
//               if (_otpVerified) ...[
//                 const SizedBox(height: 8),
//                 const Text('Email verified. Proceed to set your password.'),
//                 const SizedBox(height: 12),
//                 Align(
//                   alignment: Alignment.centerLeft,
//                   child: FilledButton(
//                     onPressed: () => setState(() => _currentStep = 2),
//                     child: const Text('Next'),
//                   ),
//                 ),
//               ],
//             ],
//           ),
//         ),
//       ),
//       Step(
//         title: const Text('Security & consent'),
//         isActive: _currentStep >= 2,
//         state: StepState.indexed,
//         content: Form(
//           key: _passwordFormKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: _passCtrl,
//                 obscureText: _obscure1,
//                 decoration: InputDecoration(
//                   labelText: 'Password',
//                   prefixIcon: const Icon(Icons.lock_outline),
//                   border: const OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                   ),
//                   enabledBorder: const OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.grey),
//                   ),
//                   focusedBorder: const OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.blue, width: 2),
//                   ),
//                   suffixIcon: _hasPasswordText1 ? IconButton(
//                     onPressed: () => setState(() => _obscure1 = !_obscure1),
//                     icon: Icon(_obscure1 ? Icons.visibility : Icons.visibility_off),
//                   ) : null,
//                 ),
//                 validator: _validatePassword,
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _confirmCtrl,
//                 obscureText: _obscure2,
//                 decoration: InputDecoration(
//                   labelText: 'Confirm password',
//                   prefixIcon: const Icon(Icons.lock_reset_outlined),
//                   border: const OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                   ),
//                   enabledBorder: const OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.grey),
//                   ),
//                   focusedBorder: const OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(25)),
//                     borderSide: BorderSide(color: Colors.blue, width: 2),
//                   ),
//                   suffixIcon: _hasPasswordText2 ? IconButton(
//                     onPressed: () => setState(() => _obscure2 = !_obscure2),
//                     icon: Icon(_obscure2 ? Icons.visibility : Icons.visibility_off),
//                   ) : null,
//                 ),
//                 validator: _validateConfirm,
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Checkbox(
//                     value: _agree,
//                     onChanged: (v) => setState(() => _agree = v ?? false),
//                   ),
//                   Expanded(
//                     child: Wrap(
//                       children: [
//                         const Text('I agree to the '),
//                         _LinkText(
//                           label: 'Terms & Conditions',
//                           onTap: () {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(content: Text('Open Terms URL')),
//                             );
//                           },
//                         ),
//                         const Text(' and '),
//                         _LinkText(
//                           label: 'Privacy Policy',
//                           onTap: () {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(content: Text('Open Privacy URL')),
//                             );
//                           },
//                         ),
//                         const Text('.'),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 12),
//               FilledButton.icon(
//                 onPressed: _completeSignup,
//                 icon: const Icon(Icons.check_circle_outline),
//                 label: const Text('Create account'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ];

//     return Scaffold(
//       appBar: AppBar(title: const Text('Sign up')),
//       body: Stepper(
//         currentStep: _currentStep,
//         onStepContinue: () {
//           if (_currentStep == 0) {
//             if (_basicFormKey.currentState!.validate()) {
//               setState(() => _currentStep = 1);
//             }
//           } else if (_currentStep == 1) {
//             if (_otpVerified) {
//               setState(() => _currentStep = 2);
//             } else {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Verify your OTP to continue')),
//               );
//             }
//           } else if (_currentStep == 2) {
//             _completeSignup();
//           }
//         },
//         onStepCancel: () {
//           if (_currentStep > 0) {
//             setState(() => _currentStep -= 1);
//           } else {
//             Navigator.pop(context);
//           }
//         },
//         // We use in-step buttons; hide default controls.
//         controlsBuilder: (context, details) => const SizedBox.shrink(),
//         steps: steps,
//       ),
//     );
//   }
// }

// class ForgotPasswordPage extends StatefulWidget {
//   const ForgotPasswordPage({super.key});

//   @override
//   State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
// }

// class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
//   // Steps: 0 = enter email & send OTP, 1 = verify OTP, 2 = set new password
//   int _step = 0;

//   final _emailFormKey = GlobalKey<FormState>();
//   final _otpFormKey = GlobalKey<FormState>();
//   final _resetFormKey = GlobalKey<FormState>();

//   final _emailCtrl = TextEditingController();
//   final _otpCtrl = TextEditingController();
//   final _newPassCtrl = TextEditingController();
//   final _confirmPassCtrl = TextEditingController();

//   bool _otpSent = false;
//   bool _otpVerified = false;
//   final String _mockOtp = '654321'; // demo
//   bool _obscureNew = true;
//   bool _obscureConfirm = true;
//   bool _hasNewPasswordText = false;
//   bool _hasConfirmPasswordText = false;

//   @override
//   void initState() {
//     super.initState();
//     _newPassCtrl.addListener(() {
//       setState(() {
//         _hasNewPasswordText = _newPassCtrl.text.isNotEmpty;
//       });
//     });
//     _confirmPassCtrl.addListener(() {
//       setState(() {
//         _hasConfirmPasswordText = _confirmPassCtrl.text.isNotEmpty;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _emailCtrl.dispose();
//     _otpCtrl.dispose();
//     _newPassCtrl.dispose();
//     _confirmPassCtrl.dispose();
//     super.dispose();
//   }

//   String? _validateEmail(String? v) {
//     if (v == null || v.trim().isEmpty) return 'Enter your email';
//     final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
//     return ok ? null : 'Enter a valid email';
//   }

//   String? _validateOtp(String? v) {
//     if (!_otpSent) return 'Tap "Send OTP" first';
//     if (v == null || v.trim().isEmpty) return 'Enter the OTP';
//     if (v.trim().length != 6) return 'OTP must be 6 digits';
//     return null;
//   }

//   String? _validateNewPass(String? v) {
//     if (v == null || v.isEmpty) return 'Enter a new password';
//     if (v.length < 8) return 'Use at least 8 characters';
//     if (!RegExp(r'[A-Z]').hasMatch(v)) return 'Add at least 1 uppercase letter';
//     if (!RegExp(r'[0-9]').hasMatch(v)) return 'Add at least 1 number';
//     return null;
//   }

//   String? _validateConfirmPass(String? v) {
//     if (v == null || v.isEmpty) return 'Confirm your new password';
//     if (v != _newPassCtrl.text) return 'Passwords do not match';
//     return null;
//   }

//   void _sendOtp() {
//     if (_emailFormKey.currentState!.validate()) {
//       // TODO: call backend to send OTP to _emailCtrl.text
//       setState(() {
//         _otpSent = true;
//         _step = 1;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('OTP sent to email (demo: 654321)')),
//       );
//     }
//   }

//   void _verifyOtp() {
//     if (_otpFormKey.currentState!.validate()) {
//       if (_otpCtrl.text.trim() == _mockOtp) {
//         setState(() {
//           _otpVerified = true;
//           _step = 2;
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('OTP verified')),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Invalid OTP')),
//         );
//       }
//     }
//   }

//   void _resetPassword() {
//     if (!_otpVerified) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Verify OTP before resetting password')),
//       );
//       return;
//     }
//     if (_resetFormKey.currentState!.validate()) {
//       // TODO: call backend to reset with _emailCtrl.text and _newPassCtrl.text
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Password updated (demo)')),
//       );
//       Navigator.pop(context);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     Widget content;
//     if (_step == 0) {
//       // Step 0: Enter email & Send OTP
//       content = Form(
//         key: _emailFormKey,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             const Text('Enter your registered email to receive a one-time password (OTP).'),
//             const SizedBox(height: 12),
//             TextFormField(
//               controller: _emailCtrl,
//               decoration: InputDecoration(
//                 labelText: 'Email',
//                 prefixIcon: const Icon(Icons.alternate_email_outlined),
//                 border: const OutlineInputBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(25)),
//                 ),
//                 enabledBorder: const OutlineInputBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(25)),
//                   borderSide: BorderSide(color: Colors.grey),
//                 ),
//                 focusedBorder: const OutlineInputBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(25)),
//                   borderSide: BorderSide(color: Colors.blue, width: 2),
//                 ),
//                 suffixIcon: InkWell(
//                   onTap: _sendOtp,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
//                     child: Text(
//                       'Send OTP',
//                       style: TextStyle(
//                         color: Theme.of(context).colorScheme.primary,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 14,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               validator: _validateEmail,
//             ),
//           ],
//         ),
//       );
//     } else if (_step == 1) {
//       // Step 1: Verify OTP
//       content = Form(
//         key: _otpFormKey,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Text(
//                   'Verify OTP Now',
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   'Enter the 6-Digit Code Sent to You',
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.normal,
//                     color: Theme.of(context).colorScheme.onSurfaceVariant,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//             OtpBoxField(
//               length: 6,
//               validator: _validateOtp,
//               onChanged: (v) => _otpCtrl.text = v,
//               onCompleted: (v) => _otpCtrl.text = v,
//             ),
//             const SizedBox(height: 16),
//             FilledButton(
//               onPressed: _verifyOtp,
//               child: const Text('Verify OTP'),
//             ),
//             const SizedBox(height: 8),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   "Didn't you receive any code? ",
//                   style: TextStyle(
//                     color: Theme.of(context).colorScheme.onSurfaceVariant,
//                     fontSize: 14,
//                   ),
//                 ),
//                 InkWell(
//                   onTap: () {
//                     // allow resend while staying on step 1
//                     _sendOtp();
//                   },
//                   child: Text(
//                     'Resend Code',
//                     style: TextStyle(
//                       color: Theme.of(context).colorScheme.primary,
//                       fontSize: 14,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       );
//     } else {
//       // Step 2: Set new password
//       content = Form(
//         key: _resetFormKey,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             const Text('Create your new password.'),
//             const SizedBox(height: 12),
//             TextFormField(
//               controller: _newPassCtrl,
//               obscureText: _obscureNew,
//               decoration: InputDecoration(
//                 labelText: 'New password',
//                 prefixIcon: const Icon(Icons.lock_outline),
//                 border: const OutlineInputBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(25)),
//                 ),
//                 enabledBorder: const OutlineInputBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(25)),
//                   borderSide: BorderSide(color: Colors.grey),
//                 ),
//                 focusedBorder: const OutlineInputBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(25)),
//                   borderSide: BorderSide(color: Colors.blue, width: 2),
//                 ),
//                 suffixIcon: _hasNewPasswordText ? IconButton(
//                   onPressed: () => setState(() => _obscureNew = !_obscureNew),
//                   icon: Icon(_obscureNew ? Icons.visibility : Icons.visibility_off),
//                 ) : null,
//               ),
//               validator: _validateNewPass,
//             ),
//             const SizedBox(height: 12),
//             TextFormField(
//               controller: _confirmPassCtrl,
//               obscureText: _obscureConfirm,
//               decoration: InputDecoration(
//                 labelText: 'Confirm new password',
//                 prefixIcon: const Icon(Icons.lock_reset_outlined),
//                 border: const OutlineInputBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(25)),
//                 ),
//                 enabledBorder: const OutlineInputBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(25)),
//                   borderSide: BorderSide(color: Colors.grey),
//                 ),
//                 focusedBorder: const OutlineInputBorder(
//                   borderRadius: BorderRadius.all(Radius.circular(25)),
//                   borderSide: BorderSide(color: Colors.blue, width: 2),
//                 ),
//                 suffixIcon: _hasConfirmPasswordText ? IconButton(
//                   onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
//                   icon: Icon(_obscureConfirm ? Icons.visibility : Icons.visibility_off),
//                 ) : null,
//               ),
//               validator: _validateConfirmPass,
//             ),
//             const SizedBox(height: 16),
//             FilledButton.icon(
//               onPressed: _resetPassword,
//               icon: const Icon(Icons.check_circle_outline),
//               label: const Text('Update password'),
//             ),
//           ],
//         ),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(title: const Text('Forgot password')),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24),
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(maxWidth: 480),
//             child: Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: AnimatedSwitcher(
//                   duration: const Duration(milliseconds: 200),
//                   child: content,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _LinkText extends StatelessWidget {
//   final String label;
//   final VoidCallback onTap;
//   const _LinkText({required this.label, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     final color = Theme.of(context).colorScheme.primary;
//     return InkWell(
//       onTap: onTap,
//       child: Text(
//         label,
//         style: TextStyle(
//           color: color,
//           decoration: TextDecoration.underline,
//           decorationColor: color,
//           fontWeight: FontWeight.w600,
//         ),
//       ),
//     );
//   }
// }

// class OtpBoxField extends StatefulWidget {
//   final int length;
//   final FormFieldValidator<String>? validator;
//   final ValueChanged<String>? onChanged;
//   final ValueChanged<String>? onCompleted;

//   const OtpBoxField({
//     super.key,
//     this.length = 6,
//     this.validator,
//     this.onChanged,
//     this.onCompleted,
//   });

//   @override
//   State<OtpBoxField> createState() => _OtpBoxFieldState();
// }

// class _OtpBoxFieldState extends State<OtpBoxField> {
//   late final List<TextEditingController> _controllers;
//   late final List<FocusNode> _focusNodes;
//   late final List<String> _lastValues;

//   @override
//   void initState() {
//     super.initState();
//     _controllers = List.generate(widget.length, (_) => TextEditingController());
//     _focusNodes = List.generate(widget.length, (_) => FocusNode());
//     _lastValues = List.generate(widget.length, (_) => '');
//   }

//   @override
//   void dispose() {
//     for (final c in _controllers) c.dispose();
//     for (final f in _focusNodes) f.dispose();
//     super.dispose();
//   }

//   void _handleChange(FormFieldState<String> fieldState, int index, String value) {
//     final joined = _controllers.map((c) => c.text).join();
//     fieldState.didChange(joined);
//     widget.onChanged?.call(joined);

//     final was = _lastValues[index];
//     if (value.isNotEmpty && value.length == 1) {
//       // move right on entry
//       if (index < widget.length - 1) {
//         _focusNodes[index + 1].requestFocus();
//       } else {
//         _focusNodes[index].unfocus();
//       }
//     } else if (value.isEmpty && was.isNotEmpty && index > 0) {
//       // backspace that cleared this box -> move left
//       _focusNodes[index - 1].requestFocus();
//       _controllers[index - 1].selection = TextSelection.collapsed(
//         offset: _controllers[index - 1].text.length,
//       );
//     }
//     _lastValues[index] = value;

//     if (joined.length == widget.length) {
//       widget.onCompleted?.call(joined);
//     }
//   }

  

//   @override
//   Widget build(BuildContext context) {
//     final borderRadius = BorderRadius.circular(8); // Changed from 25 to 8 for box-like appearance
//     final errorStyle = TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 12);

//     return FormField<String>(
//       validator: widget.validator,
//       builder: (fieldState) {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: List.generate(widget.length, (i) {
//                 return SizedBox(
//                   width: 48,
//                   height: 56,
//                   child: Focus(
//                     onKeyEvent: (node, event) {
//                       if (event is KeyDownEvent &&
//                           event.logicalKey == LogicalKeyboardKey.backspace) {
//                         if (_controllers[i].text.isEmpty && i > 0) {
//                           // Empty box: move to previous box and clear it
//                           _focusNodes[i - 1].requestFocus();
//                           Future.microtask(() {
//                             _controllers[i - 1].clear();
//                             _controllers[i - 1].selection = TextSelection.collapsed(offset: 0);
//                             final joined = _controllers.map((c) => c.text).join();
//                             fieldState.didChange(joined);
//                             widget.onChanged?.call(joined);
//                           });
//                           return KeyEventResult.handled;
//                         }
//                       }
//                       return KeyEventResult.ignored;
//                     },
//                     child: TextField(
//                       focusNode: _focusNodes[i],
//                       controller: _controllers[i],
//                       textAlign: TextAlign.center,
//                       style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//                       maxLength: 1,
//                       keyboardType: TextInputType.number,
//                       inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//                       decoration: InputDecoration(
//                         counterText: '',
//                         contentPadding: EdgeInsets.zero,
//                         border: OutlineInputBorder(borderRadius: borderRadius),
//                         enabledBorder: OutlineInputBorder(
//                           borderRadius: borderRadius,
//                           borderSide: const BorderSide(color: Colors.grey),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: borderRadius,
//                           borderSide: const BorderSide(color: Colors.blue, width: 2),
//                         ),
//                       ),
//                       onChanged: (v) => _handleChange(fieldState, i, v),
//                     ),
//                   ),
//                 );
//               }),
//             ),
//             if (fieldState.hasError)
//               Padding(
//                 padding: const EdgeInsets.only(top: 6),
//                 child: Text(fieldState.errorText!, style: errorStyle),
//               ),
//           ],
//         );
//       },
//     );
//   }
// }