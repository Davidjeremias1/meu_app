import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../widgets/wallpaper_grid.dart';
import '../models/wallpaper.dart';

class DownloadsPage extends StatefulWidget {
  @override
  _DownloadsPageState createState() => _DownloadsPageState();
}

class _DownloadsPageState extends State<DownloadsPage> {
  List<Wallpaper> downloaded = [];

  @override
  void initState() {
    super.initState();
    loadDownloads();
  }

  void loadDownloads() async {
    final data = await StorageService.getDownloadedWallpapers();
    setState(() {
      downloaded = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Downloads')),
      body: downloaded.isEmpty
          ? Center(child: Text('Nenhuma imagem baixada'))
          : WallpaperGrid(wallpapers: downloaded, onTap: (w) {}),
    );
  }
}
