import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class AuthRepository extends ChangeNotifier {
  final SharedPreferences _prefs;
  UserModel? _currentUser;
  bool _isGuest = false;

  static const String _userKey = 'current_user';
  static const String _usersKey = 'registered_users';
  static const String _isGuestKey = 'is_guest';

  AuthRepository(this._prefs) {
    _loadUser();
  }

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isGuest => _isGuest;
  bool get isAuthenticated => _currentUser != null || _isGuest;

  void _loadUser() {
    final userJson = _prefs.getString(_userKey);
    _isGuest = _prefs.getBool(_isGuestKey) ?? false;
    if (userJson != null) {
      _currentUser = UserModel.fromJson(json.decode(userJson));
    }
  }

  Future<Map<String, dynamic>> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final usersJson = _prefs.getString(_usersKey);
    Map<String, dynamic> users = {};
    if (usersJson != null) {
      users = Map<String, dynamic>.from(json.decode(usersJson));
    }

    if (users.containsKey(email)) {
      return {'success': false, 'message': 'Email sudah terdaftar'};
    }

    final newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      fullName: fullName,
      email: email,
      createdAt: DateTime.now(),
    );

    users[email] = {
      'user': newUser.toJson(),
      'password': password,
    };

    await _prefs.setString(_usersKey, json.encode(users));

    _currentUser = newUser;
    _isGuest = false;
    await _prefs.setString(_userKey, json.encode(newUser.toJson()));
    await _prefs.setBool(_isGuestKey, false);

    notifyListeners();
    return {'success': true, 'message': 'Akun berhasil dibuat!'};
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final usersJson = _prefs.getString(_usersKey);
    if (usersJson == null) {
      return {'success': false, 'message': 'Email atau kata sandi salah'};
    }

    final users = Map<String, dynamic>.from(json.decode(usersJson));

    if (!users.containsKey(email)) {
      return {'success': false, 'message': 'Email atau kata sandi salah'};
    }

    final userData = users[email] as Map<String, dynamic>;
    if (userData['password'] != password) {
      return {'success': false, 'message': 'Email atau kata sandi salah'};
    }

    final user = UserModel.fromJson(userData['user']);
    _currentUser = user;
    _isGuest = false;
    await _prefs.setString(_userKey, json.encode(user.toJson()));
    await _prefs.setBool(_isGuestKey, false);

    notifyListeners();
    return {'success': true, 'message': 'Berhasil masuk!'};
  }

  Future<void> loginAsGuest() async {
    _isGuest = true;
    _currentUser = null;
    await _prefs.setBool(_isGuestKey, true);
    await _prefs.remove(_userKey);
    notifyListeners();
  }

  Future<void> logout() async {
    _currentUser = null;
    _isGuest = false;
    await _prefs.remove(_userKey);
    await _prefs.setBool(_isGuestKey, false);
    notifyListeners();
  }

  Future<bool> updateProfile({
    required String fullName,
    String? photoUrl,
  }) async {
    if (_currentUser == null) return false;

    final updatedUser = _currentUser!.copyWith(
      fullName: fullName,
      photoUrl: photoUrl,
    );

    _currentUser = updatedUser;

    final usersJson = _prefs.getString(_usersKey);
    if (usersJson != null) {
      final users = Map<String, dynamic>.from(json.decode(usersJson));
      if (users.containsKey(updatedUser.email)) {
        final userData = users[updatedUser.email] as Map<String, dynamic>;
        userData['user'] = updatedUser.toJson();
        users[updatedUser.email] = userData;
        await _prefs.setString(_usersKey, json.encode(users));
      }
    }

    await _prefs.setString(_userKey, json.encode(updatedUser.toJson()));
    notifyListeners();
    return true;
  }

  Future<void> incrementQuizCount(int newScore) async {
    if (_currentUser == null) return;

    final updatedUser = _currentUser!.copyWith(
      totalQuizPlayed: _currentUser!.totalQuizPlayed + 1,
      bestScore: newScore > _currentUser!.bestScore ? newScore : _currentUser!.bestScore,
    );

    _currentUser = updatedUser;

    final usersJson = _prefs.getString(_usersKey);
    if (usersJson != null) {
      final users = Map<String, dynamic>.from(json.decode(usersJson));
      if (users.containsKey(updatedUser.email)) {
        final userData = users[updatedUser.email] as Map<String, dynamic>;
        userData['user'] = updatedUser.toJson();
        users[updatedUser.email] = userData;
        await _prefs.setString(_usersKey, json.encode(users));
      }
    }

    await _prefs.setString(_userKey, json.encode(updatedUser.toJson()));
    notifyListeners();
  }
}