import 'package:material_ui/material_ui.dart';
import 'package:portfolio/core/utils/responsive.dart';
import 'package:portfolio/core/widgets/section_shell.dart';
import 'package:portfolio/data/portfolio_content.dart';
import 'package:portfolio/presentation/widgets/project_row.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    const projects = PortfolioContent.projects;
    return SectionShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            lead: 'Selected ',
            emphasis: 'work',
            intro:
                'From a production-grade game tracker to a Windows front desk and a full-stack '
                'learning platform, each one taken from idea to deployment.',
          ),
          SizedBox(height: context.fluid(56, 96)),
          for (var i = 0; i < projects.length; i++) ...[
            ProjectRow(project: projects[i], reversed: i.isOdd),
            if (i < projects.length - 1)
              SizedBox(height: context.fluid(72, 136)),
          ],
        ],
      ),
    );
  }
}
