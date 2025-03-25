import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/features/subscription/provider/subscription_provider.dart';
import 'package:inside_golf_mobile/app/models/purchase/subscription_model.dart';
import 'package:inside_golf_mobile/app/screen/purchase/purchase_subscription_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/subscription/subscription_tab_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/collapsible_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../../../../widgets/bar/custom_app_bar.dart';

class SubscriptionScreen extends StatefulWidget {
  final bool? isFromPhysic;
  final bool? showReturnButton;

  const SubscriptionScreen({
    super.key,
    this.isFromPhysic = false,
    this.showReturnButton = false,
  });

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  SubscriptionModel? details;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _getSubscriptionDetails();
    });
  }

  Future<void> _getSubscriptionDetails() async {
    SubscriptionProvider subscriptionProvider = Provider.of<SubscriptionProvider>(context, listen: false);
    await subscriptionProvider.getSubscriptionDetails(context).then((value) {
      details = subscriptionProvider.subscriptionModel;
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    if (details != null) {
      if (details!.plans != null) {
        details!.plans!.clear();
      }
      details!.setPlans = SubscriptionModel.getPlans(context);
    }
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(.95),
      ),
      child: Consumer<SubscriptionProvider>(builder: (context, subscriptionProvider, _) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          if (subscriptionProvider.hasError) {
            subscriptionProvider.resetErrorState();
            DialogUtils.showMessageDialog(
              context,
              text: word.unexpectedError,
              primaryButtonText: word.reload,
              dialogType: DialogType.error,
              addCancelButton: true,
              primaryButtonColor: ColorsPallete.blue80,
              primaryButtonAction: (ctx) {
                _getSubscriptionDetails();
              },
            );
          }
        });

        return Scaffold(
          body: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.dark,
            child: subscriptionProvider.isLoading || _isLoading
                ? const Center(
                    child: Loader(),
                  )
                : Column(
                    children: [
                      Expanded(
                        child: CustomScrollView(
                          slivers: [
                            SliverAppBar(
                              expandedHeight: MediaQuery.of(context).size.height * 0.35,
                              pinned: true,
                              automaticallyImplyLeading: false,
                              elevation: 0,
                              flexibleSpace: Stack(children: [
                                FlexibleSpaceBar(
                                  background: Image.asset(
                                    AppImageAssets.photo2,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                if (widget.isFromPhysic! || widget.showReturnButton!)
                                  SafeArea(
                                    child: CustomAppBar(
                                      onPressed: () {
                                        if (widget.isFromPhysic!) {
                                          Navigator.of(context).popUntil(ModalRoute.withName(PhysicConstants.startPhysicTesting));
                                        }
                                      },
                                    ),
                                  ),
                              ]),
                            ),
                            SliverList(
                              delegate: SliverChildListDelegate(
                                [
                                  Column(
                                    children: [
                                      SubscriptionTabScreen(
                                        subscription: details!,
                                        onSubscribe: () {
                                          pushWithoutNavBar(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => PurchaseSubscriptionScreen(
                                                subscriptionModel: details!,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: questionsContainer(context: context),
                                      ),
                                      const SizedBox(
                                        height: 100,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        );
      }),
    );
  }

  Widget questionsContainer({required BuildContext context}) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(
          word.questionsTitle,
          style: textTheme.titleSmall,
        ),
        const SizedBox(height: 16),
        Column(children: [
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion1, word.subscriptionAnswer1),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion2, word.subscriptionAnswer2),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion3, word.subscriptionAnswer3),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion4, word.subscriptionAnswer4),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion5, word.subscriptionAnswer5),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion6, word.subscriptionAnswer6),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion7, word.subscriptionAnswer7),
          questionAndAnswerColumn(textTheme, word.subscriptionQuestion7, word.subscriptionAnswer8),
        ]),
      ],
    );
  }

  Column questionAndAnswerColumn(TextTheme textTheme, String question, String answer) {
    return Column(
      children: [
        CollapsibleBloc(
          heading: Text(question,
              style: textTheme.titleSmall!.copyWith(
                fontSize: 16,
                color: ColorsPallete.blue80,
                height: 1.0,
              )),
          content: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              answer,
              overflow: TextOverflow.clip,
              style: textTheme.displayMedium!.copyWith(
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
