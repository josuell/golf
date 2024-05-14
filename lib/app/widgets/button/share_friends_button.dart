import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/utils/provider/utils_provider.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/custom_circle_avatar.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class ShareWithFriendsButton extends StatelessWidget {
  static final List<String> _avatarList = [
    AppImageAssets.avatar1,
    AppImageAssets.avatar2,
    AppImageAssets.avatar3,
    AppImageAssets.avatar4,
  ];

  const ShareWithFriendsButton({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<UtilsProvider>(builder: (context, provider, child) {
      return LoaderWrapper(
        isLoading: provider.isLoading,
        child: GestureDetector(
          onTap: () async {
            try {
              var link = await provider.shareLink();
              await Share.share(link);
            } catch (error) {
              if (context.mounted) {
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (_) {
                    return PopScope(
                      canPop: true,
                      child: MessageDialog(
                        text: word.shareLinkError,
                        dialogType: DialogType.error,
                      ),
                    );
                  },
                );
              }
            }
          },
          child: Container(
            padding: const EdgeInsets.all(8),
            height: 59,
            decoration: BoxDecoration(
                color: ColorsPallete.blue,
                borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                avatarsContainer(4),
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        height: double.maxFinite,
                        width: 2,
                        color: ColorsPallete.blue80,
                      ),
                      const Spacer(),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            word.inviteFriends,
                            style: textTheme.titleSmall!.copyWith(fontSize: 18),
                          ),
                          Text(
                            word.inviteFriends2,
                            overflow: TextOverflow.clip,
                            textAlign: TextAlign.center,
                            style: textTheme.displaySmall,
                          )
                        ],
                      ),
                      const Spacer(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget avatarsContainer(int totalItems) {
    return Expanded(
      child: Center(
        child: SizedBox(
          // color: Colors.black,
          height: 43,
          width: (totalItems * 40),
          // padding: const EdgeInsets.all(4),
          child: Stack(
            alignment: Alignment.center,
            children: List.generate(4, (index) => userAvatarWidget(index)),
          ),
        ),
      ),
    );
  }

  Widget userAvatarWidget(int index) {
    return Positioned(
      left: index == 0 ? 0 : index * 30,
      child: Container(
        width: 43,
        height: 43,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: ColorsPallete.blue),
        child: Padding(
            padding: const EdgeInsets.all(3),
            child: CustomCircleAvatar(
              borderColor: ColorsPallete.blue,
              imageUrl: _avatarList[index],
              fromUrl: false,
            )),
      ),
    );
  }
}
