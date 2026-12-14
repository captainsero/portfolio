import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/constants/ima.dart';
import 'package:portfolio/core/constants/urls.dart';

class ProjectInfo {
  const ProjectInfo({
    required this.title,
    required this.kind,
    required this.summary,
    required this.features,
    required this.image,
    required this.tech,
    this.repoUrl,
  });

  final String title;

  /// What it is and where it runs, e.g. "Game release tracker · Android & iOS".
  final String kind;
  final String summary;
  final List<String> features;
  final String image;
  final List<String> tech;

  /// GitHub repository. Null hides the link.
  final String? repoUrl;
}

class ExperienceInfo {
  const ExperienceInfo({
    required this.role,
    required this.place,
    required this.period,
    required this.points,
  });

  final String role;
  final String place;
  final String period;
  final List<String> points;
}

class SkillGroupInfo {
  const SkillGroupInfo({
    required this.title,
    required this.icon,
    required this.items,
  });

  final String title;
  final IconData icon;
  final List<String> items;
}

class PrincipleInfo {
  const PrincipleInfo({required this.title, required this.text});

  final String title;
  final String text;
}

class FactInfo {
  const FactInfo({required this.label, required this.value});

  final String label;
  final String value;
}

/// All the words and lists on the page, kept apart from the widgets.
/// Source: Yasser_Samir_Resume.pdf (December 2026).
abstract final class PortfolioContent {
  static const experience = <ExperienceInfo>[
    ExperienceInfo(
      role: 'Flutter Mentor',
      place: 'EasyLearn Academy',
      period: 'Jun 2026 – Present · Remote',
      points: [
        'Mentor students through a full Flutter curriculum: Dart, BLoC state management and Clean Architecture.',
        'Review weekly tasks and milestone projects to build best practices and clean-code habits.',
      ],
    ),
    ExperienceInfo(
      role: 'Freelance Flutter Developer',
      place: 'Independent',
      period: '2025 – Present · Remote',
      points: [
        'Built and delivered a Windows front-desk and billing system for a co-working space, offline-first with Supabase sync.',
        'Built a full-stack learning platform for primary students: Supabase schema, Row Level Security, student portal and teacher dashboard.',
        'Took each project from concept to deployment.',
      ],
    ),
  ];

  static const projects = <ProjectInfo>[
    ProjectInfo(
      title: 'GameDrop',
      kind: 'Game discovery & release tracker · Android & iOS',
      summary:
          'Discover upcoming games, follow live release countdowns, search and filter across PC, PlayStation, '
          'Xbox, Switch and mobile, and keep browsing even offline.',
      features: [
        'Live countdowns with launch-status badges',
        'Instant, debounced search with multi-platform filters',
        'Offline-first Hive cache, connectivity monitoring and auto-retry',
      ],
      image: Ima.gameDrop,
      repoUrl: Urls.gameDropRepo,
      tech: [
        'Flutter',
        'BLoC / Cubit',
        'Clean Architecture',
        'Dio',
        'Retrofit',
        'Hive',
        'GetIt / Injectable',
        'GoRouter',
        'Localization',
        'Golden Toolkit',
        'Mocktail',
      ],
    ),
    ProjectInfo(
      title: 'Co-Working Space Management System',
      kind: 'Front-desk & billing app · Windows',
      summary:
          'A Windows app that runs a co-working space front desk: check-ins and check-outs, live session '
          'timers and automatic billing, working offline and syncing to the cloud.',
      features: [
        'Real-time session timers with automatic income calculation',
        'Offline-first Hive storage, so the front desk never stops',
        'Secure Supabase sync for backup and access from anywhere',
      ],
      image: Ima.teamEgypt,
      repoUrl: Urls.coWorkingRepo,
      tech: [
        'Flutter Desktop',
        'Dart',
        'Hive',
        'Supabase',
        'MVVM',
        'Cubit / BLoC',
        'OOP',
      ],
    ),
    ProjectInfo(
      title: 'Educational Platform',
      kind: 'Full-stack e-learning platform · Web',
      summary:
          'Primary students sign in with a personal access code to open lessons and quizzes, while their '
          'teacher manages groups, subscriptions and progress from an admin dashboard.',
      features: [
        'Row Level Security keeps every student to their own data',
        'Gated lessons and quizzes with subscription checks',
        'Student portal live on GitHub Pages',
      ],
      image: Ima.education,
      repoUrl: Urls.educationRepo,
      tech: [
        'Flutter Web',
        'Supabase Auth',
        'Realtime DB',
        'Storage',
        'Cubit / BLoC',
        'MVVM',
        'GitHub Pages',
      ],
    ),
    ProjectInfo(
      title: 'Newsify',
      kind: 'News app',
      summary:
          'A news app that sorts top headlines by category and opens each article inside the app, '
          'with smooth navigation between them.',
      features: [
        'Headlines grouped by category from a REST API',
        'Articles open in an in-app WebView',
      ],
      image: Ima.newsfi,
      tech: ['Flutter', 'REST API', 'Dio', 'WebView', 'Responsive UI'],
    ),
  ];

  static const principles = <PrincipleInfo>[
    PrincipleInfo(
      title: 'Clean architecture',
      text:
          'Data, domain and presentation kept apart, with SOLID and dependency injection, so new features slot in without tangling the old ones.',
    ),
    PrincipleInfo(
      title: 'Predictable state',
      text:
          'Cubit and BLoC give every screen a state you can trace, test and reason about.',
    ),
    PrincipleInfo(
      title: 'Offline first',
      text:
          'Hive and SQLite keep apps fast and working without a connection, then sync to Supabase.',
    ),
  ];

  static const facts = <FactInfo>[
    FactInfo(label: 'Based in', value: 'Ismailia, Egypt · working remotely'),
    FactInfo(label: 'Languages', value: 'Arabic (native) · English (B2)'),
    FactInfo(
      label: 'Now',
      value: 'Freelancing and mentoring at EasyLearn Academy',
    ),
  ];

  static const skillGroups = <SkillGroupInfo>[
    SkillGroupInfo(
      title: 'Flutter & Dart',
      icon: Icons.flutter_dash,
      items: ['Flutter', 'Dart', 'Responsive UI', 'Custom animations'],
    ),
    SkillGroupInfo(
      title: 'Architecture',
      icon: Icons.account_tree_outlined,
      items: [
        'Clean Architecture',
        'SOLID',
        'MVVM · MVP',
        'Dependency injection (GetIt)',
      ],
    ),
    SkillGroupInfo(
      title: 'State & storage',
      icon: Icons.storage_rounded,
      items: [
        'Cubit / BLoC',
        'Hive',
        'SQFlite',
        'SharedPreferences',
        'Flutter Secure Storage',
      ],
    ),
    SkillGroupInfo(
      title: 'Backend & APIs',
      icon: Icons.cloud_queue_rounded,
      items: [
        'Supabase Auth & PostgreSQL',
        'Firebase Auth & Realtime DB',
        'Firebase Cloud Messaging',
        'REST APIs · Dio · Http',
      ],
    ),
    SkillGroupInfo(
      title: 'Tools',
      icon: Icons.build_outlined,
      items: [
        'Git & GitHub',
        'Android Studio · VS Code',
        'Postman',
        'Figma',
        'Jira',
      ],
    ),
    SkillGroupInfo(
      title: 'Workflow & AI',
      icon: Icons.auto_awesome_outlined,
      items: [
        'Agile · Scrum',
        'Claude Code',
        'Google Antigravity',
        'OpenCode',
        'Prompt engineering',
      ],
    ),
  ];
}
