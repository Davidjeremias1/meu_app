import 'package:flutter/material.dart';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/wallpaper.dart';
import 'data/sample_data.dart';
import 'widgets/wallpaper_grid.dart';
import 'services/download_service.dart';
import 'services/storage_service.dart';
import 'pages/home_page.dart';
import 'pages/category_page.dart';
import 'pages/downloads_page.dart';
import 'models/wallpaper.dart';

import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter/material.dart';
import '../models/wallpaper.dart';

import 'package:flutter/material.dart';
import '../models/wallpaper.dart';
import '../data/sample_data.dart';
import '../widgets/wallpaper_grid.dart';

import '../services/download_service.dart';
import '../services/storage_service.dart';

import 'package:flutter/material.dart';
import '../models/wallpaper.dart';

import 'package:flutter/material.dart';
import '../models/wallpaper.dart';

import 'dart:io';
import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../data/sample_data.dart';

// Project structure and full file contents for a complete Flutter Wallpaper app

// ==========================
// lib/main.dart
// ==========================

import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WallpaperApp());
}

class WallpaperApp extends StatelessWidget {
  const WallpaperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'David Wallpapers',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const HomePage(),
    );
  }
}

// ==========================
// lib/models/wallpaper.dart
// ==========================

class Wallpaper {
  final String id;
  final String name;
  final String url;
  final String category;

  const Wallpaper({
    required this.id,
    required this.name,
    required this.url,
    required this.category,
  });
}

// ==========================
// lib/data/sample_data.dart
// ==========================

// 5 categories: Nature, Cities, Abstract, Space, Animals
// Each category has 10 sample high-quality Unsplash image URLs (public) - replace with your own if needed

const List<Wallpaper> sampleWallpapers = [
  // Nature (10)
  Wallpaper(
      id: 'nat1',
      name: 'Green Forest',
      url: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470',
      category: 'Nature'),
  Wallpaper(
      id: 'nat2',
      name: 'Misty Mountain',
      url:
          'https://images.unsplash.com/photo-1501785888041-af3ef285b470?ixlib=rb-4.0.3',
      category: 'Nature'),
  Wallpaper(
      id: 'nat3',
      name: 'Sunset Lake',
      url: 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee',
      category: 'Nature'),
  Wallpaper(
      id: 'nat4',
      name: 'Autumn Leaves',
      url: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e',
      category: 'Nature'),
  Wallpaper(
      id: 'nat5',
      name: 'Waterfall',
      url:
          'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=1350&q=80',
      category: 'Nature'),
  Wallpaper(
      id: 'nat6',
      name: 'Forest Path',
      url:
          'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=1200&q=80',
      category: 'Nature'),
  Wallpaper(
      id: 'nat7',
      name: 'Snow Peak',
      url: 'https://images.unsplash.com/photo-1519681393784-d120267933ba',
      category: 'Nature'),
  Wallpaper(
      id: 'nat8',
      name: 'River Bend',
      url:
          'https://images.unsplash.com/photo-1501785888041-af3ef285b470?crop=entropy&cs=tinysrgb&fit=max',
      category: 'Nature'),
  Wallpaper(
      id: 'nat9',
      name: 'Tropical',
      url: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e',
      category: 'Nature'),
  Wallpaper(
      id: 'nat10',
      name: 'Mountain Shadows',
      url: 'https://images.unsplash.com/photo-1523413651479-597eb2da0ad6',
      category: 'Nature'),

  // Cities (10)
  Wallpaper(
      id: 'city1',
      name: 'Neon Street',
      url: 'https://images.unsplash.com/photo-1508057198894-247b23fe5ade',
      category: 'Cities'),
  Wallpaper(
      id: 'city2',
      name: 'City Skyline',
      url: 'https://images.unsplash.com/photo-1467269204594-9661b134dd2b',
      category: 'Cities'),
  Wallpaper(
      id: 'city3',
      name: 'Old Town',
      url: 'https://images.unsplash.com/photo-1482192596544-9eb780fc7f66',
      category: 'Cities'),
  Wallpaper(
      id: 'city4',
      name: 'Bridge at Night',
      url: 'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa',
      category: 'Cities'),
  Wallpaper(
      id: 'city5',
      name: 'Street Cafe',
      url: 'https://images.unsplash.com/photo-1494976388531-d1058494cdd8',
      category: 'Cities'),
  Wallpaper(
      id: 'city6',
      name: 'Glass Towers',
      url: 'https://images.unsplash.com/photo-1486304873000-235643847519',
      category: 'Cities'),
  Wallpaper(
      id: 'city7',
      name: 'Market',
      url: 'https://images.unsplash.com/photo-1505765052102-9c7a4d6a6d7a',
      category: 'Cities'),
  Wallpaper(
      id: 'city8',
      name: 'Rooftops',
      url:
          'https://images.unsplash.com/photo-1482192596544-9eb780fc7f66?auto=format&fit=crop&w=1350&q=80',
      category: 'Cities'),
  Wallpaper(
      id: 'city9',
      name: 'Alleyway',
      url: 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c',
      category: 'Cities'),
  Wallpaper(
      id: 'city10',
      name: 'Subway Art',
      url: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34',
      category: 'Cities'),

  // Abstract (10)
  Wallpaper(
      id: 'abs1',
      name: 'Color Wave',
      url: 'https://images.unsplash.com/photo-1504198453319-5ce911bafcde',
      category: 'Abstract'),
  Wallpaper(
      id: 'abs2',
      name: 'Geometric',
      url: 'https://images.unsplash.com/photo-1496307042754-b4aa456c4a2d',
      category: 'Abstract'),
  Wallpaper(
      id: 'abs3',
      name: 'Liquid',
      url: 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97',
      category: 'Abstract'),
  Wallpaper(
      id: 'abs4',
      name: 'Blurry Lights',
      url: 'https://images.unsplash.com/photo-1505765052102-9c7a4d6a6d7a',
      category: 'Abstract'),
  Wallpaper(
      id: 'abs5',
      name: 'Pastel Shapes',
      url:
          'https://images.unsplash.com/photo-1504198453319-5ce911bafcde?auto=format&fit=crop&w=1350&q=80',
      category: 'Abstract'),
  Wallpaper(
      id: 'abs6',
      name: 'Particle',
      url: 'https://images.unsplash.com/photo-1549880338-65ddcdfd017b',
      category: 'Abstract'),
  Wallpaper(
      id: 'abs7',
      name: 'Smoke',
      url:
          'https://images.unsplash.com/photo-1504198453319-5ce911bafcde?crop=entropy',
      category: 'Abstract'),
  Wallpaper(
      id: 'abs8',
      name: 'Gradient Flow',
      url:
          'https://images.unsplash.com/photo-1496307042754-b4aa456c4a2d?auto=format&fit=crop&w=1200&q=80',
      category: 'Abstract'),
  Wallpaper(
      id: 'abs9',
      name: 'Color Burst',
      url:
          'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?auto=format&fit=crop&w=1350&q=80',
      category: 'Abstract'),
  Wallpaper(
      id: 'abs10',
      name: 'Minimal Lines',
      url:
          'https://images.unsplash.com/photo-1549880338-65ddcdfd017b?auto=format&fit=crop&w=1350&q=80',
      category: 'Abstract'),

  // Space (10)
  Wallpaper(
      id: 'sp1',
      name: 'Galaxy',
      url:
          'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?auto=format&fit=crop&w=1350&q=80',
      category: 'Space'),
  Wallpaper(
      id: 'sp2',
      name: 'Moon Surface',
      url:
          'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?ixlib=rb-4.0.3',
      category: 'Space'),
  Wallpaper(
      id: 'sp3',
      name: 'Starfield',
      url: 'https://images.unsplash.com/photo-1462331940025-496dfbfc7564',
      category: 'Space'),
  Wallpaper(
      id: 'sp4',
      name: 'Nebula',
      url:
          'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?crop=entropy',
      category: 'Space'),
  Wallpaper(
      id: 'sp5',
      name: 'Planet',
      url:
          'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?auto=format&fit=crop&w=1350&q=80',
      category: 'Space'),
  Wallpaper(
      id: 'sp6',
      name: 'Milky Way',
      url:
          'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?crop=entropy&cs=tinysrgb&fit=max',
      category: 'Space'),
  Wallpaper(
      id: 'sp7',
      name: 'Aurora',
      url:
          'https://images.unsplash.com/photo-1482192596544-9eb780fc7f66?crop=entropy',
      category: 'Space'),
  Wallpaper(
      id: 'sp8',
      name: 'Cosmic Dust',
      url:
          'https://images.unsplash.com/photo-1505765052102-9c7a4d6a6d7a?auto=format&fit=crop&w=1350&q=80',
      category: 'Space'),
  Wallpaper(
      id: 'sp9',
      name: 'Deep Space',
      url:
          'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?ixlib=rb-4.0.3',
      category: 'Space'),
  Wallpaper(
      id: 'sp10',
      name: 'Comet Trail',
      url:
          'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=1350&q=80',
      category: 'Space'),

  // Animals (10)
  Wallpaper(
      id: 'ani1',
      name: 'Lion',
      url: 'https://images.unsplash.com/photo-1517423440428-a5a00ad493e8',
      category: 'Animals'),
  Wallpaper(
      id: 'ani2',
      name: 'Eagle',
      url: 'https://images.unsplash.com/photo-1501706362039-c6e8091d43b6',
      category: 'Animals'),
  Wallpaper(
      id: 'ani3',
      name: 'Horses',
      url: 'https://images.unsplash.com/photo-1504208434309-cb69f4fe52b0',
      category: 'Animals'),
  Wallpaper(
      id: 'ani4',
      name: 'Fox',
      url: 'https://images.unsplash.com/photo-1508672019048-805c876b67e2',
      category: 'Animals'),
  Wallpaper(
      id: 'ani5',
      name: 'Wolf',
      url:
          'https://images.unsplash.com/photo-1508672019048-805c876b67e2?auto=format&fit=crop&w=1350&q=80',
      category: 'Animals'),
  Wallpaper(
      id: 'ani6',
      name: 'Butterfly',
      url: 'https://images.unsplash.com/photo-1501004318641-b39e6451bec6',
      category: 'Animals'),
  Wallpaper(
      id: 'ani7',
      name: 'Whale',
      url:
          'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1350&q=80',
      category: 'Animals'),
  Wallpaper(
      id: 'ani8',
      name: 'Tiger',
      url:
          'https://images.unsplash.com/photo-1508672019048-805c876b67e2?crop=entropy',
      category: 'Animals'),
  Wallpaper(
      id: 'ani9',
      name: 'Penguin',
      url:
          'https://images.unsplash.com/photo-1504208434309-cb69f4fe52b0?auto=format&fit=crop&w=1350&q=80',
      category: 'Animals'),
  Wallpaper(
      id: 'ani10',
      name: 'Panda',
      url:
          'https://images.unsplash.com/photo-1517423440428-a5a00ad493e8?auto=format&fit=crop&w=1350&q=80',
      category: 'Animals'),
];

// ==========================
// lib/services/download_service.dart
// ==========================

class DownloadService {
  static final Dio _dio = Dio();

  // Downloads image and returns saved file path (Android/iOS). Works on recent phones.
  static Future<String?> downloadImage(String url, String filename) async {
    try {
      if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
        final status = await Permission.storage.request();
        if (!status.isGranted) return null;

        final dir = await getApplicationDocumentsDirectory();
        final savePath = '${dir.path}/$filename';
        await _dio.download(url, savePath);
        return savePath;
      } else {
        // Web/desktop: return null (or implement web-specific save)
        return null;
      }
    } catch (e) {
      debugPrint('Download error: $e');
      return null;
    }
  }
}

// ==========================
// lib/services/storage_service.dart
// ==========================

class StorageService {
  static const String _downloadsKey = 'downloaded_wallpapers';

  static Future<void> saveDownloaded(String id, String path) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_downloadsKey) ?? [];
    list.removeWhere((e) => e.startsWith('$id|'));
    list.add('$id|$path');
    await prefs.setStringList(_downloadsKey, list);
  }

  static Future<List<Map<String, String>>> getDownloaded() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_downloadsKey) ?? [];
    return list.map((e) {
      final parts = e.split('|');
      return {'id': parts[0], 'path': parts.length > 1 ? parts[1] : ''};
    }).toList();
  }
}

// ==========================
// lib/widgets/wallpaper_grid.dart
// ==========================

class WallpaperGrid extends StatelessWidget {
  final List<Wallpaper> wallpapers;
  final void Function(Wallpaper) onTap;
  final void Function(Wallpaper) onDownload;

  const WallpaperGrid(
      {super.key,
      required this.wallpapers,
      required this.onTap,
      required this.onDownload});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.7,
      ),
      itemCount: wallpapers.length,
      itemBuilder: (context, index) {
        final w = wallpapers[index];
        return GestureDetector(
          onTap: () => onTap(w),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(w.url, fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Container(
                    color: Colors.grey.shade300,
                    child: const Center(child: CircularProgressIndicator()),
                  );
                }),
                Positioned(
                  left: 8,
                  top: 8,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(8)),
                    child: Text(w.name,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                ),
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        elevation: 4),
                    onPressed: () => onDownload(w),
                    icon: const Icon(Icons.download_rounded, size: 18),
                    label: const Text('Baixar', style: TextStyle(fontSize: 12)),
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

// ==========================
// lib/pages/home_page.dart
// ==========================

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCategory = 'All';
  List<Wallpaper> current = sampleWallpapers;
  List<String> categories = [
    'All',
    'Nature',
    'Cities',
    'Abstract',
    'Space',
    'Animals'
  ];
  TextEditingController searchCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final filtered = _filter(searchCtrl.text, selectedCategory);

    return Scaffold(
      appBar: AppBar(
        title: const Text('David Wallpapers'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.file_download_outlined),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const DownloadsPage()));
            },
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: searchCtrl,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Pesquisar em todas as categorias',
                prefixIcon: const Icon(Icons.search),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          SizedBox(
            height: 52,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final selected = cat == selectedCategory;
                return GestureDetector(
                  onTap: () => setState(() => selectedCategory = cat),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: selected
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Center(
                        child: Text(cat,
                            style: TextStyle(
                                color:
                                    selected ? Colors.white : Colors.black87))),
                  ),
                );
              },
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemCount: categories.length,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: WallpaperGrid(
              wallpapers: filtered,
              onTap: (w) => _openFull(context, w),
              onDownload: (w) => _download(w),
            ),
          ),
        ],
      ),
    );
  }

  List<Wallpaper> _filter(String query, String category) {
    final q = query.trim().toLowerCase();
    return sampleWallpapers.where((w) {
      final inCategory = category == 'All' ? true : w.category == category;
      final inQuery = q.isEmpty
          ? true
          : (w.name.toLowerCase().contains(q) ||
              w.category.toLowerCase().contains(q));
      return inCategory && inQuery;
    }).toList();
  }

  void _openFull(BuildContext context, Wallpaper w) {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => CategoryPage(wallpaper: w)));
  }

  Future<void> _download(Wallpaper w) async {
    final filename = '${w.id}.jpg';
    final path = await DownloadService.downloadImage(w.url, filename);
    if (path != null) {
      await StorageService.saveDownloaded(w.id, path);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Imagem baixada com sucesso')));
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text('Falha ao baixar (ver permissões / plataforma)')));
      }
    }
  }
}

// ==========================
// lib/pages/category_page.dart
// ==========================

class CategoryPage extends StatelessWidget {
  final Wallpaper wallpaper;
  const CategoryPage({super.key, required this.wallpaper});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(wallpaper.name)),
      body: Center(
        child: InteractiveViewer(
          child: Hero(
            tag: wallpaper.id,
            child: Image.network(wallpaper.url, fit: BoxFit.contain),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // aqui poderia abrir opções: baixar, compartilhar, definir wallpaper (native)
          showModalBottomSheet(
              context: context,
              builder: (_) => _BottomOptions(wallpaper: wallpaper));
        },
        label: const Text('Opções'),
        icon: const Icon(Icons.more_horiz),
      ),
    );
  }
}

class _BottomOptions extends StatelessWidget {
  final Wallpaper wallpaper;
  const _BottomOptions({required this.wallpaper});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.download_rounded),
              title: const Text('Baixar imagem'),
              onTap: () async {
                Navigator.pop(context);
                // call download via Navigator pop back to HomePage logic or use a provider
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content:
                        Text('Use o botão de baixar na grade para baixar')));
              },
            ),
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text('Compartilhar'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content:
                        Text('Compartilhar não implementado nesta versão')));
              },
            ),
            ListTile(
              leading: const Icon(Icons.wallpaper),
              title: const Text('Definir como papel de parede'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content:
                        Text('Definir wallpaper requer implementação nativa')));
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================
// lib/pages/downloads_page.dart
// ==========================

class DownloadsPage extends StatefulWidget {
  const DownloadsPage({super.key});

  @override
  State<DownloadsPage> createState() => _DownloadsPageState();
}

class _DownloadsPageState extends State<DownloadsPage> {
  List<Map<String, String>> downloaded = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await StorageService.getDownloaded();
    setState(() => downloaded = list);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Downloads')),
      body: downloaded.isEmpty
          ? const Center(child: Text('Ainda não baixaste imagens'))
          : ListView.builder(
              itemCount: downloaded.length,
              itemBuilder: (context, index) {
                final item = downloaded[index];
                final id = item['id']!;
                final path = item['path'] ?? '';
                final wp = sampleWallpapers.firstWhere((e) => e.id == id,
                    orElse: () => sampleWallpapers.first);
                return ListTile(
                  leading: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.network(wp.url,
                          width: 56, height: 56, fit: BoxFit.cover)),
                  title: Text(wp.name),
                  subtitle: Text(path),
                  trailing: IconButton(
                    icon: const Icon(Icons.open_in_new),
                    onPressed: () {
                      if (path.isEmpty) return;
                      // open file if possible
                      showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                              title: const Text('Local do ficheiro'),
                              content: Text(path)));
                    },
                  ),
                );
              },
            ),
    );
  }
}

/*
  ==========================
  Pubspec.yaml additions (add these dependencies)
  ==========================

  dependencies:
    flutter:
      sdk: flutter
    dio: ^5.2.1
    path_provider: ^2.0.14
    permission_handler: ^10.4.0
    shared_preferences: ^2.1.1

  Notes:
  - On Android add permissions in AndroidManifest for storage if targeting below Android 13 or use MediaStore for modern versions.
  - To set wallpapers and share images you will need platform-specific code or packages (not implemented fully here).

  ==========================
  How to run
  ==========================
  1. Add the files above into your Flutter project's lib/ folder following the structure described.
  2. Update pubspec.yaml with the dependencies and run:
     flutter pub get
  3. Run on a physical device (recommended) or web (some features like storage download will not work on web):
     flutter run -d edge

  ==========================
  Final notes
  ==========================
  - This project is modular (models, pages, widgets, services).
  - The download flow uses dio + path_provider + permission_handler; for production you should handle Android 13+ scoped storage properly.
  - For setting wallpaper and sharing you can integrate packages like `wallpaper_manager_flutter` (Android) and `share_plus`.
  - If you want, eu posso:
    * transformar o download para funcionar na web também
    * adicionar categorias dinâmicas e um backend
    * adicionar animações e paginação (infinite scroll)
    * criar o APK pronto para Play Store

*/
