import 'package:flutter/foundation.dart';
import '../../../core/models/user_model.dart';
import '../../../core/services/mock_data_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isAuthenticated = false;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Mock authentication delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock authentication logic
    if (email.isNotEmpty && password.isNotEmpty) {
      _currentUser = MockDataService.getMockUser();
      _isAuthenticated = true;
      _isLoading = false;
      notifyListeners();
      return true;
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  void logout() {
    _currentUser = null;
    _isAuthenticated = false;
    notifyListeners();
  }
}
