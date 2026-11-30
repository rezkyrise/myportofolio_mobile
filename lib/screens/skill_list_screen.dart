import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/theme/portfolio_colors.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/models/skill.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:provider/provider.dart';

class SkillListScreen extends StatefulWidget {
  const SkillListScreen({super.key});

  @override
  State<SkillListScreen> createState() => _SkillListScreenState();
}

class _SkillListScreenState extends State<SkillListScreen> {
  late Future<List<Skill>> _skillsFuture;

  @override
  void initState() {
    super.initState();
    _skillsFuture = context.read<ApiClient>().getSkills();
  }

  void _retry() {
    setState(() {
      _skillsFuture = context.read<ApiClient>().getSkills();
    });
  }

  Future<void> _refresh() async {
    final future = context.read<ApiClient>().getSkills();

    setState(() {
      _skillsFuture = future;
    });

    // FutureBuilder akan menampilkan pesan error jika permintaan gagal.
    // Error ditangani di sini agar proses pull-to-refresh tidak melemparnya lagi.
    try {
      await future;
    } catch (_) {
      // Tampilan error ditangani oleh FutureBuilder.
    }
  }

  Widget _buildList(AsyncSnapshot<List<Skill>> snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          SizedBox(
            height: 300,
            child: Center(child: CircularProgressIndicator()),
          ),
        ],
      );
    }

    if (snapshot.hasError) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: 300,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Gagal memuat daftar Skill.'),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: _retry,
                    child: const Text('Coba lagi'),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    final skills = snapshot.data ?? [];

    if (skills.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          SizedBox(height: 300, child: Center(child: Text('Belum ada Skill.'))),
        ],
      );
    }

    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: skills.length,
      itemBuilder: (context, index) {
        final skill = skills[index];

        return Card(
          color: ivory,
          child: ListTile(
            leading: _SkillIcon(skill: skill, size: 24),
            title: Text(skill.name),
            subtitle: Text(
              '${skill.category.label} · ${skill.proficiency.label}',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => SkillDetailScreen(skill: skill),
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        title: const Text('Daftar Skills'),
        backgroundColor: pine,
        foregroundColor: onDark,
        actions: const [BackButton()],
      ),
      drawer: const LeftDrawer(current: DrawerPage.skills),
      body: DecoratedBox(
        decoration: portfolioBackground,
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: FutureBuilder<List<Skill>>(
            future: _skillsFuture,
            builder: (context, snapshot) => _buildList(snapshot),
          ),
        ),
      ),
    );
  }
}

class SkillDetailScreen extends StatelessWidget {
  const SkillDetailScreen({required this.skill, super.key});

  final Skill skill;

  @override
  Widget build(BuildContext context) {
    final slug = skill.iconSlug.trim();
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        title: const Text('Detail Skill'),
        backgroundColor: pine,
        foregroundColor: onDark,
        actions: const [BackButton()],
      ),
      drawer: const LeftDrawer(),
      body: DecoratedBox(
        decoration: portfolioBackground,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (slug.isNotEmpty)
              Center(child: _SkillIcon(skill: skill, size: 64)),
            ListTile(title: const Text('Nama'), subtitle: Text(skill.name)),
            ListTile(
              title: const Text('Kategori'),
              subtitle: Text(skill.category.label),
            ),
            ListTile(
              title: const Text('Tingkat kemahiran'),
              subtitle: Text(skill.proficiency.label),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillIcon extends StatelessWidget {
  const _SkillIcon({required this.skill, required this.size});

  static final _slugPattern = RegExp(r'^[a-zA-Z0-9_-]+/[a-zA-Z0-9_-]+$');

  final Skill skill;
  final double size;

  @override
  Widget build(BuildContext context) {
    final slug = skill.iconSlug.trim();
    final fallback = Icon(Icons.psychology, size: size);
    if (!_slugPattern.hasMatch(slug)) return fallback;

    return SvgPicture.network(
      'https://cdn.jsdelivr.net/gh/devicons/devicon/icons/$slug.svg',
      width: size,
      height: size,
      semanticsLabel: 'Ikon ${skill.name}',
      placeholderBuilder: (_) => fallback,
      errorBuilder: (_, _, _) => fallback,
    );
  }
}
