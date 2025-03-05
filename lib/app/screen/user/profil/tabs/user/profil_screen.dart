import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/screen/library/favorite_tab_screen.dart';
import 'package:inside_golf_mobile/app/screen/onBoarding/on_boarding_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/user/edit_profil_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/share_friends_button.dart';
import 'package:inside_golf_mobile/utils/date_time_utils.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  bool isLoading = true;
  File? pickedImage;
  bool onEditError = false;
  final ImagePicker _picker = ImagePicker();
  bool isEditableMode = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer2<ProfilProvider, HelperProvider>(builder: (context, profilProvider, utilsProvider, _) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (onEditError) {
          setState(() {
            onEditError = false;
          });
          DialogUtils.showMessageDialog(
            context,
            text: word.editProfileImageError,
            dialogType: DialogType.error,
            primaryButtonAction: (ctx) {
              setState(() {
                onEditError = false;
              });
              if (pickedImage != null) {
                profilProvider.editProfilImage(pickedImage!.path);
              }
            },
          );
        }
      });
      return LoaderWrapper(
        isLoading: profilProvider.isLoading,
        child: Scaffold(
          body: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.dark,
            child: RefreshIndicator(
              color: Colors.white,
              backgroundColor: ColorsPallete.green60,
              displacement: 100,
              edgeOffset: 50,
              onRefresh: () async {
                try {
                  await profilProvider.getProfil(context);
                } catch (error) {
                  if (context.mounted) {
                    DialogUtils.showMessageDialog(
                      context,
                      text: word.errorOnLoadingProfile,
                      dialogType: DialogType.error,
                    );
                  }
                }
              },
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Container(
                    margin: const EdgeInsets.only(top: 65),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 16,
                            top: 20,
                            bottom: 16,
                          ),
                          child: Text(
                            word.profil,
                            style: textTheme.titleMedium,
                          ),
                        ),
                        SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height / 3,
                          child: Stack(
                            children: [
                              Stack(fit: StackFit.expand, children: [
                                CustomCachedImage(
                                  imageUrl: profilProvider.profil.imageUrl!,
                                  onErrorWidget: Image.asset(AppImageAssets.photo),
                                  defaultImageErrorPath: AppImageAssets.photo,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      end: Alignment.bottomCenter,
                                      begin: Alignment.topCenter,
                                      colors: [Colors.transparent, Colors.white.withOpacity(.9)],
                                    ),
                                  ),
                                )
                              ]),
                              Positioned(
                                bottom: 0,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "${profilProvider.profil.firstname} ${profilProvider.profil.lastname}",
                                        style: textTheme.titleSmall,
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Visibility(
                                          visible: profilProvider.profil.createdAt != null,
                                          child: Text(
                                            "${word.membership} ${profilProvider.profil.createdAt}",
                                            style: textTheme.labelLarge,
                                          ))
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 5,
                                right: 5,
                                child: GestureDetector(
                                  onTap: () {
                                    DialogUtils.showMessageDialog(
                                      context,
                                      text: word.choosePhoto,
                                      dialogType: DialogType.custom,
                                      barrierDismissible: true,
                                      customIcon: const Icon(
                                        FontAwesomeIcons.camera,
                                        size: 100,
                                        color: ColorsPallete.green60,
                                      ),
                                      primaryButtonText: word.fromGallery,
                                      primaryButtonColor: ColorsPallete.blue80,
                                      secondaryButtonText: word.fromCamera,
                                      secondaryButtonColor: ColorsPallete.blue80,
                                      primaryButtonAction: (ctx) => editImage(
                                        source: ImageSource.gallery,
                                        profilProvider: profilProvider,
                                        word: word,
                                        context: context,
                                      ),
                                      secondaryButtonAction: (ctx) => editImage(
                                        source: ImageSource.camera,
                                        profilProvider: profilProvider,
                                        word: word,
                                        context: context,
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(color: ColorsPallete.blue80, borderRadius: BorderRadius.circular(30)),
                                    child: const Center(
                                      child: Icon(
                                        FontAwesomeIcons.pen,
                                        color: Colors.white,
                                        size: 20,
                                        weight: 50,
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Spacer(),
                                Column(
                                  children: [
                                    Text(
                                      profilProvider.profil.userParameters != null ? profilProvider.profil.userParameters!.hcp.toString() : "1.0",
                                      style: textTheme.titleSmall,
                                    ),
                                    Text(
                                      "HCP",
                                      style: textTheme.labelMedium,
                                    )
                                  ],
                                ),
                                const Spacer(),
                                Container(
                                  height: 40,
                                  width: 1,
                                  color: ColorsPallete.gray20,
                                ),
                                const Spacer(),
                                Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 20),
                                  child: Column(
                                    children: [
                                      Text(
                                        profilProvider.profil.trainingCount.toString(),
                                        style: textTheme.titleSmall,
                                      ),
                                      Text(
                                        word.training,
                                        style: textTheme.labelMedium,
                                      )
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  height: 40,
                                  width: 1,
                                  color: ColorsPallete.gray20,
                                ),
                                const Spacer(),
                                Container(
                                  margin: const EdgeInsets.only(left: 20),
                                  child: Column(
                                    children: [
                                      Text(
                                        DateTimeUtils.formatSecondToHour(profilProvider.profil.trainingElapsedTime ?? 0),
                                        style: textTheme.titleSmall,
                                      ),
                                      Text(
                                        word.totalTime,
                                        style: textTheme.labelMedium,
                                      )
                                    ],
                                  ),
                                ),
                                const Spacer()
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: IconTextButton(
                                text: word.myFavorites,
                                isExpanded: false,
                                onPressed: () {
                                  ConstantValue.currentTabIndex = ConstantValue.detailsScreenIndex;
                                  pushWithoutNavBar(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const FavoriteTabScreen(
                                        isFromTraining: true,
                                      ),
                                    ),
                                  ).then((value) {
                                    ConstantValue.currentTabIndex = ConstantValue.profilIndex;
                                  });
                                },
                                icon: const Icon(
                                  Icons.star,
                                  color: ColorsPallete.orange60,
                                ),
                                backgroundColor: ColorsPallete.blue80,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Column(
                                children: [
                                  ExpandedTextsBloc(
                                    leading: Text(
                                      word.age,
                                      style: textTheme.displayMedium,
                                    ),
                                    ending: Text(
                                      "${profilProvider.profil.age!} ${word.years}",
                                      style: textTheme.displayMedium,
                                    ),
                                    height: 50,
                                  ),
                                  ExpandedTextsBloc(
                                    leading: Text(
                                      word.city,
                                      style: textTheme.displayMedium,
                                    ),
                                    ending: Text(
                                      profilProvider.profil.city!,
                                      style: textTheme.displayMedium,
                                    ),
                                    height: 50,
                                  ),
                                  ExpandedTextsBloc(
                                    leading: Text(
                                      word.phone,
                                      style: textTheme.displayMedium,
                                    ),
                                    ending: Text(
                                      profilProvider.profil.phone!.isNotEmpty
                                          ? FormatStringUtils.formatPhoneNumber(profilProvider.profil.phone!)
                                          : "",
                                      style: textTheme.displayMedium,
                                    ),
                                    height: 50,
                                  ),
                                  ExpandedTextsBloc(
                                    leading: Text(
                                      word.country,
                                      style: textTheme.displayMedium,
                                    ),
                                    ending: Text(
                                      FormatStringUtils.getCountryName(profilProvider.profil.country!),
                                      style: textTheme.displayMedium,
                                    ),
                                    height: 50,
                                  ),
                                  ExpandedTextsBloc(
                                    leading: Text(
                                      word.email,
                                      style: textTheme.displayMedium,
                                    ),
                                    ending: Text(
                                      profilProvider.profil.email,
                                      style: textTheme.displayMedium,
                                    ),
                                    height: 50,
                                  ),
                                  ExpandedTextsBloc(
                                    leading: Text(
                                      word.subscription,
                                      style: textTheme.displayMedium,
                                    ),
                                    ending: Text(
                                      profilProvider.profil.subscription!,
                                      style: textTheme.displayMedium,
                                    ),
                                    height: 50,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: CustomTextButton(
                                text: word.updateInfo,
                                onPressed: () {
                                  ConstantValue.currentTabIndex = ConstantValue.detailsScreenIndex;
                                  pushWithoutNavBar(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const EditProfilScreen(),
                                    ),
                                  ).then((value) {
                                    ConstantValue.currentTabIndex = ConstantValue.profilIndex;
                                  });
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: CustomTextButton(
                                text: word.logout,
                                onPressed: () async {
                                  DialogUtils.showMessageDialog(
                                    context,
                                    text: word.logoutMessage,
                                    dialogType: DialogType.info,
                                    primaryButtonText: word.no,
                                    secondaryButtonText: word.yes,
                                    autoCloseOnSencondButtonClicked: true,
                                    secondaryButtonAction: (ctx) async {
                                      profilProvider.onLoading(true);
                                      final authProvider = Provider.of<AuthProvider>(context, listen: false);
                                      final helperProvider = Provider.of<HelperProvider>(context, listen: false);
                                      helperProvider.tabController = null;
                                      await authProvider.logOut().then((value) {
                                        // profilProvider.resetProfil();
                                        // profilProvider.onLoading(false);
                                        pushReplacementWithoutNavBar(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => const OnBoardingScreen(),
                                          ),
                                        );
                                      }).onError(
                                        (error, stackTrace) {
                                          profilProvider.onLoading(false);
                                          errorDialog(word.unexpectedError);
                                        },
                                      );
                                    },
                                  );
                                },
                                backgroundColor: ColorsPallete.blue80,
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 8),
                              child: ShareWithFriendsButton(),
                            )
                          ]),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  void errorDialog(String message, {void Function()? onCallback}) {
    DialogUtils.showMessageDialog(
      context,
      text: message,
      dialogType: DialogType.error,
      primaryButtonAction: (ctx) {
        if (onCallback != null) {
          onCallback();
        }
      },
    );
  }

  void cameraAndPhotoPermission(ImageSource source, AppLocalizations word) async {
    if (source == ImageSource.camera) {
      var status = await Permission.camera.request();
      if (!status.isGranted) {
        DialogUtils.showMessageDialog(
          context,
          dialogType: DialogType.error,
          text: word.permissionsSettingsMessage,
          primaryButtonAction: (context) {
            openAppSettings();
          },
        );
      }
    } else {
      var status = await Permission.photos.request();
      if (!status.isGranted) {
        DialogUtils.showMessageDialog(
          context,
          text: word.permissionsSettingsMessage,
          dialogType: DialogType.error,
          primaryButtonAction: (context) {
            openAppSettings();
          },
        );
      }
    }
  }

  editImage({
    required ImageSource source,
    required ProfilProvider profilProvider,
    required AppLocalizations word,
    required BuildContext context,
  }) async {
    try {
      cameraAndPhotoPermission(source, word);
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        final file = File(image.path);
        int sizeInBytes = file.lengthSync();
        double sizeInMb = sizeInBytes / (1024 * 1024);
        if (sizeInMb > 10) {
          if (context.mounted) {
            DialogUtils.showMessageDialog(
              context,
              text: word.fileTooLarge,
              dialogType: DialogType.error,
            );
          }
          return;
        }
        if (context.mounted) {
          var imageCropper = ImageCropper();
          var croppedImage = await imageCropper.cropImage(
            sourcePath: image.path,
            cropStyle: CropStyle.rectangle,
            aspectRatio: CropAspectRatio(ratioX: MediaQuery.of(context).size.width, ratioY: MediaQuery.of(context).size.height / 3),
          );

          if (croppedImage != null) {
            try {
              await profilProvider.editProfilImage(croppedImage.path);
            } catch (error) {
              setState(() {
                onEditError = true;
              });
            }
          }
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
