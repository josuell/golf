import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class LibraryDialog extends StatelessWidget {
  final String title;
  final List<String> libraryList;
  final void Function(int index, String value)? onTap;
  final EdgeInsets? insetPadding;
  const LibraryDialog({
    super.key,
    required this.title,
    required this.libraryList,
    this.onTap,
    this.insetPadding,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return AlertDialog(
      insetPadding: insetPadding ??
          const EdgeInsets.symmetric(vertical: 140, horizontal: 16),
      backgroundColor: Colors.transparent,
      titlePadding: EdgeInsets.zero,
      title: Container(
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: const Color(0xFF0B1D37).withOpacity(0.75),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        padding: const EdgeInsets.all(16),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: textTheme.labelLarge?.copyWith(
            fontSize: 18,
            color: Colors.white,
          ),
        ),
      ),
      content: Container(
        height: double.maxFinite,
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: const Color(0xFF0B1D37).withOpacity(0.75),
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
        ),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 0),
              child: Divider(
                color: ColorsPallete.gray10,
                height: 2,
                thickness: 0.5,
              ),
            ),
            Flexible(
              child: ListView.separated(
                separatorBuilder: (context, index) => const Divider(
                  color: ColorsPallete.gray10,
                  height: 2,
                  thickness: 0.5,
                ),
                shrinkWrap: true,
                itemCount: libraryList.length,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemBuilder: (context, index) {
                  return ListTile(
                    onTap: () {
                      if (onTap != null) {
                        onTap!(index, libraryList[index]);
                      }
                    },
                    title: Text(
                      textAlign: TextAlign.center,
                      libraryList[index],
                      style: const TextStyle(color: Colors.white),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      contentPadding: EdgeInsets.zero,
      actionsPadding: const EdgeInsets.symmetric(vertical: 8),
      actions: [
        CustomButton(
          backgroundColor: const Color(0xFF0B1D37).withOpacity(0.75),
          borderColor: const Color(0xFF0B1D37).withOpacity(0.75),
          radius: 16,
          height: 56,
          onPressed: () {
            Navigator.of(context).pop();
          },
          text: Text(
            word.cancel,
            style: textTheme.displayLarge!.copyWith(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        )
      ],
    );
  }
}
