import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/purchase/subscription_model.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:provider/provider.dart';

class SubscriptionTabScreen extends StatelessWidget {
  final SubscriptionModel subscription;
  final void Function()? onSubscribe;
  const SubscriptionTabScreen({
    super.key,
    required this.subscription,
    this.onSubscribe,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(.95),
      ),
      child: Consumer<ProfilProvider>(builder: (context, profilProvider, _) {
        return Container(
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: ColorsPallete.blue80,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                width: double.maxFinite,
                decoration: BoxDecoration(
                    color: Colors.white, border: Border.all(color: ColorsPallete.green60, width: 2), borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    Text(
                      "${word.subscription} ${subscription.name}".toUpperCase(),
                      style: textTheme.titleSmall!.copyWith(fontSize: 18),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Column(
                      children: [
                        Column(
                          children: [
                            Text(
                              "${FormatStringUtils.formatCurrencyToEuro(subscription.price!)}/${word.mounthWord.toLowerCase()}",
                              style: textTheme.titleSmall!.copyWith(
                                fontSize: 22,
                                decoration: (subscription.reducedPrice! > 0) ? TextDecoration.lineThrough : TextDecoration.none,
                              ),
                            ),
                            Visibility(
                              visible: subscription.reducedPrice! > 0,
                              child: Text(
                                "${FormatStringUtils.formatCurrencyToEuro(subscription.reducedPrice!)}/${word.mounthWord.toLowerCase()}",
                                style: textTheme.titleSmall!.copyWith(
                                  fontSize: 22,
                                  color: ColorsPallete.red40,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          word.priceInYear(FormatStringUtils.formatCurrencyToEuro(
                              (subscription.reducedPrice! > 0 ? subscription.reducedPrice! : subscription.price!) * 12)),
                          style: textTheme.labelSmall!.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Visibility(
                          visible: subscription.reducedPrice! > 0,
                          child: Column(
                            children: [
                              subscription.reducedPriceTimesRedeemed != null && subscription.reducedPriceTimesRedeemed != null
                                  ? Text(
                                      "${word.offerValidForAllFirst(subscription.reducedPriceTimesRedeemed ?? 0)} "
                                      "${word.until} ${FormatStringUtils.formatDateToLongWithoutDay(
                                        subscription.reducedPriceExpiryDate!.dateTime!,
                                        Localizations.localeOf(context),
                                      )}",
                                      style: textTheme.labelMedium!.copyWith(color: ColorsPallete.red40, fontSize: 8),
                                    )
                                  : Container(),
                              subscription.reducedPriceTimesRedeemed != null && subscription.reducedPriceExpiryDate == null
                                  ? Text(
                                      word.offerValidForAllFirst(subscription.reducedPriceTimesRedeemed ?? 0),
                                      style: textTheme.labelMedium!.copyWith(color: ColorsPallete.red40, fontSize: 8),
                                    )
                                  : Container(),
                              subscription.reducedPriceTimesRedeemed == null && subscription.reducedPriceExpiryDate != null
                                  ? Text(
                                      "${word.offerValid} ${word.until} ${FormatStringUtils.formatDateToLong(
                                        subscription.reducedPriceExpiryDate!.dateTime!,
                                        Localizations.localeOf(context),
                                      )}",
                                      style: textTheme.labelMedium!.copyWith(color: ColorsPallete.red40, fontSize: 8),
                                    )
                                  : Container(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Visibility(
                visible: !profilProvider.profil.isSubscribed!,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    CustomTextButton(
                      text: word.iSubscribed,
                      onPressed: () {
                        if (onSubscribe != null) {
                          onSubscribe!();
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(subscription.plans!.length, (index) {
                  List<OfferPlanModel> list = subscription.plans![index].list;
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(list.length, (index) {
                              OfferPlanModel plan = list[index];
                              bool isOnlyTitle = plan.descriptions.isEmpty;
                              String title = isOnlyTitle ? plan.title : "${plan.title} :";
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 3),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          plan.include
                                              ? SizedBox(
                                                  height: 15,
                                                  width: 11,
                                                  child: SvgPicture.asset(
                                                    AppIconAssets.checkIcon,
                                                  ),
                                                )
                                              : const Icon(
                                                  Icons.close,
                                                  color: ColorsPallete.red70,
                                                ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Expanded(
                                            child: Text(
                                              title,
                                              overflow: TextOverflow.clip,
                                              style: textTheme.displayMedium!.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (!isOnlyTitle)
                                      SizedBox(
                                        width: (MediaQuery.of(context).size.width / 2) - 50,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: List.generate(plan.descriptions.length, (index) {
                                            return Text(
                                              plan.descriptions[index],
                                              textAlign: TextAlign.end,
                                              style: textTheme.labelSmall!.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: ColorsPallete.gray10,
                                              ),
                                            );
                                          }),
                                        ),
                                      )
                                  ],
                                ),
                              );
                            })),
                      ),
                      const Divider(
                        height: 1,
                        color: Colors.white,
                      ),
                    ],
                  );
                }),
              ),
              Visibility(
                visible: subscription.coachList!.isNotEmpty,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 32,
                    ),
                    Text(
                      word.coachs.toUpperCase(),
                      style: textTheme.titleSmall!.copyWith(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    SizedBox(
                      height: 60,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: subscription.coachList!.length,
                        itemBuilder: (context, index) {
                          var coach = subscription.coachList![index];
                          return Container(
                            margin: const EdgeInsets.only(right: 15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                NetworkCircleAvatar(
                                  borderColor: Colors.white,
                                  imageUrl: coach.imageUrl,
                                ),
                                Text(
                                  coach.firstname!,
                                  textAlign: TextAlign.center,
                                  style: textTheme.displayMedium!.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Visibility(
                visible: !profilProvider.profil.isSubscribed!,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    CustomTextButton(
                      text: word.iSubscribed,
                      onPressed: () {
                        if (onSubscribe != null) {
                          onSubscribe!();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
