
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../widgets/left_drawer.dart';
import '../providers/auth_provider.dart';
import '../services/api_client.dart';
import 'login.dart';

class ExperienceFormPage extends StatefulWidget {
  const ExperienceFormPage({super.key});

  @override
  State<ExperienceFormPage> createState() => _ExperienceFormPageState();
}

class _ExperienceFormPageState extends State<ExperienceFormPage> {
  final _formKey = GlobalKey<FormState>();
  final ApiClient _apiClient = ApiClient();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController =
      TextEditingController();

  String _category = 'Internship';
  DateTime? _startedAt;
  DateTime? _endedAt;
  bool _isOngoing = false;
  bool _isSaving = false;

  final List<String> _categories = [
    'Internship',
    'Research',
    'Volunteer',
    'Part-time',
    'Full-time',
    'Freelance',
  ];

  String _formatDate(DateTime? date) {
    if (date == null) return '';

    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  Future<void> _selectDate({required bool isStartDate}) async {
    final DateTime initialDate = isStartDate
        ? (_startedAt ?? DateTime.now())
        : (_endedAt ?? _startedAt ?? DateTime.now());

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: isStartDate
          ? 'Pilih Tanggal Mulai'
          : 'Pilih Tanggal Selesai',
    );

    if (pickedDate == null) return;

    setState(() {
      if (isStartDate) {
        _startedAt = pickedDate;

        if (_endedAt != null && _endedAt!.isBefore(pickedDate)) {
          _endedAt = null;
        }
      } else {
        _endedAt = pickedDate;
      }
    });
  }

  // Menyimpan pengalaman ke backend.
  Future<void> _saveExperience() async {
    if (!_formKey.currentState!.validate()) return;

    // Pastikan pengguna sudah login.
    final isLoggedIn = await AuthProvider.ensureLoggedIn(context);

    if (!mounted || !isLoggedIn) return;

    final authProvider = context.read<AuthProvider>();
    final token = authProvider.token;

    if (token == null) return;

    setState(() {
      _isSaving = true;
    });

    try {
      await _apiClient.createExperience(
        token: token,
        title: _titleController.text.trim(),
        category: _category.toLowerCase(),
        description: _descriptionController.text.trim(),
        endedAt: _isOngoing ? null : _endedAt,
      );

      if (!mounted) return;

      _showResultDialog();
    } on ApiException catch (error) {
      if (!mounted) return;

      if (error.statusCode == 401) {
        await authProvider.handleUnauthorized();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Sesi login berakhir. Silakan login kembali.',
            ),
          ),
        );

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => const LoginPage(),
          ),
          (route) => false,
        );
      } else if (error.statusCode == 403) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Kamu tidak memiliki izin untuk menambahkan pengalaman.',
            ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal menyimpan pengalaman: ${error.message}'),
          ),
        );
      }
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Terjadi kesalahan: $error'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  // Dialog setelah data berhasil disimpan.
  void _showResultDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Pengalaman Berhasil Ditambahkan'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Nama Pengalaman: ${_titleController.text.trim()}'),
                const SizedBox(height: 8),
                Text('Kategori: $_category'),
                const SizedBox(height: 8),
                Text('Deskripsi: ${_descriptionController.text.trim()}'),
                const SizedBox(height: 8),
                Text('Tanggal Mulai: ${_formatDate(_startedAt)}'),
                const SizedBox(height: 8),
                Text(
                  'Tanggal Selesai: ${_isOngoing ? 'Masih berlangsung' : _formatDate(_endedAt)}',
                ),
                const SizedBox(height: 8),
                Text(
                  'Status: ${_isOngoing ? 'Masih berlangsung' : 'Selesai'}',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context, true);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _apiClient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Pengalaman'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Form Tambah Pengalaman',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Masukkan informasi pengalaman yang ingin kamu tambahkan.',
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 24),

              // Nama pengalaman.
              TextFormField(
                controller: _titleController,
                maxLength: 100,
                decoration: const InputDecoration(
                  labelText: 'Nama Pengalaman',
                  hintText: 'Contoh: Web Developer Intern',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.work_outline),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama pengalaman wajib diisi.';
                  }
                  if (value.trim().length > 100) {
                    return 'Nama pengalaman maksimal 100 karakter.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Kategori pengalaman.
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: const InputDecoration(
                  labelText: 'Kategori Pengalaman',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category_outlined),
                ),
                items: _categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _category = value;
                    });
                  }
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Kategori pengalaman wajib dipilih.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Deskripsi.
              TextFormField(
                controller: _descriptionController,
                maxLength: 500,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi Pengalaman',
                  hintText: 'Jelaskan pengalaman dan tanggung jawabmu...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Deskripsi pengalaman wajib diisi.';
                  }
                  if (value.trim().length > 500) {
                    return 'Deskripsi maksimal 500 karakter.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Tanggal mulai.
              TextFormField(
                readOnly: true,
                controller: TextEditingController(
                  text: _formatDate(_startedAt),
                ),
                decoration: const InputDecoration(
                  labelText: 'Tanggal Mulai',
                  hintText: 'Pilih tanggal mulai',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                onTap: () => _selectDate(isStartDate: true),
                validator: (value) {
                  if (_startedAt == null) {
                    return 'Tanggal mulai wajib dipilih.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Status pengalaman.
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Pengalaman masih berlangsung'),
                value: _isOngoing,
                controlAffinity: ListTileControlAffinity.leading,
                onChanged: (value) {
                  setState(() {
                    _isOngoing = value ?? false;
                    if (_isOngoing) {
                      _endedAt = null;
                    }
                  });
                },
              ),

              // Tanggal selesai.
              if (!_isOngoing) ...[
                const SizedBox(height: 8),
                TextFormField(
                  readOnly: true,
                  controller: TextEditingController(
                    text: _formatDate(_endedAt),
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Tanggal Selesai',
                    hintText: 'Pilih tanggal selesai',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.event_available),
                  ),
                  onTap: () => _selectDate(isStartDate: false),
                  validator: (value) {
                    if (_endedAt == null) {
                      return 'Tanggal selesai wajib dipilih.';
                    }
                    if (_startedAt != null &&
                        _endedAt!.isBefore(_startedAt!)) {
                      return 'Tanggal selesai tidak boleh sebelum tanggal mulai.';
                    }
                    return null;
                  },
                ),
              ],

              const SizedBox(height: 24),

              // Tombol simpan.
              ElevatedButton.icon(
                onPressed: _isSaving ? null : _saveExperience,
                icon: _isSaving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.save),
                label: Text(
                  _isSaving ? 'Menyimpan...' : 'Simpan Pengalaman',
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
