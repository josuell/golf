import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class SmallGallery extends StatefulWidget {
  const SmallGallery({super.key});

  @override
  State<SmallGallery> createState() => _SmallGalleryState();
}

class _SmallGalleryState extends State<SmallGallery> {
  List<String> imagePaths = [];
  Future<void> _getImages() async {
    try {
      List<Directory> potenetialDirectories =
          await _getPotentialImageDirectories();
      List<String> paths = [];

      for (Directory dir in potenetialDirectories) {
        paths.addAll(await _imagePathsOfaDir(dir));
      }
      print(paths);

      setState(() {
        imagePaths = paths;
      });
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<List<Directory>> _getPotentialImageDirectories() async {
    List<Directory> potentialDirectories = [];
    final List<Directory?> appDirs = [
      await getExternalStorageDirectory(),
      await getApplicationDocumentsDirectory(),
      await getApplicationSupportDirectory(), // For some Android devices
    ];

    if (Platform.isAndroid == true) {
      appDirs.addAll([
        Directory('/storage/emulated/0/DCIM'), // For some Android devices
        Directory('/storage/emulated/0/Pictures'),
      ]);
    }

    for (Directory? dir in appDirs) {
      if (dir != null && await dir.exists()) {
        potentialDirectories.add(dir);
      }
    }

    return potentialDirectories;
  }

  Future<List<String>> _imagePathsOfaDir(Directory dir) async {
    List<String> paths = [];
    var entities = dir.listSync(recursive: true);
    for (FileSystemEntity entity in entities) {
      if (entity is File && _isImage(entity.path.toLowerCase())) {
        paths.add(entity.path);
      } else if (entity is Directory) {
        paths.addAll(await _imagePathsOfaDir(entity));
      }
    }
    return paths;
  }

  bool _isImage(String path) {
    return path.endsWith(".jpg") ||
        path.endsWith(".jpeg") ||
        path.endsWith(".png");
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getImages();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
