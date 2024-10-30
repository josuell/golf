import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/progression_note_screen.dart';
import 'package:inside_golf_mobile/app/widgets/button/square_image_button.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/string_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class SecteurContainer extends StatefulWidget {
  const SecteurContainer({super.key});

  @override
  State<SecteurContainer> createState() => _SecteurContainerState();
}

class _SecteurContainerState extends State<SecteurContainer> {
  int selectedNoteIndex = -1;

  List<GameSector> gameSectorList = [
    GameSector.putting,
    GameSector.autGreen,
    GameSector.attGreen,
    GameSector.faceoff,
  ];

  List<String> imageAssets = [
    AppImageAssets.putter1,
    AppImageAssets.putter2,
    AppImageAssets.putter3,
    AppImageAssets.putter4,
  ];

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme theme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          word.scores,
          style: theme.titleSmall,
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          word.scoresDescription,
          style: theme.labelLarge!.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(
          height: 12,
        ),
        SizedBox(
          height: MediaQuery.of(context).size.width / 4.65,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: gameSectorList.length > 4 ? 4 : gameSectorList.length,
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(right: index == 3 ? 0 : 8),
                child: SquareImageButton(
                  text: StringUtils.gameSectorName(gameSectorList[index], word),
                  isSelected: index == selectedNoteIndex,
                  image: imageAssets[index],
                  onPressed: () {
                    setState(() {
                      selectedNoteIndex = index;
                    });
                    pushWithNavBar(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProgressionNoteScreen(
                          title: word.myTrainingNote,
                          sector: gameSectorList[index],
                          imageUrl: AppImageAssets.putter1,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
        // GridView.builder(
        //   shrinkWrap: true,
        //   itemCount: gameSectorList.length,
        //   physics: const NeverScrollableScrollPhysics(),
        //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        //     crossAxisCount: 4,
        //     childAspectRatio: 1.05,
        //     crossAxisSpacing: 10,
        //   ),
        //   itemBuilder: (BuildContext context, int index) {
        // return SquareImageButton(
        //   text: StringUtils.gameSectorName(gameSectorList[index], word),
        //   isSelected: index == selectedNoteIndex,
        //   image: imageAssets[index],
        //   onPressed: () {
        //     setState(() {
        //       selectedNoteIndex = index;
        //     });
        //     pushWithNavBar(
        //       context,
        //       MaterialPageRoute(
        //         builder: (_) => ProgressionNoteScreen(
        //           title: word.myTrainingNote,
        //           sector: gameSectorList[index],
        //           imageUrl: AppImageAssets.putter1,
        //         ),
        //       ),
        //     );
        //   },
        // );
        //   },
        // )
      ],
    );
  }
}
