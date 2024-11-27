import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:provider/provider.dart';

import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

class VideoTitle extends StatefulWidget {
  final BetterPlayerController betterPlayerController;
  final String? title;
  final String url;
  const VideoTitle(this.url, {required this.betterPlayerController, this.title, super.key});

  @override
  State<VideoTitle> createState() => _VideoTitleState();
}

class _VideoTitleState extends State<VideoTitle> {
  BetterPlayerController? _betterPlayerController;
  late String title;
  late String url;

  @override
  Widget build(BuildContext context) {
    return Consumer<TestingProvider>(builder: (context, testingProvider, _) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 13.0),
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: CustomAppBar(
                title: title,
                onPressed: () {
                  testingProvider.resetTestOptions();
                },
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: CustomBetterPlayer(
              controller: _betterPlayerController!,
            ),
          ),
        ],
      );
    });
  }

  @override
  void initState() {
    super.initState();
    title = widget.title ?? "";
    url = widget.url;
    _betterPlayerController = widget.betterPlayerController;
  }
}
