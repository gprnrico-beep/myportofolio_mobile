
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../services/api_client.dart';
import '../screens/login.dart';

class AuthProvider extends ChangeNotifier {
  final ApiClient _apiClient = ApiClient();

  String? _token;
  String? _username;
  bool _isLoading = false;
  String? _errorMessage;

  String? get token => _token;
  String? get username => _username;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  bool get isLoggedIn => _token != null;

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _token = await _apiClient.login(username, password);
      _username = username;
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    final currentToken = _token;

    if (currentToken == null) return;

    _token = null;
    _username = null;
    _errorMessage = null;
    notifyListeners();

    try {
      await _apiClient.logout(currentToken);
    } catch (e) {
      debugPrint('Logout API gagal: $e');
    }
  }

  // Menangani token yang ditolak backend.
  Future<void> handleUnauthorized() async {
    _token = null;
    _username = null;
    _errorMessage = null;
    notifyListeners();
  }

  // Memastikan pengguna login sebelum mengakses halaman tertentu.
  static Future<bool> ensureLoggedIn(BuildContext context) async {
    final authProvider = context.read<AuthProvider>();

    if (authProvider.isLoggedIn) {
      return true;
    }

    final shouldLogin = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );

    return shouldLogin == true && authProvider.isLoggedIn;
  }

  @override
  void dispose() {
    _apiClient.dispose();
    super.dispose();
  }
}
