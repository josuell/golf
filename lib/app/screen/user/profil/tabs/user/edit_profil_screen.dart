import 'dart:io';
import 'package:country_picker/country_picker.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/models/profil/profil_model.dart';
import 'package:inside_golf_mobile/app/screen/auth/reset_password_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/expanded/expanded_date_text_field.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/expanded/expanded_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

class EditProfilScreen extends StatefulWidget {
  const EditProfilScreen({
    super.key,
  });

  @override
  State<EditProfilScreen> createState() => _EditProfilScreenState();
}

class _EditProfilScreenState extends State<EditProfilScreen> {
  bool isLoading = true;
  File? pickedImage;
  bool onEditError = false;
  final ImagePicker _picker = ImagePicker();
  bool isEditableMode = false;
  String _selectedHcp = "";
  ProfilModel profilModel = ProfilModel(
    userParameters: {"hcp": 0},
  );

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      QuestionProvider questionProvider = Provider.of<QuestionProvider>(context, listen: false);
      ProfilProvider profilProvider = Provider.of<ProfilProvider>(context, listen: false);
      if (questionProvider.questionModel!.hcp!.isEmpty) {
        questionProvider.getQuestion().then((value) {
          setState(() {
            _selectedHcp = profilProvider.profil.userParameters["hcp"].toString();
          });
        });
      } else {
        setState(() {
          _selectedHcp = profilProvider.profil.userParameters["hcp"].toString();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer2<ProfilProvider, QuestionProvider>(builder: (context, profilProvider, questionProvider, _) {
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
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomAppBar(),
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
                          CustomCachedImage(
                            imageUrl: profilProvider.profil.imageUrl,
                            onErrorWidget: Image.asset(AppImageAssets.photo),
                            defaultImageErrorPath: AppImageAssets.photo,
                          ),
                          Positioned(
                            bottom: 10,
                            right: 10,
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
                                    FontAwesomeIcons.camera,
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
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Column(
                              children: [
                                ExpandedTextField(
                                  labelText: word.name,
                                  hintText: word.yourName,
                                  initialValue: profilProvider.profil.lastname,
                                  onChange: (value) {},
                                ),
                                ExpandedTextField(
                                  labelText: word.firstName,
                                  hintText: word.firstName,
                                  initialValue: profilProvider.profil.firstname,
                                  onChange: (value) {},
                                ),
                                ExpandedDateTextField(
                                  initialValue: profilProvider.profil.birthDate,
                                  onValueChanged: (value) {},
                                ),
                                ExpandedTextsBloc(
                                  leading: Expanded(
                                    child: Text(
                                      word.hcp,
                                      style: textTheme.displayMedium,
                                    ),
                                  ),
                                  ending: SizedBox(
                                    width: 70,
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButtonFormField2<String>(
                                        key: UniqueKey(),
                                        isDense: false,
                                        decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          contentPadding: EdgeInsets.all(0),
                                        ),
                                        items: questionProvider.questionModel!.hcp!
                                            .map(
                                              (
                                                element,
                                              ) =>
                                                  DropdownMenuItem<String>(
                                                value: element.toString(),
                                                child: Text(
                                                  element.toString(),
                                                  textAlign: TextAlign.center,
                                                  style: textTheme.displayMedium!.copyWith(
                                                    color: ColorsPallete.blue80,
                                                  ),
                                                ),
                                              ),
                                            )
                                            .toList(),
                                        value: _selectedHcp,
                                        onChanged: (value) {
                                          setState(() {
                                            _selectedHcp = value!;
                                          });
                                        },
                                        iconStyleData: const IconStyleData(
                                          icon: Icon(
                                            FontAwesomeIcons.chevronDown,
                                            size: 16,
                                            color: ColorsPallete.blue80,
                                          ),
                                        ),
                                        dropdownStyleData: DropdownStyleData(
                                          elevation: 0,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(16),
                                            color: Colors.white,
                                          ),
                                        ),
                                        buttonStyleData: ButtonStyleData(
                                          height: 48,
                                          width: 0,
                                          padding: const EdgeInsets.symmetric(horizontal: 10),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(16),
                                            color: Colors.transparent,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  height: 50,
                                ),
                                ExpandedTextField(
                                  labelText: word.city,
                                  hintText: word.yourCity,
                                  initialValue: profilProvider.profil.city,
                                  onChange: (value) {},
                                ),
                                ExpandedTextField(
                                  labelText: word.phone,
                                  hintText: word.phone,
                                  initialValue: profilProvider.profil.phone,
                                  onChange: (value) {},
                                ),
                                InkWell(
                                  onTap: () {
                                    showCountryPicker(
                                      context: context,
                                      showPhoneCode: false,
                                      showSearch: false,
                                      useSafeArea: true,
                                      useRootNavigator: true,
                                      onSelect: (country) {},
                                      countryListTheme: CountryListThemeData(
                                        flagSize: 25,
                                        backgroundColor: Colors.white,
                                        bottomSheetHeight: MediaQuery.of(context).size.height / 2,
                                        padding: const EdgeInsets.all(16),
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(20.0),
                                          topRight: Radius.circular(20.0),
                                        ),
                                      ),
                                    );
                                  },
                                  child: ExpandedTextField(
                                    enableInput: false,
                                    labelText: word.country,
                                    hintText: word.yourCountry,
                                    initialValue: profilProvider.profil.getCountryName(),
                                    onChange: (value) {},
                                  ),
                                ),
                                ExpandedTextsBloc(
                                  leading: Text(
                                    word.password,
                                    style: textTheme.displayMedium,
                                  ),
                                  ending: InkWell(
                                    onTap: () {
                                      showModalBottomSheet(
                                        isScrollControlled: true,
                                        context: (context),
                                        clipBehavior: Clip.antiAlias,
                                        isDismissible: false,
                                        shape: const RoundedRectangleBorder(
                                          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                                        ),
                                        builder: (_) {
                                          return const ResetPasswordScreen(
                                            isEmailScreen: false,
                                            isChangingPassword: true,
                                          );
                                        },
                                      );
                                    },
                                    child: Text(
                                      word.changeMyPassword,
                                      style: textTheme.displayLarge!.copyWith(
                                        fontWeight: FontWeight.bold,
                                        decoration: TextDecoration.underline,
                                        decorationColor: ColorsPallete.blue90,
                                      ),
                                    ),
                                  ),
                                  height: 50,
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      TextSpan(
                                        text: word.contactUsToChangeEmail,
                                        style: textTheme.displayMedium!.copyWith(color: Colors.black),
                                      ),
                                      TextSpan(
                                        text: ConstantValue.supportEmail,
                                        style: textTheme.displayLarge!.copyWith(
                                          fontWeight: FontWeight.bold,
                                          decoration: TextDecoration.underline,
                                          decorationColor: ColorsPallete.blue90,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 16,
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: CustomTextButton(
                              text: word.save,
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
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
