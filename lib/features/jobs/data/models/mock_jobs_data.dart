import '../../domain/entities/job.dart';

class MockJobsData {
  static final List<Job> mvpJobs = [
    Job(
      id: '1',
      title: 'Build a Grocery Delivery App',
      companyName: 'FreshBites Startup',
      description:
          'We need a high-performance cross-platform Flutter mobile app along with a Python Django backend for a grocery delivery service. Features include real-time order tracking, payment integration, and push notifications.',
      fixedPrice: 15500,
      estimatedTime: '3 Weeks',
      category: 'Mobile App',
      tags: ['Flutter', 'Django', 'Firebase', 'Stripe'],
      status: 'Open',
      overallProgress: 0.0,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      requiredRoles: const [
        JobRole(title: 'Project Planner', isAI: true),
        JobRole(title: 'UI Designer', isAI: true),
        JobRole(title: 'Flutter Developer', isAI: false),
        JobRole(title: 'Backend Developer', isAI: false),
        JobRole(title: 'QA Tester', isAI: true),
        JobRole(title: 'Reviewer', isAI: false),
      ],
      taskBreakdown: const [
        TaskBreakdown(
          taskName: 'Wireframing & UX Design',
          assignedRole: JobRole(title: 'UI Designer', isAI: true),
          status: 'Completed',
          progress: 1.0,
        ),
        TaskBreakdown(
          taskName: 'Flutter App Development',
          assignedRole: JobRole(title: 'Flutter Developer', isAI: false),
          status: 'In Progress',
          progress: 0.45,
        ),
        TaskBreakdown(
          taskName: 'Django REST API & Database',
          assignedRole: JobRole(title: 'Backend Developer', isAI: false),
          status: 'In Progress',
          progress: 0.3,
        ),
        TaskBreakdown(
          taskName: 'Payment Gateway Integration',
          assignedRole: JobRole(title: 'Backend Developer', isAI: false),
          status: 'Pending',
          progress: 0.0,
        ),
        TaskBreakdown(
          taskName: 'Performance Testing & QA',
          assignedRole: JobRole(title: 'QA Tester', isAI: true),
          status: 'Pending',
          progress: 0.0,
        ),
      ],
    ),
    Job(
      id: '2',
      title: 'Real-time Crypto Portfolio Tracker',
      companyName: 'FinTech Innovators',
      description:
          'Looking to build a high performance crypto tracker dashboard with WebSockets and advanced AI sentiment analysis for market predictions.',
      fixedPrice: 8500,
      estimatedTime: '2 Weeks',
      category: 'Web App',
      tags: ['React', 'WebSocket', 'AI/ML', 'Python'],
      status: 'In Progress',
      overallProgress: 0.35,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      requiredRoles: const [
        JobRole(title: 'Product Planner', isAI: true),
        JobRole(title: 'UI Designer', isAI: false),
        JobRole(title: 'Frontend Developer', isAI: false),
        JobRole(title: 'Data Analyst', isAI: true),
        JobRole(title: 'Backend Developer', isAI: true),
      ],
      taskBreakdown: const [
        TaskBreakdown(
          taskName: 'UI Design System',
          assignedRole: JobRole(title: 'UI Designer', isAI: false),
          status: 'Completed',
          progress: 1.0,
        ),
        TaskBreakdown(
          taskName: 'Dashboard Frontend',
          assignedRole: JobRole(title: 'Frontend Developer', isAI: false),
          status: 'In Progress',
          progress: 0.6,
        ),
        TaskBreakdown(
          taskName: 'WebSocket API Service',
          assignedRole: JobRole(title: 'Backend Developer', isAI: true),
          status: 'In Progress',
          progress: 0.2,
        ),
        TaskBreakdown(
          taskName: 'Sentiment Analysis Model',
          assignedRole: JobRole(title: 'Data Analyst', isAI: true),
          status: 'Pending',
          progress: 0.0,
        ),
      ],
    ),
    Job(
      id: '3',
      title: 'E-Commerce Platform Redesign',
      companyName: 'StyleHub Agency',
      description:
          'Complete redesign and rebuild of our e-commerce platform including product catalog, cart system, user accounts, and admin dashboard with AI-powered recommendations.',
      fixedPrice: 22000,
      estimatedTime: '5 Weeks',
      category: 'Web App',
      tags: ['Next.js', 'Node.js', 'PostgreSQL', 'Stripe', 'AI'],
      status: 'Open',
      overallProgress: 0.0,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      requiredRoles: const [
        JobRole(title: 'Project Planner', isAI: true),
        JobRole(title: 'UX Researcher', isAI: true),
        JobRole(title: 'UI Designer', isAI: false),
        JobRole(title: 'Frontend Developer', isAI: false),
        JobRole(title: 'Backend Developer', isAI: false),
        JobRole(title: 'DevOps Engineer', isAI: true),
        JobRole(title: 'QA Tester', isAI: true),
      ],
      taskBreakdown: const [
        TaskBreakdown(
          taskName: 'User Research & Analysis',
          assignedRole: JobRole(title: 'UX Researcher', isAI: true),
          status: 'Pending',
          progress: 0.0,
        ),
        TaskBreakdown(
          taskName: 'UI/UX Design',
          assignedRole: JobRole(title: 'UI Designer', isAI: false),
          status: 'Pending',
          progress: 0.0,
        ),
        TaskBreakdown(
          taskName: 'Frontend Development',
          assignedRole: JobRole(title: 'Frontend Developer', isAI: false),
          status: 'Pending',
          progress: 0.0,
        ),
        TaskBreakdown(
          taskName: 'Backend API & Database',
          assignedRole: JobRole(title: 'Backend Developer', isAI: false),
          status: 'Pending',
          progress: 0.0,
        ),
        TaskBreakdown(
          taskName: 'AI Recommendation Engine',
          assignedRole: JobRole(title: 'Backend Developer', isAI: false),
          status: 'Pending',
          progress: 0.0,
        ),
        TaskBreakdown(
          taskName: 'CI/CD & Deployment',
          assignedRole: JobRole(title: 'DevOps Engineer', isAI: true),
          status: 'Pending',
          progress: 0.0,
        ),
      ],
    ),
    Job(
      id: '4',
      title: 'AI Chatbot for Customer Support',
      companyName: 'TechServe Inc.',
      description:
          'Build an intelligent customer support chatbot using LLMs that can handle common queries, escalate to human agents, and learn from interactions.',
      fixedPrice: 6800,
      estimatedTime: '10 Days',
      category: 'AI/ML',
      tags: ['Python', 'LLM', 'RAG', 'FastAPI'],
      status: 'In Progress',
      overallProgress: 0.65,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      requiredRoles: const [
        JobRole(title: 'AI Engineer', isAI: true),
        JobRole(title: 'Backend Developer', isAI: false),
        JobRole(title: 'Dialog Designer', isAI: true),
        JobRole(title: 'QA Tester', isAI: true),
      ],
      taskBreakdown: const [
        TaskBreakdown(
          taskName: 'Knowledge Base Setup',
          assignedRole: JobRole(title: 'AI Engineer', isAI: true),
          status: 'Completed',
          progress: 1.0,
        ),
        TaskBreakdown(
          taskName: 'Chatbot Core Logic',
          assignedRole: JobRole(title: 'Backend Developer', isAI: false),
          status: 'Completed',
          progress: 1.0,
        ),
        TaskBreakdown(
          taskName: 'Dialog Flow Design',
          assignedRole: JobRole(title: 'Dialog Designer', isAI: true),
          status: 'In Progress',
          progress: 0.7,
        ),
        TaskBreakdown(
          taskName: 'Integration Testing',
          assignedRole: JobRole(title: 'QA Tester', isAI: true),
          status: 'In Progress',
          progress: 0.3,
        ),
      ],
    ),
  ];

  // My active projects (for the projects tab)
  static final List<Job> myProjects = [mvpJobs[1], mvpJobs[3]];
}
