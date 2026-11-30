import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/screens/login_screen.dart';
import 'package:myportofolio_mobile/screens/skill_form.dart';
import 'package:myportofolio_mobile/screens/skill_list_screen.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/theme/portfolio_colors.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:provider/provider.dart';

enum DrawerPage { home, skills, experiences, addSkill, addExperience, login }

class LeftDrawer extends StatelessWidget {
  const LeftDrawer({super.key, this.current});

  final DrawerPage? current;

  Future<void> _open(
    BuildContext context,
    DrawerPage destination,
    WidgetBuilder builder, {
    bool requiresLogin = false,
  }) async {
    final scaffold = Scaffold.of(context);
    scaffold.closeDrawer();
    if (current == destination) return;

    final pageContext = scaffold.context;
    if (requiresLogin &&
        (!await ensureLoggedIn(pageContext) || !pageContext.mounted)) {
      return;
    }
    await Navigator.of(pageContext)
        .push<void>(MaterialPageRoute<void>(builder: builder));
  }

  @override
  Widget build(BuildContext context) {
    final isLoggedIn = context.watch<AuthState>().isLoggedIn;
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            constraints: const BoxConstraints(minHeight: 160),
            padding: const EdgeInsets.all(16),
            color: pine,
            child: const SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Portfolio',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: onDark,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Jelajahi keahlian dan pengalaman saya.',
                    style: TextStyle(fontSize: 15, color: onDark),
                  ),
                ],
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            selected: current == DrawerPage.home,
            onTap: () {
              Scaffold.of(context).closeDrawer();
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
          ListTile(
            leading: const Icon(Icons.psychology),
            title: const Text('Lihat Skills'),
            selected: current == DrawerPage.skills,
            onTap: () => _open(
              context,
              DrawerPage.skills,
              (_) => const SkillListScreen(),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.work_outline),
            title: const Text('Lihat Experience'),
            selected: current == DrawerPage.experiences,
            onTap: () => _open(
              context,
              DrawerPage.experiences,
              (_) => const ExperienceListScreen(),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.add_circle_outline),
            title: const Text('Tambah Skill'),
            selected: current == DrawerPage.addSkill,
            onTap: () => _open(
              context,
              DrawerPage.addSkill,
              (_) => const SkillFormPage(),
              requiresLogin: true,
            ),
          ),
          ListTile(
            leading: const Icon(Icons.work_outline),
            title: const Text('Tambah Experience'),
            selected: current == DrawerPage.addExperience,
            onTap: () => _open(
              context,
              DrawerPage.addExperience,
              (_) => const ExperienceFormPage(),
              requiresLogin: true,
            ),
          ),
          ListTile(
            leading: Icon(isLoggedIn ? Icons.logout : Icons.login),
            title: Text(isLoggedIn ? 'Logout' : 'Login'),
            onTap: () async {
              final scaffold = Scaffold.of(context);
              final pageContext = scaffold.context;
              scaffold.closeDrawer();
              if (isLoggedIn) {
                await pageContext.read<AuthState>().logout();
              } else if (current != DrawerPage.login) {
                await Navigator.push<bool>(
                  pageContext,
                  MaterialPageRoute<bool>(builder: (_) => const LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
