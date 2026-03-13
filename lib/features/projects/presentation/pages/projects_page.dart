import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../../jobs/data/models/mock_jobs_data.dart';
import '../../../jobs/presentation/pages/job_details_page.dart';

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({Key? key}) : super(key: key);

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<Job> _activeProjects = MockJobsData.myProjects;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 160,
              floating: false,
              pinned: true,
              backgroundColor: AppTheme.background,
              automaticallyImplyLeading: false,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.info.withOpacity(0.12),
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
                    'My Projects',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  Text(
                    'Track your active workflows',
                    style:
                        Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppTheme.info,
                            ),
                  ),
                ],
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(50),
                child: Container(
                  color: AppTheme.background,
                  child: TabBar(
                    controller: _tabController,
                    labelColor: AppTheme.primary,
                    unselectedLabelColor: AppTheme.textMuted,
                    indicatorColor: AppTheme.primary,
                    indicatorSize: TabBarIndicatorSize.label,
                    indicatorWeight: 3,
                    tabs: [
                      Tab(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('Active'),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppTheme.primary.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '${_activeProjects.length}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Tab(text: 'Completed'),
                      const Tab(text: 'Drafts'),
                    ],
                  ),
                ),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            _buildActiveTab(context),
            _buildEmptyState(
              context,
              icon: Icons.check_circle_outline_rounded,
              title: 'No completed projects yet',
              subtitle:
                  'Your completed projects will appear here with full reports.',
            ),
            _buildEmptyState(
              context,
              icon: Icons.drafts_outlined,
              title: 'No draft projects',
              subtitle:
                  'Save project ideas as drafts to revisit later.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveTab(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _activeProjects.length,
      itemBuilder: (context, index) {
        final project = _activeProjects[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: _buildProjectCard(context, project),
        );
      },
    );
  }

  Widget _buildProjectCard(BuildContext context, Job project) {
    final completedTasks =
        project.taskBreakdown.where((t) => t.status == 'Completed').length;
    final totalTasks = project.taskBreakdown.length;
    final progress = totalTasks > 0 ? completedTasks / totalTasks : 0.0;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => JobDetailsPage(job: project),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppTheme.primary.withOpacity(0.1),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    project.title,
                    style: Theme.of(context).textTheme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    project.status,
                    style: const TextStyle(
                      color: AppTheme.primary,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              project.companyName,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 18),

            // Progress
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Overall Progress',
                  style: TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 12,
                  ),
                ),
                Text(
                  '$completedTasks/$totalTasks tasks',
                  style: TextStyle(
                    color: AppTheme.textLight,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Stack(
              children: [
                Container(
                  height: 8,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppTheme.background,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: progress,
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Task statuses
            Row(
              children: [
                ...project.taskBreakdown.map(
                  (task) => Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(right: 4),
                      height: 4,
                      decoration: BoxDecoration(
                        color: _getTaskColor(task.status),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Legend
            Row(
              children: [
                _buildLegendDot(AppTheme.secondary, 'Done'),
                const SizedBox(width: 12),
                _buildLegendDot(AppTheme.primary, 'In Progress'),
                const SizedBox(width: 12),
                _buildLegendDot(AppTheme.surfaceLight, 'Pending'),
              ],
            ),

            const SizedBox(height: 18),

            // Team avatars
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    ...project.requiredRoles
                        .take(4)
                        .toList()
                        .asMap()
                        .entries
                        .map(
                      (entry) {
                        final role = entry.value;
                        return Transform.translate(
                          offset: Offset(-entry.key * 8.0, 0),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              gradient: role.isAI
                                  ? AppTheme.primaryGradient
                                  : null,
                              color: role.isAI
                                  ? null
                                  : AppTheme.surfaceLight,
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: AppTheme.surface, width: 2),
                            ),
                            child: Icon(
                              role.isAI
                                  ? Icons.smart_toy_rounded
                                  : Icons.person_rounded,
                              color: Colors.white,
                              size: 14,
                            ),
                          ),
                        );
                      },
                    ),
                    if (project.requiredRoles.length > 4)
                      Transform.translate(
                        offset: Offset(-4 * 8.0, 0),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppTheme.background,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AppTheme.surface, width: 2),
                          ),
                          child: Center(
                            child: Text(
                              '+${project.requiredRoles.length - 4}',
                              style: const TextStyle(
                                color: AppTheme.textMuted,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.open_in_new_rounded,
                          size: 14, color: AppTheme.primary),
                      SizedBox(width: 6),
                      Text(
                        'View Details',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendDot(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textMuted,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Color _getTaskColor(String status) {
    switch (status) {
      case 'Completed':
        return AppTheme.secondary;
      case 'In Progress':
        return AppTheme.primary;
      case 'Under Review':
        return AppTheme.warning;
      default:
        return AppTheme.surfaceLight;
    }
  }

  Widget _buildEmptyState(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppTheme.textMuted, size: 48),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
