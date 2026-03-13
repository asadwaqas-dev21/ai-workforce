import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: AppTheme.background,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppTheme.primary.withOpacity(0.25),
                      AppTheme.secondary.withOpacity(0.08),
                      AppTheme.background,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      // Avatar
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.primary.withOpacity(0.4),
                              blurRadius: 24,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            'SA',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Sadaf Ahmed',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.verified_rounded,
                              size: 16, color: AppTheme.primary),
                          const SizedBox(width: 6),
                          Text(
                            'Full Stack Developer',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: AppTheme.secondary),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Flutter • Django • AI Integration',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stats Grid
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildProfileStat(context, '12', 'Projects',
                            AppTheme.primary),
                        Container(
                            height: 36, width: 1, color: AppTheme.divider),
                        _buildProfileStat(
                            context, '4.9', 'Rating', AppTheme.warning,
                            showStar: true),
                        Container(
                            height: 36, width: 1, color: AppTheme.divider),
                        _buildProfileStat(context, '\$8.2K', 'Earned',
                            AppTheme.secondary),
                        Container(
                            height: 36, width: 1, color: AppTheme.divider),
                        _buildProfileStat(
                            context, '98%', 'On Time', AppTheme.info),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Active AI Tools
                  _buildSectionTitle(context, 'Active AI Copilots',
                      Icons.smart_toy_rounded),
                  const SizedBox(height: 14),
                  _buildActiveToolRow(context, 'CodePilot AI',
                      Icons.code_rounded, AppTheme.primary, true),
                  const SizedBox(height: 8),
                  _buildActiveToolRow(context, 'TestForge AI',
                      Icons.bug_report_rounded, AppTheme.warning, true),
                  const SizedBox(height: 8),
                  _buildActiveToolRow(context, 'ReviewBot',
                      Icons.rate_review_rounded, AppTheme.info, false),
                  const SizedBox(height: 24),

                  // Skill Graph
                  _buildSectionTitle(context, 'Reputation & Skills',
                      Icons.insights_rounded),
                  const SizedBox(height: 14),
                  _buildSkillBar(context, 'Flutter', 0.92, 'Master'),
                  _buildSkillBar(context, 'Django', 0.88, 'Expert'),
                  _buildSkillBar(context, 'Python', 0.85, 'Expert'),
                  _buildSkillBar(context, 'Firebase', 0.80, 'Expert'),
                  _buildSkillBar(context, 'AI/ML', 0.72, 'Intermediate'),
                  const SizedBox(height: 24),

                  // Achievements
                  _buildSectionTitle(
                      context, 'Achievements', Icons.emoji_events_rounded),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _buildAchievement(context, '🚀', 'Fast Delivery',
                          '10 projects on time'),
                      const SizedBox(width: 10),
                      _buildAchievement(context, '⭐', 'Top Rated',
                          '5-star avg rating'),
                      const SizedBox(width: 10),
                      _buildAchievement(context, '🤖', 'AI Pioneer',
                          'Early AI adopter'),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Settings Menu
                  _buildSectionTitle(
                      context, 'Settings', Icons.settings_rounded),
                  const SizedBox(height: 14),
                  _buildSettingsItem(
                    context,
                    Icons.person_outline_rounded,
                    'Edit Profile',
                    'Update your info, avatar, and bio',
                  ),
                  _buildSettingsItem(
                    context,
                    Icons.payment_rounded,
                    'Payment Methods',
                    'Manage cards and bank accounts',
                  ),
                  _buildSettingsItem(
                    context,
                    Icons.notifications_none_rounded,
                    'Notifications',
                    'Configure push and email alerts',
                  ),
                  _buildSettingsItem(
                    context,
                    Icons.shield_outlined,
                    'Security',
                    '2FA and password settings',
                  ),
                  _buildSettingsItem(
                    context,
                    Icons.help_outline_rounded,
                    'Help & Support',
                    'FAQs, contact support',
                  ),
                  const SizedBox(height: 20),

                  // Sign Out
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.logout_rounded,
                          size: 18, color: AppTheme.accent),
                      label: const Text(
                        'Sign Out',
                        style: TextStyle(color: AppTheme.accent),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                            color: AppTheme.accent.withOpacity(0.3)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileStat(
    BuildContext context,
    String value,
    String label,
    Color color, {
    bool showStar = false,
  }) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showStar)
              const Icon(Icons.star_rounded,
                  size: 16, color: AppTheme.warning),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textMuted,
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(
      BuildContext context, String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppTheme.primary, size: 18),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }

  Widget _buildActiveToolRow(BuildContext context, String name,
      IconData icon, Color color, bool isActive) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                color: AppTheme.textLight,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: isActive
                  ? AppTheme.secondary.withOpacity(0.1)
                  : AppTheme.surfaceLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              isActive ? 'Active' : 'Paused',
              style: TextStyle(
                color:
                    isActive ? AppTheme.secondary : AppTheme.textMuted,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillBar(
      BuildContext context, String name, double score, String level) {
    Color barColor;
    switch (level) {
      case 'Master':
        barColor = AppTheme.secondary;
        break;
      case 'Expert':
        barColor = AppTheme.primary;
        break;
      default:
        barColor = AppTheme.info;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: const TextStyle(
                  color: AppTheme.textLight,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: barColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      level,
                      style: TextStyle(
                        color: barColor,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${(score * 100).toInt()}%',
                    style: TextStyle(
                      color: barColor,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: score,
              backgroundColor: AppTheme.background,
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievement(
      BuildContext context, String emoji, String title, String subtitle) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.textLight,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.textMuted,
                fontSize: 9,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem(
      BuildContext context, IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        tileColor: AppTheme.surface,
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppTheme.background,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppTheme.textLight, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: AppTheme.textLight,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: AppTheme.textMuted,
            fontSize: 11,
          ),
        ),
        trailing: const Icon(Icons.chevron_right_rounded,
            color: AppTheme.textMuted, size: 20),
        onTap: () {},
      ),
    );
  }
}
