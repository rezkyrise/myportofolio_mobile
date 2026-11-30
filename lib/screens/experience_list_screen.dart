import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/theme/portfolio_colors.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:provider/provider.dart';

class ExperienceListScreen extends StatefulWidget {
  const ExperienceListScreen({super.key});

  @override
  State<ExperienceListScreen> createState() => _ExperienceListScreenState();
}

class _ExperienceListScreenState extends State<ExperienceListScreen> {
  late Future<List<Experience>> _experiencesFuture;

  @override
  void initState() {
    super.initState();
    _experiencesFuture = context.read<ApiClient>().getExperiences();
  }

  void _retry() {
    setState(() {
      _experiencesFuture = context.read<ApiClient>().getExperiences();
    });
  }

  Future<void> _refresh() async {
    final future = context.read<ApiClient>().getExperiences();

    setState(() {
      _experiencesFuture = future;
    });

    // FutureBuilder akan menampilkan pesan error jika permintaan gagal.
    // Error ditangani di sini agar proses pull-to-refresh tidak melemparnya lagi.
    try {
      await future;
    } catch (_) {
      // Tampilan error ditangani oleh FutureBuilder.
    }
  }

  Widget _buildList(AsyncSnapshot<List<Experience>> snapshot) {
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
                  const Text('Gagal memuat daftar Experience.'),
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

    final experiences = snapshot.data ?? [];

    if (experiences.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          SizedBox(
            height: 300,
            child: Center(child: Text('Belum ada Experience.')),
          ),
        ],
      );
    }

    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: experiences.length,
      itemBuilder: (context, index) {
        final experience = experiences[index];

        return Card(
          color: ivory,
          child: ListTile(
            leading: const Icon(Icons.work_outline),
            title: Text(experience.title),
            subtitle: Text(experience.organization),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (_) =>
                      ExperienceDetailScreen(experience: experience),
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
        title: const Text('Daftar Experiences'),
        backgroundColor: pine,
        foregroundColor: onDark,
        actions: const [BackButton()],
      ),
      drawer: const LeftDrawer(current: DrawerPage.experiences),
      body: DecoratedBox(
        decoration: portfolioBackground,
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: FutureBuilder<List<Experience>>(
            future: _experiencesFuture,
            builder: (context, snapshot) => _buildList(snapshot),
          ),
        ),
      ),
    );
  }
}

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({required this.experience, super.key});

  final Experience experience;

  void _showPhoto(BuildContext context, String imageUrl) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        child: SizedBox(
          width: 640,
          height: 480,
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  tooltip: 'Tutup foto',
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(dialogContext),
                ),
              ),
              Expanded(
                child: InteractiveViewer(
                  maxScale: 4,
                  child: Center(child: _photo(imageUrl)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _photo(
    String imageUrl, {
    double? height,
    BoxFit fit = BoxFit.contain,
  }) {
    return Image.network(
      imageUrl,
      height: height,
      width: double.infinity,
      fit: fit,
      errorBuilder: (_, _, _) =>
          const Center(child: Text('Foto tidak dapat dimuat.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = MaterialLocalizations.of(context);
    final endedAt = experience.endedAt;
    final imagePath =
        [experience.imageUrl, experience.image, experience.thumbnail]
            .whereType<String>()
            .map((path) => path.trim())
            .where((path) => path.isNotEmpty)
            .firstOrNull;
    final imageUrl = imagePath == null
        ? null
        : Uri.parse(context.read<ApiClient>().baseUrl)
              .resolve(imagePath)
              .toString();
    final fields = <String, String>{
      'Judul': experience.title,
      'Organisasi': experience.organization,
      'Kategori': experience.category.label,
      'Deskripsi': experience.description,
      'Tanggal mulai': dateFormat.formatMediumDate(experience.startedAt),
      'Tanggal selesai': endedAt == null
          ? 'Masih berlangsung'
          : dateFormat.formatMediumDate(endedAt),
    };

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        title: const Text('Detail Experience'),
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
            if (imageUrl != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: _photo(imageUrl, height: 180, fit: BoxFit.cover),
              ),
              TextButton.icon(
                onPressed: () => _showPhoto(context, imageUrl),
                icon: const Icon(Icons.zoom_in),
                label: const Text('Lihat foto'),
              ),
            ],
            for (final field in fields.entries)
              ListTile(title: Text(field.key), subtitle: Text(field.value)),
          ],
        ),
      ),
    );
  }
}
