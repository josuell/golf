import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class NoDataBloc extends StatelessWidget {
  final String? text;
  const NoDataBloc({super.key, this.text});

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 15,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: ColorsPallete.blue,
      ),
      child: Center(
        child: Text(
          text ?? word.noData,
          textAlign: TextAlign.center,
          style: textTheme.displayMedium,
        ),
      ),
    );
  }
}
