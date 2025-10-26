import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import 'device_service.dart';
import 'firestore_service.dart';

enum AuthStatus { unknown, notRegistered, pendingApproval, approved }

class AuthService extends ChangeNotifier {
  final FirestoreService firestoreService;

  UserModel? _currentUser;
  AuthStatus _authStatus = AuthStatus.unknown;
  String? _deviceId;
  String? _deviceModel;

  // Chiavi per SharedPreferences
  static const String _hasRegisteredKey = 'has_registered';
  static const String _userIdKey = 'user_id';

  UserModel? get currentUser => _currentUser;
  AuthStatus get authStatus => _authStatus;
  String? get deviceId => _deviceId;
  String? get deviceModel => _deviceModel;

  AuthService({required this.firestoreService});

  /// Controlla stato autenticazione - LOGIN AUTOMATICO
  Future<void> checkAuthStatus() async {
    try {
      _deviceId = await DeviceService.getDeviceId();
      _deviceModel = await DeviceService.getDeviceModel();

      if (_deviceId == null || _deviceId == 'unknown') {
        _authStatus = AuthStatus.notRegistered;
        notifyListeners();
        return;
      }

      // Controlla se l'utente ha già fatto la registrazione
      final prefs = await SharedPreferences.getInstance();
      final hasRegistered = prefs.getBool(_hasRegisteredKey) ?? false;

      if (!hasRegistered) {
        // Prima volta - deve registrarsi
        _authStatus = AuthStatus.notRegistered;
        notifyListeners();
        return;
      }

      // Già registrato - controlla su Firebase
      final user = await firestoreService.getUserByAndroidId(_deviceId!);

      if (user == null) {
        // Utente non trovato su Firebase (strano, ma resetta)
        await prefs.setBool(_hasRegisteredKey, false);
        _authStatus = AuthStatus.notRegistered;
      } else if (user.approved) {
        // Approvato - LOGIN AUTOMATICO
        _currentUser = user;
        _authStatus = AuthStatus.approved;
        await prefs.setString(_userIdKey, user.id);
      } else {
        // In attesa di approvazione
        _currentUser = user;
        _authStatus = AuthStatus.pendingApproval;
      }

      notifyListeners();
    } catch (e) {
      print('Errore controllo autenticazione: $e');
      _authStatus = AuthStatus.unknown;
      notifyListeners();
    }
  }

  /// Registra nuovo utente - SOLO PRIMA VOLTA
  Future<bool> register(String name, String country) async {
    try {
      _deviceId ??= await DeviceService.getDeviceId();
      _deviceModel ??= await DeviceService.getDeviceModel();

      if (_deviceId == 'unknown') {
        return false;
      }

      final user = await firestoreService.registerUser(
        androidId: _deviceId!,
        name: name,
        deviceModel: _deviceModel!,
        country: country,
      );

      if (user != null) {
        _currentUser = user;
        _authStatus = user.approved
            ? AuthStatus.approved
            : AuthStatus.pendingApproval;

        // Salva che l'utente ha completato la registrazione
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_hasRegisteredKey, true);
        await prefs.setString(_userIdKey, user.id);

        notifyListeners();
        return true;
      }

      return false;
    } catch (e) {
      print('Errore registrazione: $e');
      return false;
    }
  }

  /// Logout - cancella dati locali
  Future<void> logout() async {
    _currentUser = null;
    _authStatus = AuthStatus.notRegistered;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_hasRegisteredKey);
    await prefs.remove(_userIdKey);

    notifyListeners();
  }
}
