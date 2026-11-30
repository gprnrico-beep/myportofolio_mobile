
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/experience.dart';
import '../providers/auth_provider.dart';
import '../services/api_client.dart';
import 'experience_detail.dart';

class ExperiencesPage extends StatefulWidget {
  const ExperiencesPage({super.key});

  @override
  State<ExperiencesPage> createState() => _ExperiencesPageState();
}

class _ExperiencesPageState extends State<ExperiencesPage> {
  final ApiClient _apiClient = ApiClient();

  late Future<List<Experience>> _experiencesFuture;

  @override
  void initState() {
    super.initState();
    _loadExperiences();
  }

  void _loadExperiences() {
    final token = context.read<AuthProvider>().token;

    _experiencesFuture = _apiClient.getExperiences(token: token);
  }

  Future<void> _refreshExperiences() async {
    setState(() {
      _loadExperiences();
    });

    try {
      await _experiencesFuture;
    } catch (_) {
      // Error ditampilkan melalui FutureBuilder.
    }
  }

  @override
  void dispose() {
    _apiClient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pengalaman'),
      ),
      body: RefreshIndicator(
        onRefresh: _refreshExperiences,
        child: FutureBuilder<List<Experience>>(
          future: _experiencesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const SizedBox(height: 150),
                  const Icon(
                    Icons.error_outline,
                    size: 60,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  const Center(
                    child: Text('Gagal mengambil data pengalaman.'),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _loadExperiences();
                        });
                      },
                      child: const Text('Coba Lagi'),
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
                  SizedBox(height: 180),
                  Icon(
                    Icons.work_outline,
                    size: 60,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Center(
                    child: Text('Belum ada pengalaman.'),
                  ),
                ],
              );
            }

            return ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              itemCount: experiences.length,
              itemBuilder: (context, index) {
                final experience = experiences[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.work_outline),
                    ),
                    title: Text(
                      experience.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      experience.category,
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ExperienceDetailPage(
                            experience: experience,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
