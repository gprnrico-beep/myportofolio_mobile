
import 'package:material_ui/material_ui.dart';

import '../models/experience.dart';

class ExperienceDetailPage extends StatelessWidget {
  final Experience experience;

  const ExperienceDetailPage({
    super.key,
    required this.experience,
  });

  String _formatDate(DateTime? date) {
    if (date == null) {
      return '-';
    }

    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pengalaman'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (experience.thumbnail != null &&
                experience.thumbnail!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  experience.thumbnail!,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      width: double.infinity,
                      color: Colors.grey.shade300,
                      child: const Icon(
                        Icons.image_not_supported,
                        size: 50,
                      ),
                    );
                  },
                ),
              ),

            const SizedBox(height: 24),

            Text(
              experience.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),

            const SizedBox(height: 12),

            Chip(
              label: Text(experience.category),
            ),

            const SizedBox(height: 24),

            const Text(
              'Deskripsi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              experience.description,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 24),

            const Divider(),

            _buildInfo(
              'Tanggal Mulai',
              _formatDate(experience.startedAt),
            ),

            _buildInfo(
              'Tanggal Selesai',
              experience.isOngoing
                  ? 'Masih berlangsung'
                  : _formatDate(experience.endedAt),
            ),

            _buildInfo(
              'Status',
              experience.isOngoing
                  ? 'Sedang berlangsung'
                  : 'Selesai',
            ),

            const Divider(),

            Row(
              children: [
                const Icon(
                  Icons.star,
                  color: Colors.amber,
                ),
                const SizedBox(width: 8),
                Text(
                  '${experience.starCount} Stars',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 12),

            if (experience.isStarred)
              const Text(
                'Kamu sudah memberikan bintang pada pengalaman ini.',
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
