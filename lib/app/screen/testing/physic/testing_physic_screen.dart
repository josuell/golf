import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/video_title.dart';

class TestingPhysicScreen extends StatefulWidget {
  const TestingPhysicScreen({super.key});

  @override
  State<TestingPhysicScreen> createState() => _TestingPhysicScreenState();
}

class _TestingPhysicScreenState extends State<TestingPhysicScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: VideoTitle("url"),
    );
  }
}
