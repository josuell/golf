import 'dart:async';
import 'dart:io';
import 'package:app_links/app_links.dart';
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
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/models/profil/profil_model.dart';
import 'package:inside_golf_mobile/app/screen/auth/reset_password_screen.dart';
import 'package:inside_golf_mobile/app/screen/onBoarding/on_boarding_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/expanded/expanded_date_text_field.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/expanded/expanded_text_field.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/phone_number_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class EditProfilScreen extends StatefulWidget {
  const EditProfilScreen({
    super.key,
  });

  @override
  State<EditProfilScreen> createState() => _EditProfilScreenState();
}

class _EditProfilScreenState extends State<EditProfilScreen> {
  bool isLoading = false;
  bool onEditError = false;
  final ImagePicker _picker = ImagePicker();
  ProfilModel profilModel = ProfilModel();
  TextEditingController countryController = TextEditingController();
  bool isEdited = false;
  Future<void>? queue;
  final ScrollController _scrollController = ScrollController();

  final _appLinks = AppLinks();
  late StreamSubscription<Uri> linkSubscription;

  @override
  void initState() {
    listenDeepLink();
    QuestionProvider questionProvider = Provider.of<QuestionProvider>(context, listen: false);
    ProfilProvider profilProvider = Provider.of<ProfilProvider>(context, listen: false);

    profilModel = ProfilModel(
      age: profilProvider.profil.age ?? 0,
      email: profilProvider.profil.email,
      imageUrl: profilProvider.profil.imageUrl ?? "",
      lastname: profilProvider.profil.lastname ?? "",
      firstname: profilProvider.profil.firstname ?? "",
      birthDate: profilProvider.profil.birthDate ?? DateTime.now().toString(),
      phone: profilProvider.profil.phone ?? "",
      countryCode: profilProvider.profil.countryCode ?? "",
      city: profilProvider.profil.city ?? "",
      trainingElapsedTime: profilProvider.profil.trainingElapsedTime,
      trainingCount: profilProvider.profil.trainingCount,
      userParameters: UserParametersModel(
        hcp: profilProvider.profil.userParameters != null ? profilProvider.profil.userParameters!.hcp : 1.0,
      ),
    );
    countryController.text = profilModel.countryCode!.isNotEmpty ? FormatStringUtils.getCountryName(profilModel.countryCode!) : "";

    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (questionProvider.questionModel == null) {
        setState(() {
          isLoading = true;
        });
        questionProvider.getQuestion().then((value) {
          setState(() {
            isLoading = false;
          });
        });
      }
    });
  }

  void listenDeepLink() async {
    linkSubscription = _appLinks.uriLinkStream.listen((link) {
      SchedulerBinding.instance.addPostFrameCallback((_) async {
        Uri? deepLink = await _appLinks.getLatestLink();
        if ((deepLink != null) && (deepLink.path == "/remove")) {
          Map<String, String> query = deepLink.queryParameters;
          DialogUtils.showMessageDialog(
            context,
            text: AppLocalizations.of(context)!.confirmDeletionAccount,
            dialogType: DialogType.info,
            autoCloseOnPrimaryButtonClicked: false,
            addCancelButton: true,
            primaryButtonAction: (ctx) {
              ProfilProvider profilProvider = Provider.of<ProfilProvider>(context, listen: false);
              profilProvider.confirmAccountDeletion(ctx, confirmationToken: query["access_token"].toString()).then((value) {
                Future.delayed(const Duration(milliseconds: 700), () {
                  Navigator.of(ctx).pop();
                });
                AuthProvider auth = Provider.of<AuthProvider>(context, listen: false);
                auth.logOut();
                DialogUtils.showMessageDialog(
                  context,
                  text: AppLocalizations.of(context)!.accountDeletionSucceded,
                  dialogType: DialogType.success,
                  primaryButtonAction: (ctx2) {
                    pushWithoutNavBar(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const OnBoardingScreen(),
                      ),
                    );
                  },
                );
              }).catchError((value) {
                Future.delayed(const Duration(milliseconds: 700), () {
                  Navigator.of(ctx).pop();
                });
                errorDialog(profilProvider.errorMessage);
              });
            },
          );
        }
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(.95),
      ),
      child: Consumer2<ProfilProvider, QuestionProvider>(builder: (context, profilProvider, questionProvider, _) {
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
                queue;
              },
            );
          }
        });
        return LoaderWrapper(
          isLoading: profilProvider.isLoading,
          child: Scaffold(
            body: AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle.dark,
              child: isLoading
                  ? const Center(
                      child: Loader(),
                    )
                  : SafeArea(
                      child: Column(
                        children: [
                          const CustomAppBar(),
                          const SizedBox(
                            height: 16,
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              controller: _scrollController,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 16,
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
                                          imageUrl: profilModel.imageUrl!,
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
                                              decoration: BoxDecoration(
                                                color: ColorsPallete.blue80,
                                                borderRadius: BorderRadius.circular(30),
                                              ),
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
                                  GestureDetector(
                                    onTap: () {
                                      FocusScope.of(context).unfocus();
                                    },
                                    child: Padding(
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
                                                  initialValue: profilModel.lastname,
                                                  isRequired: true,
                                                  onChange: (value) {
                                                    setState(() {
                                                      profilModel.lastname = value;
                                                      isEdited = true;
                                                    });
                                                  },
                                                ),
                                                ExpandedTextField(
                                                  labelText: word.firstName,
                                                  hintText: word.firstName,
                                                  initialValue: profilModel.firstname,
                                                  isRequired: true,
                                                  onChange: (value) {
                                                    setState(() {
                                                      profilModel.firstname = value;
                                                      isEdited = true;
                                                    });
                                                  },
                                                ),
                                                ExpandedDateTextField(
                                                  initialValue: profilModel.birthDate!.isNotEmpty ? profilModel.birthDate : null,
                                                  onValueChanged: (value, datePicked) {
                                                    setState(() {
                                                      profilModel.birthDate = value;
                                                      profilModel.age = (DateTime.now().year - datePicked.year);
                                                      isEdited = true;
                                                    });
                                                  },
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
                                                      child: DropdownButtonFormField2<double>(
                                                        decoration: const InputDecoration(
                                                          border: InputBorder.none,
                                                          contentPadding: EdgeInsets.all(0),
                                                        ),
                                                        items: questionProvider.questionModel!.hcp!
                                                            .map(
                                                              (
                                                                element,
                                                              ) =>
                                                                  DropdownMenuItem<double>(
                                                                value: element,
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
                                                        value: profilModel.userParameters!.hcp!,
                                                        onChanged: (value) {
                                                          setState(() {
                                                            profilModel.userParameters!.hcp = value;
                                                            isEdited = true;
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
                                                  initialValue: profilModel.city,
                                                  onChange: (value) {
                                                    setState(() {
                                                      profilModel.city = value;
                                                      isEdited = true;
                                                    });
                                                  },
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    showCountryPicker(
                                                      context: context,
                                                      showPhoneCode: false,
                                                      showSearch: false,
                                                      useSafeArea: true,
                                                      useRootNavigator: true,
                                                      onSelect: (country) {
                                                        setState(() {
                                                          profilModel.countryCode = country.countryCode;
                                                          countryController.text = FormatStringUtils.getCountryName(country.countryCode);
                                                          isEdited = true;
                                                        });
                                                      },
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
                                                    controller: countryController,
                                                    enableInput: false,
                                                    initialValue: profilModel.countryCode!.isEmpty
                                                        ? ""
                                                        : FormatStringUtils.getCountryName(profilModel.countryCode!),
                                                    labelText: word.country,
                                                    hintText: word.yourCountry,
                                                    onChange: (value) {},
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 16,
                                                ),
                                                PhoneNumberTextField(
                                                  initialValue: profilModel.phone!.isNotEmpty ? profilModel.phone : null,
                                                  onValueChanged: (value) {
                                                    setState(() {
                                                      profilModel.phone = value;
                                                      isEdited = true;
                                                    });
                                                  },
                                                  onCountryCodeChanged: (value) {},
                                                  fieldValidatorStatus: (hasError) {},
                                                ),
                                                const SizedBox(
                                                  height: 16,
                                                ),
                                                const Divider(
                                                  color: ColorsPallete.gray30,
                                                  height: 1,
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
                                              backgroundColor: (isEdited && profilModel.lastname!.isNotEmpty && profilModel.lastname!.isNotEmpty)
                                                  ? ColorsPallete.green60
                                                  : ColorsPallete.gray50,
                                              onPressed: () {
                                                if (isEdited && profilModel.lastname!.isNotEmpty && profilModel.lastname!.isNotEmpty) {
                                                  Map<String, dynamic> data = createPostData(profilProvider);
                                                  setState(() {
                                                    queue = profilProvider.editProfil(data, profil: profilModel).then((value) {
                                                      // ignore: use_build_context_synchronously
                                                      Navigator.of(context).pop();
                                                    }).catchError((value) {
                                                      setState(() {
                                                        onEditError = true;
                                                      });
                                                    });
                                                  });
                                                }
                                              },
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                                            child: CustomTextButton(
                                              text: word.deleteMyAccount,
                                              backgroundColor: ColorsPallete.red40,
                                              onPressed: () {
                                                profilProvider.sendMailToRequestDeletion().then((value) {
                                                  DialogUtils.showMessageDialog(
                                                    context,
                                                    text: word.emailSendedSuccess,
                                                    dialogType: DialogType.success,
                                                  );
                                                }).catchError((value) {
                                                  errorDialog(word.unexpectedError);
                                                });
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        );
      }),
    );
  }

  Map<String, dynamic> createPostData(ProfilProvider profilProvider) {
    Map<String, dynamic> data = {};
    ProfilModel recentInfo = profilProvider.profil;
    if (profilModel.lastname != recentInfo.lastname) {
      data.addAll({
        "lastname": profilModel.lastname,
      });
    }
    if (profilModel.firstname != recentInfo.firstname) {
      data.addAll({
        "firstname": profilModel.firstname,
      });
    }
    if (profilModel.birthDate != recentInfo.birthDate) {
      data.addAll({
        "birthdate": profilModel.birthDate,
      });
    }
    if (profilModel.userParameters!.hcp != recentInfo.userParameters?.hcp) {
      data.addAll({
        "hcp": profilModel.userParameters?.hcp,
      });
    }
    if (profilModel.phone != recentInfo.phone) {
      data.addAll({
        "phone": profilModel.phone?.trim(),
      });
    }
    if (profilModel.city != recentInfo.city) {
      data.addAll({
        "city": profilModel.city,
      });
    }
    if (profilModel.countryCode != recentInfo.countryCode) {
      data.addAll({
        "countryCode": profilModel.countryCode,
      });
    }
    return data;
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
        if (mounted) {
          DialogUtils.showMessageDialog(
            context,
            dialogType: DialogType.error,
            text: word.permissionsSettingsMessage,
            primaryButtonAction: (context) {
              openAppSettings();
            },
          );
        }
      }
    } else {
      var status = await Permission.photos.request();
      if (!status.isGranted) {
        if (mounted) {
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
            setState(() {
              queue = profilProvider.editProfilImage(croppedImage.path).then((value) {
                profilModel.imageUrl = profilProvider.profil.imageUrl;
              }).catchError((value) {
                setState(() {
                  onEditError = true;
                });
              });
            });
          }
        }
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
