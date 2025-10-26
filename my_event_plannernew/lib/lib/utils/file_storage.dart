import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/event.dart';

class FileStorage {
  static Future<String> _getFilePath() async {
    final dir = await getApplicationDocumentsDirectory();
    return '${dir.path}/events.json';
  }

  static Future<List<Event>> loadEvents() async {
    try {
      final path = await _getFilePath();
      final file = File(path);

      if (!file.existsSync()) return [];
      final content = await file.readAsString();
      final data = json.decode(content) as List;

      return data.map((e) => Event.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  static Future<void> saveEvents(List<Event> events) async {
    final path = await _getFilePath();
    final file = File(path);
    await file.writeAsString(
      json.encode(events.map((e) => e.toJson()).toList()),
    );
  }
}
