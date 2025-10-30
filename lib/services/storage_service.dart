import 'package:shared_preferences/shared_preferences.dart';
import '../models/wallpaper.dart';
import 'dart:convert';

class StorageService {
  static const _key = 'downloaded_wallpapers';

  static Future<void> addDownloadedWallpaper(Wallpaper w) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    list.add(
      jsonEncode({'name': w.name, 'url': w.url, 'category': w.category}),
    );
    await prefs.setStringList(_key, list);
  }

  static Future<List<Wallpaper>> getDownloadedWallpapers() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    return list.map((e) {
      final map = jsonDecode(e);
      return Wallpaper(
        name: map['name'],
        url: map['url'],
        category: map['category'],
      );
    }).toList();
  }
}
