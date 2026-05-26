import 'package:flutter/material.dart';

class UpdatesScreen extends StatefulWidget {
  const UpdatesScreen({super.key});

  @override
  State<UpdatesScreen> createState() => _UpdatesScreenState();
}

class _UpdatesScreenState extends State<UpdatesScreen> {
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Leadership',
    'Business',
    'Departments',
    'Announcements',
    'Milestones'
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Filter strip
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(vertical: 10.0),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              itemCount: _categories.length,
              itemBuilder: (context, idx) {
                final cat = _categories[idx];
                final isSelected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _selectedCategory = cat;
                        });
                      }
                    },
                    selectedColor: theme.colorScheme.primary,
                    disabledColor: theme.colorScheme.surfaceVariant,
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : theme.colorScheme.onSurface.withOpacity(0.8),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                );
              },
            ),
          ),
          
          // Scrollable Feed
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              children: [
                // Today section
                _buildSectionHeader('Today', theme),
                const SizedBox(height: 12),
                
                // Card 1: Leadership Update
                _buildLeadershipCard(theme),
                const SizedBox(height: 16),
                
                // Card 2: Milestone Card (with custom gradient)
                _buildMilestoneCard(theme),
                const SizedBox(height: 16),
                
                // Card 3: Department Update
                _buildDepartmentCard(theme),
                const SizedBox(height: 24),
                
                // This Week section
                _buildSectionHeader('This Week', theme),
                const SizedBox(height: 12),
                
                // Card 4: Announcement Card
                _buildAnnouncementCard(theme),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, ThemeData theme) {
    return Row(
      children: [
        Text(
          title.toUpperCase(),
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.outline,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Divider(
            color: theme.colorScheme.outlineVariant.withOpacity(0.5),
            thickness: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildLeadershipCard(ThemeData theme) {
    return Card(
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 4,
            child: Container(
              color: theme.colorScheme.secondary,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 18,
                          backgroundImage: NetworkImage(
                            'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&q=80&w=100',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Sarah Jenkins',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.secondary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'Leadership',
                                style: TextStyle(
                                  fontSize: 8,
                                  fontWeight: FontWeight.bold,
                                  color: theme.colorScheme.secondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      '2h ago',
                      style: TextStyle(fontSize: 10, color: theme.colorScheme.outline),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Q4 Strategic Focus',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primaryContainer,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'We are shifting our gears toward deep customer integration and expanding our APAC footprint. Our goals for this quarter are ambitious but attainable...',
                  style: TextStyle(
                    fontSize: 13,
                    color: theme.colorScheme.onSurface.withOpacity(0.8),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.favorite_border, size: 20),
                      onPressed: () {},
                    ),
                    const Text('24', style: TextStyle(fontSize: 12)),
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.chat_bubble_outline, size: 20),
                      onPressed: () {},
                    ),
                    const Text('8', style: TextStyle(fontSize: 12)),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMilestoneCard(ThemeData theme) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primaryContainer,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          // Background graphic decoration
          Positioned(
            right: -20,
            top: -20,
            child: Opacity(
              opacity: 0.1,
              child: Icon(
                Icons.stars,
                size: 150,
                color: theme.colorScheme.onPrimary,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.celebration,
                        color: theme.colorScheme.onSecondaryContainer,
                      ),
                    ),
                    Text(
                      '4h ago',
                      style: TextStyle(
                        fontSize: 10,
                        color: theme.colorScheme.onPrimary.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  '10,000 Users Reached!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'A major milestone for our Global Launch team. We\'ve officially crossed the mark across 14 countries.',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withOpacity(0.8),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildAvatarStack(theme),
                    const SizedBox(width: 12),
                    const Text(
                      'Celebrating now',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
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

  Widget _buildAvatarStack(ThemeData theme) {
    final list = ['JD', 'MK', '+42'];
    return Row(
      children: list.map((txt) {
        final idx = list.indexOf(txt);
        return Align(
          widthFactor: 0.7,
          child: CircleAvatar(
            radius: 12,
            backgroundColor: idx == 0
                ? theme.colorScheme.secondaryContainer
                : idx == 1
                    ? theme.colorScheme.tertiaryContainer
                    : Colors.grey[700],
            child: Text(
              txt,
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.bold,
                color: idx == 0 ? theme.colorScheme.onSecondaryContainer : Colors.white,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDepartmentCard(ThemeData theme) {
    return Card(
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 4,
            child: Container(
              color: theme.colorScheme.tertiary,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.tertiary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'MARKETING',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.tertiary,
                        ),
                      ),
                    ),
                    Text(
                      '6h ago',
                      style: TextStyle(fontSize: 10, color: theme.colorScheme.outline),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'New Campaign Assets Live',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primaryContainer,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'The \'Connect 2024\' brand kit is now available in the shared drive. Please ensure all outward-facing decks are updated by Friday.',
                  style: TextStyle(
                    fontSize: 13,
                    color: theme.colorScheme.onSurface.withOpacity(0.8),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.thumb_up_alt_outlined, size: 20),
                      onPressed: () {},
                    ),
                    const Text('12', style: TextStyle(fontSize: 12)),
                    const SizedBox(width: 16),
                    const Icon(Icons.visibility_outlined, size: 20),
                    const SizedBox(width: 4),
                    const Text('154', style: TextStyle(fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncementCard(ThemeData theme) {
    return Card(
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 4,
            child: Container(
              color: theme.colorScheme.outline,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.outline.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'ANNOUNCEMENT',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.outline,
                        ),
                      ),
                    ),
                    Text(
                      'Yesterday',
                      style: TextStyle(fontSize: 10, color: theme.colorScheme.outline),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Office Renovation Update',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primaryContainer,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'The third-floor collaboration zone will be closed for soundproofing installations from Monday to Wednesday. Alternative spaces are available in the lobby.',
                  style: TextStyle(
                    fontSize: 13,
                    color: theme.colorScheme.onSurface.withOpacity(0.8),
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(),
                Row(
                  children: [
                    Icon(Icons.info_outline, size: 16, color: theme.colorScheme.primary),
                    const SizedBox(width: 4),
                    Text(
                      'Logistics',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.share_outlined, size: 18),
                      onPressed: () {},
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
