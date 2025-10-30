import 'package:flutter/material.dart';
import '../models/wallpaper.dart';

class WallpaperGrid extends StatelessWidget {
  final List<Wallpaper> wallpapers;
  final Function(Wallpaper) onTap;

  WallpaperGrid({required this.wallpapers, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.66,
      ),
      itemCount: wallpapers.length,
      itemBuilder: (context, index) {
        final wallpaper = wallpapers[index];
        return GestureDetector(
          onTap: () => onTap(wallpaper),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(wallpaper.url, fit: BoxFit.cover),
          ),
        );
      },
    );
  }
}
