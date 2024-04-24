import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';

class ImportVideoButton extends StatelessWidget {
  final Function() onImportVideo;
  const ImportVideoButton({super.key, required this.onImportVideo});

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme theme = Theme.of(context).textTheme;
    return GestureDetector(
        child: Container(
      width: MediaQuery.of(context).size.width / 2 - 20,
      height: MediaQuery.of(context).size.width / 2 - 20,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16), color: ColorsPallete.blue80),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            height: 66,
            width: 66,
            child: CircleAvatar(
              backgroundColor: ColorsPallete.green60,
              child: Icon(
                Icons.add,
                color: ColorsPallete.blue80,
                size: 29,
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            word.importVideo,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: theme.labelLarge!
                .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
          )
        ],
      ),
    ));
  }
}
