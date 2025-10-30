import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../widgets/wallpaper_grid.dart';

class CategoryPage extends StatelessWidget {
  final String category;

  CategoryPage({required this.category});

  @override
  Widget build(BuildContext context) {
    final categoryWallpapers =
        wallpapers.where((w) => w.category == category).toList();

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: WallpaperGrid(wallpapers: categoryWallpapers, onTap: (w) {}),
    );
  }
}
