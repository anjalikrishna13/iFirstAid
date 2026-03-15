import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../data/first_aid_data.dart';

class SavedTopicsService {
  static const String _savesKey = 'saved_topics';
  static List<FirstAidTopic> _cachedTopics = [];

  /// Save a topic
  static Future<void> saveTopic(FirstAidTopic topic) async {
    final prefs = await SharedPreferences.getInstance();
    final savedTopics = await _loadFromPrefs(prefs);

    // Check if already saved
    if (!savedTopics.any((t) => t.title == topic.title)) {
      savedTopics.add(topic);
      await _saveToPrefs(prefs, savedTopics);
    }
  }

  /// Remove a saved topic
  static Future<void> removeTopic(String title) async {
    final prefs = await SharedPreferences.getInstance();
    final savedTopics = await _loadFromPrefs(prefs);
    savedTopics.removeWhere((t) => t.title == title);
    await _saveToPrefs(prefs, savedTopics);
  }

  /// Get all saved topics
  static Future<List<FirstAidTopic>> getSavedTopics() async {
    final prefs = await SharedPreferences.getInstance();
    return _loadFromPrefs(prefs);
  }

  /// Check if a topic is saved
  static Future<bool> isTopicSaved(String title) async {
    final savedTopics = await getSavedTopics();
    return savedTopics.any((t) => t.title == title);
  }

  // Private methods

  static Future<void> _saveToPrefs(
      SharedPreferences prefs, List<FirstAidTopic> topics) async {
    _cachedTopics = topics;
    final jsonList = topics
        .map((topic) => {
              'title': topic.title,
              'description': topic.description,
              'imageUrl': topic.imageUrl,
              'steps': topic.steps,
            })
        .toList();
    await prefs.setString(_savesKey, jsonEncode(jsonList));
  }

  static Future<List<FirstAidTopic>> _loadFromPrefs(SharedPreferences prefs) async {
    final jsonString = prefs.getString(_savesKey);
    if (jsonString == null) {
      _cachedTopics = [];
      return [];
    }

    try {
      final jsonList = jsonDecode(jsonString) as List;
      _cachedTopics = jsonList
          .map((json) => FirstAidTopic(
                title: json['title'] as String,
                description: json['description'] as String,
                imageUrl: json['imageUrl'] as String,
                steps: List<String>.from(json['steps'] as List),
              ))
          .toList();
      return _cachedTopics;
    } catch (e) {
      _cachedTopics = [];
      return [];
    }
  }
}
