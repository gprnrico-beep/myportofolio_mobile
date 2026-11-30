
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../widgets/left_drawer.dart';
import '../widgets/project_card.dart';
import 'project_form.dart';
import 'experience_form.dart';
import 'projects_page.dart';
import 'experiences_page.dart';
import 'login.dart';

class ItemHomepage {
  final String name;
  final IconData icon;
  final Color color;

  const ItemHomepage(this.name, this.icon, this.color);
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  final List<ItemHomepage> items = const [
    ItemHomepage('Lihat Proyek', Icons.folder, Colors.blue),
    ItemHomepage('Tambah Proyek', Icons.add_circle, Colors.green),
    ItemHomepage('Lihat Pengalaman', Icons.work_outline, Colors.orange),
    ItemHomepage('Tambah Pengalaman', Icons.work, Colors.deepPurple),
    ItemHomepage('Logout', Icons.logout, Colors.red),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Portofolio Saya'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Informasi Pemilik',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: const [
                Expanded(
                  child: InfoCard(
                    title: 'NPM',
                    content: '2506657365',
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: InfoCard(
                    title: 'Name',
                    content: 'Sultoni Rico Sabillilah',
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: InfoCard(
                    title: 'Class',
                    content: 'PBP C',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Menu Portofolio',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ItemCard(
                  item: item,
                  onTap: () {
                    if (item.name == 'Lihat Proyek') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProjectsPage(),
                        ),
                      );
                    } else if (item.name == 'Tambah Proyek') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProjectFormPage(),
                        ),
                      );
                    } else if (item.name == 'Lihat Pengalaman') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ExperiencesPage(),
                        ),
                      );
                    } else if (item.name == 'Tambah Pengalaman') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ExperienceFormPage(),
                        ),
                      );
                    } else if (item.name == 'Logout') {
                      context.read<AuthProvider>().logout().then((_) {
                        if (!context.mounted) return;

                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginPage(),
                          ),
                          (route) => false,
                        );
                      }).catchError((error) {
                        if (!context.mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Logout gagal: $error'),
                          ),
                        );
                      });
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  final String title;
  final String content;

  const InfoCard({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 6,
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              content,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
