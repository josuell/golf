import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/insert_widget.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class MorphotypesScreen extends StatelessWidget {
  const MorphotypesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CustomBackButton(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    word.programs,
                    style: textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            SingleChildScrollView(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 5,
                crossAxisSpacing: 5,
                children: List.generate(
                    10,
                    (index) => const InsertWidget(
                        background: CustomCachedImage(
                          imageUrl: "",
                        ),
                        text: Center(
                          child: Text("morphotypes"),
                        ),
                        value: null)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
