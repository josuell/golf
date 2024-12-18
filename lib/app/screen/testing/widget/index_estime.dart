import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../widgets/avatar/network_circle_avatar.dart';

class IndexEstime extends StatefulWidget {
  const IndexEstime({super.key});

  @override
  State<IndexEstime> createState() => _IndexEstimeState();
}

class _IndexEstimeState extends State<IndexEstime> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<TestingProvider>(builder: (context, provider, _) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Stack(
            children: [
              Container(
                width: 83,
                height: 78,
                decoration: BoxDecoration(
                    color: ColorsPallete.green60,
                    shape: BoxShape.circle,
                    border: Border.all(color: ColorsPallete.green90, width: 2)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      (provider.getHCP() != null)
                          ? provider.getHCPString()
                          : "-",
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: provider.getHCPFontSize()),
                    ),
                    Text(
                      word.hcp,
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium!
                          .copyWith(
                              color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                child: NetworkCircleAvatar(
                    borderColor: ColorsPallete.green90,
                    size: 24,
                    imageUrl:
                        Provider.of<ProfilProvider>(context, listen: false)
                            .profil
                            .imageUrl),
              ),
            ],
          ),
          Text(
            word.indexEstime,
            style: Theme.of(context)
                .textTheme
                .displayLarge!
                .copyWith(fontWeight: FontWeight.bold),
          )
        ],
      );
    });
  }
}
