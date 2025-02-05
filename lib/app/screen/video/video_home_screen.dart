import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class VideoHomeScreen extends StatefulWidget {
  const VideoHomeScreen({super.key});

  @override
  State<VideoHomeScreen> createState() => _VideoHomeScreenState();
}

class _VideoHomeScreenState extends State<VideoHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
          height: MediaQuery.of(context).size.height - 100,
          child: Center(
            child: Column(
              children: [
                NoDataBloc(
                  text: AppLocalizations.of(context)!.comingSoon,
                ),
                TextButton(
                  onPressed: () {
                    throw Exception("Test Exception");
                  },
                  child: const Text("Throw Test Exception"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
