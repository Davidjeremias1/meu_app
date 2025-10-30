import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/wallpaper.dart';
import 'storage_service.dart';

class DownloadService {
  static final Dio _dio = Dio();

  static Future<void> downloadWallpaper(Wallpaper wallpaper) async {
    final status = await Permission.storage.request();
    if (!status.isGranted) return;

    final dir = await getApplicationDocumentsDirectory();
    final filePath = '${dir.path}/${wallpaper.name}.jpg';

    await _dio.download(wallpaper.url, filePath);

    await StorageService.addDownloadedWallpaper(wallpaper);
  }
}
