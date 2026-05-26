import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Definition of recognition feed item types
enum FeedItemType { peerAppreciation, achievement, celebration }

class FeedItem {
  final FeedItemType type;
  final String senderName;
  final String senderAvatar;
  final String receiverName;
  final String receiverAvatar;
  final String message;
  final String timeAgo;
  final String? badgeName;
  final IconData? badgeIcon;
  final int likesCount;
  final List<String> comments;
  final Map<String, int> reactions; // e.g. {'👏': 12, '❤️': 8}
  final String? milestoneDetail;
  final String? celebrationType; // e.g. "Work Anniversary", "Birthday"

  FeedItem({
    required this.type,
    required this.senderName,
    required this.senderAvatar,
    required this.receiverName,
    required this.receiverAvatar,
    required this.message,
    required this.timeAgo,
    this.badgeName,
    this.badgeIcon,
    required this.likesCount,
    required this.comments,
    required this.reactions,
    this.milestoneDetail,
    this.celebrationType,
  });
}

class RecognitionScreen extends StatefulWidget {
  const RecognitionScreen({super.key});

  @override
  State<RecognitionScreen> createState() => _RecognitionScreenState();
}

class _RecognitionScreenState extends State<RecognitionScreen> with TickerProviderStateMixin {
  bool _showTopGivers = true;
  
  // Confetti Particle System State
  final List<ConfettiParticle> _particles = [];
  late AnimationController _confettiController;

  // New Joinees Data
  final List<Map<String, String>> _newJoinees = [
    {
      'name': 'Alex Rivera',
      'role': 'Product Designer',
      'fact': 'Has a pet parrot named Pixel.',
      'avatar': 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?auto=format&fit=crop&q=80&w=200',
    },
    {
      'name': 'Maya Patel',
      'role': 'Software Engineer',
      'fact': 'Can solve a Rubik\'s cube in 15 seconds.',
      'avatar': 'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&q=80&w=200',
    },
    {
      'name': 'Jordan Kim',
      'role': 'Data Analyst',
      'fact': 'Collects vintage mechanical keyboards.',
      'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&q=80&w=200',
    },
  ];

  // Leaderboard data
  final List<Map<String, dynamic>> _topGivers = [
    {'name': 'Marcus Aurelius', 'score': 340, 'rank': 1, 'avatar': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&q=80&w=100'},
    {'name': 'Sarah Jenkins', 'score': 290, 'rank': 2, 'avatar': 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&q=80&w=100'},
    {'name': 'Daniel Craig', 'score': 210, 'rank': 3, 'avatar': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&q=80&w=100'},
  ];

  final List<Map<String, dynamic>> _topReceivers = [
    {'name': 'Emma Watson', 'score': 450, 'rank': 1, 'avatar': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=100'},
    {'name': 'Lucas Thorne', 'score': 380, 'rank': 2, 'avatar': 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&q=80&w=100'},
    {'name': 'Zoe Kravitz', 'score': 310, 'rank': 3, 'avatar': 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&q=80&w=100'},
  ];

  // Combined Recognition Feed
  final List<FeedItem> _feedItems = [
    FeedItem(
      type: FeedItemType.peerAppreciation,
      senderName: 'Marcus Aurelius',
      senderAvatar: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&q=80&w=100',
      receiverName: 'Emma Watson',
      receiverAvatar: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=100',
      message: 'Huge thanks to Emma for going above and beyond to polish the client deliverables. The animations feel incredibly premium and elevate the entire experience! 🚀',
      timeAgo: '1h ago',
      badgeName: 'Top Collaborator',
      badgeIcon: Icons.handshake,
      likesCount: 15,
      comments: ['Totally agreed, Emma is a wizard!', 'Well deserved!'],
      reactions: {'👏': 8, '❤️': 6, '🔥': 4},
    ),
    FeedItem(
      type: FeedItemType.achievement,
      senderName: 'System',
      senderAvatar: '',
      receiverName: 'Lucas Thorne',
      receiverAvatar: 'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&q=80&w=100',
      message: 'Lucas Thorne has successfully delivered the soundproofing project for the new collaboration hub. Excellent leadership and operational efficiency!',
      timeAgo: '4h ago',
      milestoneDetail: 'Project Milestone - Collaboration Zone soundproofing completed',
      badgeName: 'Innovation Award',
      badgeIcon: Icons.military_tech,
      likesCount: 32,
      comments: ['The new acoustic panels look amazing!', 'Great job leading this Lucas.'],
      reactions: {'👏': 18, '💡': 5, '🏆': 7},
    ),
    FeedItem(
      type: FeedItemType.celebration,
      senderName: 'HR Connect',
      senderAvatar: '',
      receiverName: 'Zoe Kravitz',
      receiverAvatar: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&q=80&w=100',
      message: 'Wishing Zoe a fantastic 3-year Work Anniversary today! Thank you for your leadership, design passion, and being an incredible pillar of our group. 🎉🥳',
      timeAgo: 'Yesterday',
      celebrationType: 'Work Anniversary (3 Years)',
      likesCount: 45,
      comments: ['Happy work anniversary Zoe!', 'Amazing 3 years, here is to many more!', 'Congratulations!'],
      reactions: {'🎉': 24, '🎂': 12, '❤️': 15},
    ),
  ];

  @override
  void initState() {
    super.initState();
    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..addListener(() {
        if (_particles.isNotEmpty) {
          setState(() {
            for (var particle in _particles) {
              particle.update();
            }
            // Remove particles that are off screen
            _particles.removeWhere((p) => p.y > 800 || p.opacity <= 0);
          });
        }
      });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _triggerConfetti() {
    final random = Random();
    _particles.clear();
    // Generate 60 colorful particles
    for (int i = 0; i < 60; i++) {
      _particles.add(
        ConfettiParticle(
          x: 100.0 + random.nextDouble() * 200.0,
          y: 400.0 + random.nextDouble() * 100.0,
          color: Colors.primaries[random.nextInt(Colors.primaries.length)],
          vx: (random.nextDouble() - 0.5) * 8.0,
          vy: -6.0 - random.nextDouble() * 12.0,
          radius: 4.0 + random.nextDouble() * 5.0,
        ),
      );
    }
    _confettiController.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          // Main Scrollable Feed
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Employee of the Month poster card
                _buildEmployeeOfTheMonthCard(theme),
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 2. Leaderboard podium strip
                      _buildLeaderboardStrip(theme),
                      const SizedBox(height: 28),
                      
                      // 3. New Joinee Carousel
                      _buildNewJoineeCarousel(theme),
                      const SizedBox(height: 28),
                      
                      // Title for Peer Appreciations feed
                      Text(
                        'Appreciation Feed',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      
                      // 4. Feeds: Peer Appreciations, Achievements, Celebrations
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _feedItems.length,
                        separatorBuilder: (context, idx) => const SizedBox(height: 16),
                        itemBuilder: (context, idx) {
                          final item = _feedItems[idx];
                          switch (item.type) {
                            case FeedItemType.peerAppreciation:
                              return _buildPeerAppreciationCard(item, theme);
                            case FeedItemType.achievement:
                              return _buildAchievementCard(item, theme);
                            case FeedItemType.celebration:
                              return _buildCelebrationCard(item, theme);
                          }
                        },
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Confetti Particle Paint Overlay
          if (_particles.isNotEmpty)
            IgnorePointer(
              child: CustomPaint(
                size: Size.infinite,
                painter: ConfettiPainter(particles: _particles),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmployeeOfTheMonthCard(ThemeData theme) {
    return Container(
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primaryContainer.withOpacity(0.9),
            theme.colorScheme.secondary.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Background graphic pattern
          Positioned.fill(
            child: Opacity(
              opacity: 0.15,
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1557683316-973673baf926?auto=format&fit=crop&q=80&w=600',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
          
          // Employee of Month Contents
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 16.0, 20.0, 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.workspace_premium,
                          color: theme.colorScheme.onSecondaryContainer,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'EMPLOYEE OF THE MONTH',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.onSecondaryContainer,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          image: const DecorationImage(
                            image: NetworkImage(
                              'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&q=80&w=200',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Zoe Kravitz',
                              style: GoogleFonts.manrope(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              'Senior UI/UX Designer',
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.9),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Product & Engineering Dept.',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '"Zoe demonstrated unparalleled innovation in driving the complete UI overhaul and mentoring the junior designers. Her energy is infectious!"',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardStrip(ThemeData theme) {
    final list = _showTopGivers ? _topGivers : _topReceivers;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Leaderboard',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            
            // Toggle givers vs receivers
            Container(
              height: 32,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceVariant.withOpacity(0.3),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _showTopGivers = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: _showTopGivers ? theme.colorScheme.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        'Givers',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: _showTopGivers ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.6),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => setState(() => _showTopGivers = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: !_showTopGivers ? theme.colorScheme.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        'Receivers',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: !_showTopGivers ? Colors.white : theme.colorScheme.onSurface.withOpacity(0.6),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
        const SizedBox(height: 12),
        
        // Podium strip
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: list.length,
            itemBuilder: (context, idx) {
              final user = list[idx];
              final int rank = user['rank'];
              Color rankColor = Colors.grey;
              if (rank == 1) rankColor = const Color(0xFFFFD700); // Gold
              if (rank == 2) rankColor = const Color(0xFFC0C0C0); // Silver
              if (rank == 3) rankColor = const Color(0xFFCD7F32); // Bronze

              return Container(
                width: 160,
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.cardTheme.color ?? theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: theme.colorScheme.outlineVariant.withOpacity(0.5),
                  ),
                ),
                child: Row(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundImage: NetworkImage(user['avatar']),
                        ),
                        Positioned(
                          right: -4,
                          bottom: -4,
                          child: CircleAvatar(
                            radius: 9,
                            backgroundColor: rankColor,
                            child: Text(
                              '$rank',
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            user['name'],
                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${user['score']} Pts',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildNewJoineeCarousel(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Warm Welcomes',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 175,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _newJoinees.length,
            itemBuilder: (context, idx) {
              final hire = _newJoinees[idx];
              return Container(
                width: 260,
                margin: const EdgeInsets.only(right: 14),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: theme.colorScheme.secondary.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: theme.colorScheme.secondary.withOpacity(0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundImage: NetworkImage(hire['avatar']!),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                hire['name']!,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                              ),
                              Text(
                                hire['role']!,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: theme.brightness == Brightness.dark
                              ? theme.colorScheme.surface
                              : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Fact: ${hire['fact']}',
                          style: TextStyle(
                            fontSize: 11,
                            color: theme.colorScheme.onSurface.withOpacity(0.8),
                            fontStyle: FontStyle.italic,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () {
                        _triggerConfetti();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Sent welcome appreciation to ${hire['name']}!'),
                            backgroundColor: theme.colorScheme.secondary,
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.secondary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        minimumSize: Size.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.volunteer_activism, size: 14),
                          SizedBox(width: 6),
                          Text('Welcome Him/Her', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPeerAppreciationCard(FeedItem item, ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Sender / Receiver header
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: NetworkImage(item.senderAvatar),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 13,
                        color: theme.colorScheme.onSurface,
                      ),
                      children: [
                        TextSpan(
                          text: item.senderName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: ' appreciated ',
                          style: TextStyle(color: theme.colorScheme.onSurface.withOpacity(0.6)),
                        ),
                        TextSpan(
                          text: item.receiverName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
                Text(
                  item.timeAgo,
                  style: TextStyle(fontSize: 10, color: theme.colorScheme.outline),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Badge tag
            if (item.badgeName != null)
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.badgeIcon ?? Icons.military_tech,
                        size: 14,
                        color: theme.colorScheme.onSecondaryContainer,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item.badgeName!,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 10),
            
            // Message
            Text(
              item.message,
              style: TextStyle(
                fontSize: 13,
                color: theme.colorScheme.onSurface.withOpacity(0.9),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 14),
            
            // Social action row (reactions + comments count)
            Row(
              children: [
                // Render custom emoji reactions
                Wrap(
                  spacing: 4,
                  children: item.reactions.entries.map((entry) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceVariant.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: theme.colorScheme.outlineVariant.withOpacity(0.3),
                        ),
                      ),
                      child: Text(
                        '${entry.key} ${entry.value}',
                        style: const TextStyle(fontSize: 10),
                      ),
                    );
                  }).toList(),
                ),
                const Spacer(),
                Icon(
                  Icons.chat_bubble_outline_rounded,
                  size: 14,
                  color: theme.colorScheme.onSurface.withOpacity(0.5),
                ),
                const SizedBox(width: 4),
                Text(
                  '${item.comments.length} Comments',
                  style: TextStyle(
                    fontSize: 11,
                    color: theme.colorScheme.onSurface.withOpacity(0.5),
                  ),
                ),
              ],
            ),
            
            // Small expandable comments preview
            if (item.comments.isNotEmpty) ...[
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: item.comments.map((comment) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      '• $comment',
                      style: TextStyle(
                        fontSize: 11,
                        color: theme.colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                  );
                }).toList(),
              )
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementCard(FeedItem item, ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: theme.cardTheme.color ?? theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFFFD700), // Gold Accent Border
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFD700).withOpacity(0.08),
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Gold Title Header
            Row(
              children: [
                const Icon(
                  Icons.workspace_premium,
                  color: Color(0xFFFFD700),
                  size: 24,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Achievement Unlocked!',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFC5A000),
                        ),
                      ),
                      Text(
                        item.milestoneDetail ?? 'Outstanding Work',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Text(
                  item.timeAgo,
                  style: TextStyle(fontSize: 10, color: theme.colorScheme.outline),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Achievement description
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(item.receiverAvatar),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.receiverName,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.message,
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.colorScheme.onSurface.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            
            // Reaction row
            Row(
              children: [
                Wrap(
                  spacing: 4,
                  children: item.reactions.entries.map((entry) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceVariant.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${entry.key} ${entry.value}',
                        style: const TextStyle(fontSize: 10),
                      ),
                    );
                  }).toList(),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.celebration, size: 16, color: Color(0xFFC5A000)),
                  label: const Text(
                    'Celebrate',
                    style: TextStyle(color: Color(0xFFC5A000), fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCelebrationCard(FeedItem item, ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        color: theme.cardTheme.color ?? theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.secondary.withOpacity(0.3),
        ),
      ),
      child: Stack(
        children: [
          // Balloon overlay graphics
          Positioned(
            right: 0,
            bottom: 0,
            child: Opacity(
              opacity: 0.08,
              child: Image.network(
                'https://images.unsplash.com/photo-1530103862676-de8c9debad1d?auto=format&fit=crop&q=80&w=100',
                width: 80,
                height: 80,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Celebration header
                Row(
                  children: [
                    Icon(
                      Icons.cake_rounded,
                      color: theme.colorScheme.secondary,
                      size: 22,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item.celebrationType ?? 'Celebration',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.secondary,
                        ),
                      ),
                    ),
                    Text(
                      item.timeAgo,
                      style: TextStyle(fontSize: 10, color: theme.colorScheme.outline),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Content with user
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(item.receiverAvatar),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.receiverName,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.message,
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.colorScheme.onSurface.withOpacity(0.8),
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                
                // Reaction actions
                Row(
                  children: [
                    Wrap(
                      spacing: 4,
                      children: item.reactions.entries.map((entry) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surfaceVariant.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${entry.key} ${entry.value}',
                            style: const TextStyle(fontSize: 10),
                          ),
                        );
                      }).toList(),
                    ),
                    const Spacer(),
                    OutlinedButton.icon(
                      onPressed: () {
                        _triggerConfetti();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Appreciation wish sent!')),
                        );
                      },
                      icon: const Icon(Icons.favorite, size: 14),
                      label: const Text('Congratulate'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        minimumSize: Size.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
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
}

// Custom simple Confetti Particle Class
class ConfettiParticle {
  double x;
  double y;
  double vx;
  double vy;
  double radius;
  double opacity = 1.0;
  Color color;
  final double gravity = 0.5;

  ConfettiParticle({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.radius,
    required this.color,
  });

  void update() {
    x += vx;
    y += vy;
    vy += gravity;
    opacity -= 0.015;
  }
}

// Confetti Overlay Painter
class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> particles;

  ConfettiPainter({required this.particles});

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      if (particle.opacity <= 0) continue;
      final paint = Paint()
        ..color = particle.color.withOpacity(particle.opacity.clamp(0.0, 1.0))
        ..style = PaintingStyle.fill;
      
      canvas.drawCircle(Offset(particle.x, particle.y), particle.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
