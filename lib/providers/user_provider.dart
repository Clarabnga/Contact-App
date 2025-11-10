import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_project/models/call_log_model.dart';
import '../../models/user_model.dart';

class UserProvider extends ChangeNotifier {
  List<User> _allUsers = [];
  List<User> get allUsers =>
      _allUsers; //getter to allow other widgets to read the filtered users
  static const _usersKey = 'users_key';

  List<CallLog> get callHistory => _callHistory;
  List<CallLog> _callHistory = [];
  static const _callsKey = 'calls_key';

  SortOption _currentSortOption = SortOption.az;
  SortOption get currentSortOption => _currentSortOption;

  UserProvider() {
    _loadUsers();
    _loadCallHistory();
  }

  Future<void> _saveUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final String userJson = jsonEncode(
      _allUsers.map((user) => user.toJson()).toList(),
    );
    await prefs.setString(_usersKey, userJson);
  }

  Future<void> _loadUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final String? userJson = prefs.getString(_usersKey);

    if (userJson != null) {
      final List<dynamic> jsonList = jsonDecode(userJson);
      _allUsers = jsonList.map((json) => User.fromJson(json)).toList();
      sortUsers(_currentSortOption);
    }
  }

  List<User> searchUsers(String query) {
    if (query.isEmpty) {
      return [];
    }
    String lowerCaseQuery = query.toLowerCase();
    return _allUsers.where((user) {
      return user.name.toLowerCase().contains(lowerCaseQuery);
    }).toList();
  }

  void sortUsers(SortOption option, {bool notify = true}) {
    _currentSortOption = option;

    switch (option) {
      case SortOption.az:
        _allUsers.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortOption.za:
        _allUsers.sort(((a, b) => b.name.compareTo(a.name)));
        break;
      case SortOption.recentlyAdded:
        _allUsers.sort(((a, b) => b.createdAt.compareTo(a.createdAt)));
        break;
      case SortOption.recentlyUpdated:
        _allUsers.sort(((a, b) => b.updatedAt.compareTo(a.updatedAt)));
        break;
    }
    if (notify) {
      notifyListeners();
    }
  }

  void addUser(User newUser) {
    _allUsers.insert(0, newUser);
    sortUsers(_currentSortOption);
    _saveUsers();
  }

  void deleteUser(User deletedUser) {
    _allUsers.removeWhere((user) => user.id == deletedUser.id);
    sortUsers(_currentSortOption);
    _saveUsers();
  }

  void updateUser(User updatedUser) {
    final index = _allUsers.indexWhere((user) => user.id == updatedUser.id);
    if (index != -1) {
      _allUsers[index] = updatedUser;
      sortUsers(_currentSortOption);
      _saveUsers();
    }
  }

  Future<void> _saveCallHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String callsJson =
        jsonEncode(_callHistory.map((call) => call.toJson()));
    await prefs.setString(_callsKey, callsJson);
  }

  Future<void> _loadCallHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String? callsJson = prefs.getString(_callsKey);

    if (callsJson != null) {
      final List<dynamic> jsonList = jsonDecode(callsJson);
      _callHistory = jsonList.map((json) => CallLog.fromJson(json)).toList();
      notifyListeners();
    }
  }

  void addCallLog(User user, CallType type) {
    final newLog = CallLog(
        contactName: user.name, callTime: DateTime.now(), callType: type);
    _callHistory.insert(0, newLog);
    _saveCallHistory();
    notifyListeners();
  }
  }
