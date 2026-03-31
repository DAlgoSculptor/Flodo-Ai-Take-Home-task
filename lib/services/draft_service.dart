import 'package:shared_preferences/shared_preferences.dart';

class DraftService {
  static const String _draftTitleKey = 'draft_title';
  static const String _draftDescriptionKey = 'draft_description';
  static const String _draftDueDateKey = 'draft_due_date';
  static const String _draftStatusKey = 'draft_status';
  static const String _draftBlockedByKey = 'draft_blocked_by';

  static Future<void> saveDraft({
    String? title,
    String? description,
    int? dueDate,
    int? status,
    String? blockedBy,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    
    if (title != null) await prefs.setString(_draftTitleKey, title);
    if (description != null) await prefs.setString(_draftDescriptionKey, description);
    if (dueDate != null) await prefs.setInt(_draftDueDateKey, dueDate);
    if (status != null) await prefs.setInt(_draftStatusKey, status);
    if (blockedBy != null) await prefs.setString(_draftBlockedByKey, blockedBy);
  }

  static Future<Map<String, dynamic>> getDraft() async {
    final prefs = await SharedPreferences.getInstance();
    
    return {
      'title': prefs.getString(_draftTitleKey),
      'description': prefs.getString(_draftDescriptionKey),
      'dueDate': prefs.getInt(_draftDueDateKey),
      'status': prefs.getInt(_draftStatusKey),
      'blockedBy': prefs.getString(_draftBlockedByKey),
    };
  }

  static Future<void> clearDraft() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_draftTitleKey);
    await prefs.remove(_draftDescriptionKey);
    await prefs.remove(_draftDueDateKey);
    await prefs.remove(_draftStatusKey);
    await prefs.remove(_draftBlockedByKey);
  }
}
