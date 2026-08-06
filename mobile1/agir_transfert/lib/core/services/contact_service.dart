import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:path_provider/path_provider.dart';

class ContactService extends ChangeNotifier {
  static final ContactService _instance = ContactService._internal();
  factory ContactService() => _instance;
  ContactService._internal();

  List<Contact>? contacts;
  bool permissionDenied = false;
  bool isLoading = false;
  bool hasInitialized = false;
  static const String _contactsCacheFile = 'cached_contacts.json';

  Future<File> _getCacheFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$_contactsCacheFile');
  }

  /// Loads contacts from cache instantly, then updates in background.
  Future<void> fetchContacts({bool forceRefresh = false}) async {
    if (isLoading) return;

    // Load from persistent cache first if we haven't already
    if (contacts == null) {
      try {
        final file = await _getCacheFile();
        if (await file.exists()) {
          final String cachedJson = await file.readAsString();
          final List<dynamic> decoded = json.decode(cachedJson);
          contacts = decoded.map((e) => Contact.fromJson(e)).toList();
          notifyListeners();
        }
      } catch (e) {
        // Ignore cache errors
      }
    }

    if (contacts != null && !forceRefresh && hasInitialized) return;

    isLoading = true;
    notifyListeners();

    bool hasPermission = await FlutterContacts.requestPermission(readonly: true);
    if (!hasPermission) {
      permissionDenied = true;
      isLoading = false;
      hasInitialized = true;
      notifyListeners();
      return;
    }

    permissionDenied = false;
    
    // Fetch new contacts silently in background
    final newContacts = await FlutterContacts.getContacts(withProperties: true);
    contacts = newContacts;
    isLoading = false;
    hasInitialized = true;
    notifyListeners();

    // Save to persistent cache file (much safer for huge lists than SharedPreferences)
    try {
      final file = await _getCacheFile();
      final List<Map<String, dynamic>> jsonList = newContacts.map((c) => c.toJson()).toList();
      await file.writeAsString(json.encode(jsonList));
    } catch (e) {
      // Ignore save errors
    }
  }
}
