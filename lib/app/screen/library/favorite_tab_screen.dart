import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/screen/library/favory_list_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_view.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:provider/provider.dart';

class FavoriteTabScreen extends StatefulWidget {
  final bool isFromTraining;
  const FavoriteTabScreen({
    super.key,
    required this.isFromTraining,
  });

  @override
  State<FavoriteTabScreen> createState() => _FavoriteTabScreenState();
}

class _FavoriteTabScreenState extends State<FavoriteTabScreen>
    with SingleTickerProviderStateMixin {
  bool showDeleting = false;
  late TabController _tabController;
  bool isTraining = true;

  @override
  void initState() {
    super.initState();
    isTraining = widget.isFromTraining;
    _tabController = TabController(length: 2, vsync: this);

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      Future.wait([
        getData(false),
        getData(true),
      ]).then((value) {
        setState(() {});
      });
    });
  }

  Future<void> getData(bool isTraining) async {
    var profilProvider = Provider.of<ProfilProvider>(context, listen: false);
    await profilProvider.getFavorites(isTraining: isTraining);
  }

  String favoriteTitle(
    AppLocalizations word,
    TrainingType type,
  ) {
    switch (type) {
      case TrainingType.pro:
        return "${word.video} ${word.pro}";
      case TrainingType.free:
        return "${word.video} ${word.free}";
      case TrainingType.trainingFaute:
        return word.trainingFault;
      case TrainingType.morphotype:
        return word.morphotypes;
      case TrainingType.speedTraining:
        return word.speedTraining;
      case TrainingType.program:
        return word.program;
      case TrainingType.customSection:
        return word.sector;
      default:
        return "${word.video} ${word.pro}";
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<ProfilProvider>(builder: (context, profilProvider, _) {
      Future.delayed(const Duration(seconds: 3), () {
        if (profilProvider.hasError) {
          profilProvider.setError(false);
          DialogUtils.showMessageDialog(
            context,
            text: word.unexpectedError,
            // primaryButtonText: AppLocalizations.of(context)!.reload,
            // primaryButtonColor: ColorsPallete.blue80,
            // secondaryButtonText: AppLocalizations.of(context)!.close,
            dialogType: DialogType.error,
            // primaryButtonAction: (context) {
            //   getData(isTraining);
            // },
          );
        }
      });
      return Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
        ),
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              CustomAppBar(
                title: word.favorite,
              ),
              Expanded(
                child: CustomTabView(
                  controller: _tabController,
                  items: [
                    TabItem(
                      text: word.videoAnalyzer,
                      widget: profilProvider.isLoading &&
                              profilProvider.videoAnalyzerFavoriteList.isEmpty
                          ? const Center(
                              child: Loader(),
                            )
                          : FavoriteListScreen(
                              favoriteList:
                                  profilProvider.videoAnalyzerFavoriteList,
                            ),
                    ),
                    TabItem(
                      text: word.training,
                      widget: profilProvider.isLoading &&
                              profilProvider.trainingFavoriteList.isEmpty
                          ? const Center(
                              child: Loader(),
                            )
                          : FavoriteListScreen(
                              favoriteList: profilProvider.trainingFavoriteList,
                            ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
