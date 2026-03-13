import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/freelancer.dart';
import '../../data/models/mock_freelancers_data.dart';
import 'freelancer_profile_page.dart';

class MarketplacePage extends StatefulWidget {
  const MarketplacePage({Key? key}) : super(key: key);

  @override
  State<MarketplacePage> createState() => _MarketplacePageState();
}

class _MarketplacePageState extends State<MarketplacePage>
    with SingleTickerProviderStateMixin {
  final List<Freelancer> _freelancers = MockFreelancersData.freelancers;
  String _selectedSkill = 'All';
  final List<String> _skillFilters = [
    'All',
    'Flutter',
    'Python',
    'React',
    'AI/ML',
    'Design',
    'DevOps'
  ];
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  List<Freelancer> get _filteredFreelancers {
    if (_selectedSkill == 'All') return _freelancers;
    return _freelancers
        .where(
            (f) => f.skills.any((s) => s.contains(_selectedSkill)))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: true,
            pinned: true,
            backgroundColor: AppTheme.background,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.secondary.withOpacity(0.12),
                      AppTheme.background,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Expert Marketplace',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                Text(
                  'AI-verified professionals',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.secondary,
                      ),
                ),
              ],
            ),
          ),

          // Search
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppTheme.divider),
                ),
                child: TextField(
                  style: Theme.of(context).textTheme.bodyLarge,
                  decoration: InputDecoration(
                    hintText: 'Search experts by skill or name...',
                    hintStyle: Theme.of(context).textTheme.bodyMedium,
                    prefixIcon: const Icon(Icons.person_search_rounded,
                        color: AppTheme.textMuted),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 16),
                  ),
                ),
              ),
            ),
          ),

          // Skill Filters
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _skillFilters.length,
                  itemBuilder: (context, index) {
                    final skill = _skillFilters[index];
                    final isSelected = skill == _selectedSkill;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () => setState(() {
                          _selectedSkill = skill;
                          _animController.reset();
                          _animController.forward();
                        }),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 8),
                          decoration: BoxDecoration(
                            gradient: isSelected
                                ? AppTheme.secondaryGradient
                                : null,
                            color: isSelected ? null : AppTheme.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: isSelected
                                ? null
                                : Border.all(color: AppTheme.divider),
                          ),
                          child: Text(
                            skill,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : AppTheme.textMuted,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          // Freelancer Count
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                '${_filteredFreelancers.length} experts available',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),

          // Freelancer Cards
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final freelancer = _filteredFreelancers[index];
                  return FadeTransition(
                    opacity: CurvedAnimation(
                      parent: _animController,
                      curve: Interval(
                        (index * 0.12).clamp(0.0, 1.0),
                        ((index * 0.12) + 0.5).clamp(0.0, 1.0),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _buildFreelancerCard(context, freelancer),
                    ),
                  );
                },
                childCount: _filteredFreelancers.length,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }

  Widget _buildFreelancerCard(BuildContext context, Freelancer freelancer) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                FreelancerProfilePage(freelancer: freelancer),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppTheme.divider.withOpacity(0.5)),
        ),
        child: Column(
          children: [
            Row(
              children: [
                // Avatar
                Stack(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: Text(
                          freelancer.avatarInitials,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    if (freelancer.isOnline)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 14,
                          height: 14,
                          decoration: BoxDecoration(
                            color: AppTheme.secondary,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AppTheme.surface, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              freelancer.name,
                              style: const TextStyle(
                                color: AppTheme.textLight,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (freelancer.isVerified)
                            Padding(
                              padding:
                                  const EdgeInsets.only(left: 6),
                              child: Icon(
                                  Icons.verified_rounded,
                                  size: 16,
                                  color: AppTheme.primary),
                            ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        freelancer.title,
                        style: const TextStyle(
                          color: AppTheme.textMuted,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$${freelancer.hourlyRate.toInt()}/hr',
                      style: const TextStyle(
                        color: AppTheme.secondary,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star_rounded,
                            size: 14, color: AppTheme.warning),
                        const SizedBox(width: 2),
                        Text(
                          freelancer.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: AppTheme.textLight,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          ' (${freelancer.reviewCount})',
                          style: const TextStyle(
                            color: AppTheme.textMuted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Skills
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: freelancer.skills.take(5).map((skill) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppTheme.background,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    skill,
                    style: const TextStyle(
                      color: AppTheme.primaryLight,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 14),

            // Bottom Stats
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildMiniStat(
                    Icons.folder_outlined,
                    '${freelancer.completedProjects}',
                    'Projects',
                  ),
                  Container(
                    width: 1,
                    height: 20,
                    color: AppTheme.divider,
                  ),
                  _buildMiniStat(
                    Icons.location_on_outlined,
                    freelancer.location.split(',').first,
                    'Location',
                  ),
                  Container(
                    width: 1,
                    height: 20,
                    color: AppTheme.divider,
                  ),
                  _buildMiniStat(
                    Icons.access_time_rounded,
                    '${freelancer.responseTime}h',
                    'Response',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniStat(IconData icon, String value, String label) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 12, color: AppTheme.textMuted),
            const SizedBox(width: 4),
            Text(
              value,
              style: const TextStyle(
                color: AppTheme.textLight,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textMuted,
            fontSize: 9,
          ),
        ),
      ],
    );
  }
}
