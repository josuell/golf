import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';

class PurchaseCard extends StatefulWidget {
  final String title;
  final double pricePrincipal;
  final bool? leadingIsImage;

  const PurchaseCard({
    super.key,
    required this.title,
    required this.pricePrincipal,
    this.leadingIsImage,
  });

  @override
  State<PurchaseCard> createState() => _PurchaseCardState();
}

class _PurchaseCardState extends State<PurchaseCard> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
          color: ColorsPallete.blue80, borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      // child: Column(
      //   crossAxisAlignment: CrossAxisAlignment.start,
      //   children: [
      //     Text(
      //       widget.title,
      //       style: textTheme.titleSmall!
      //           .copyWith(fontSize: 18, color: Colors.white),
      //     ),
      //     const SizedBox(
      //       height: 10,
      //     ),
      //     Row(
      //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      //       children: [
      //         Container(
      //           width: 136,
      //           height: 136,
      //           padding: const EdgeInsets.all(16),
      //           child: Column(
      //             children: [
      //               Text(FormatStringUtils.formatToEuro(widget.pricePrincipal)),
      //               const Text("(par ans)"),
      //             ],
      //           ),
      //         ),
      //         Expanded(
      //           child: Container(
      //             margin: const EdgeInsets.only(left: 24),
      //             child: Column(
      //               mainAxisAlignment: MainAxisAlignment.center,
      //               crossAxisAlignment: CrossAxisAlignment.start,
      //               children: List.generate(, (index) {
      //                 PurchaseModel model = widget.children[index];
      //                 return SizedBox(
      //                   width: double.maxFinite,
      //                   child: RadioListTile(
      //                     value: model.value,
      //                     groupValue: selectedPrice,
      //                     onChanged: (value) {
      //                       setState(() {
      //                         selectedPrice = value;
      //                       });
      //                       if (widget.leadingIsDynamic == true) {
      //                         leading = model.title;
      //                       }
      //                     },
      //                     title: model.child,
      //                     activeColor: ColorsPallete.green60,
      //                     contentPadding: EdgeInsets.zero,
      //                   ),
      //                 );
      //               }),
      //             ),
      //           ),
      //         )
      //       ],
      //     ),
      //     const SizedBox(
      //       height: 10,
      //     ),
      //     CollapsibleBloc(
      //       iconSize: 27,
      //       iconColor: Colors.white,
      //       content: Column(
      //         children: [
      //           ExpandedTextsBloc(
      //             height: 50,
      //             leading: Text(
      //               word.priceTTC,
      //               style: textTheme.titleSmall!.copyWith(
      //                 fontSize: 18,
      //                 color: Colors.white,
      //               ),
      //             ),
      //             ending: Text(
      //               "444",
      //               style: textTheme.titleSmall!.copyWith(
      //                 fontSize: 18,
      //                 color: Colors.white,
      //                 decoration: isDiscountPrice
      //                     ? TextDecoration.lineThrough
      //                     : TextDecoration.none,
      //               ),
      //             ),
      //           ),
      //           Visibility(
      //             visible: isDiscountPrice,
      //             child: ExpandedTextsBloc(
      //               leading: Text(
      //                 word.priceAfterPromo,
      //                 style: textTheme.titleSmall!.copyWith(
      //                   fontSize: 18,
      //                   color: Colors.white,
      //                 ),
      //               ),
      //               ending: Expanded(
      //                 child: Column(
      //                   crossAxisAlignment: CrossAxisAlignment.end,
      //                   children: [
      //                     Text(
      //                       "161",
      //                       style: textTheme.titleSmall!.copyWith(
      //                         fontSize: 18,
      //                         color: ColorsPallete.green40,
      //                       ),
      //                     ),
      //                     Text(
      //                       "10% soit -17,90 d'économie",
      //                       textAlign: TextAlign.end,
      //                       overflow: TextOverflow.clip,
      //                       style: textTheme.titleSmall!.copyWith(
      //                         fontSize: 18,
      //                         color: ColorsPallete.green40,
      //                       ),
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //             ),
      //           ),
      //           ExpandedTextsBloc(
      //             height: 50,
      //             leading: Text(
      //               word.ht,
      //               style: textTheme.titleSmall!.copyWith(
      //                 fontSize: 18,
      //                 color: Colors.white,
      //               ),
      //             ),
      //             ending: Text(
      //               "444",
      //               style: textTheme.titleSmall!.copyWith(
      //                 fontSize: 18,
      //                 color: Colors.white,
      //               ),
      //             ),
      //           ),
      //           ExpandedTextsBloc(
      //             height: 50,
      //             leading: Text(
      //               word.tva,
      //               style: textTheme.titleSmall!.copyWith(
      //                 fontSize: 18,
      //                 color: Colors.white,
      //               ),
      //             ),
      //             ending: Text(
      //               "444",
      //               style: textTheme.titleSmall!.copyWith(
      //                 fontSize: 18,
      //                 color: Colors.white,
      //               ),
      //             ),
      //           ),
      //           ExpandedTextsBloc(
      //             height: 50,
      //             leading: Text(
      //               word.total,
      //               style: textTheme.titleSmall!.copyWith(
      //                 fontSize: 18,
      //                 color: Colors.white,
      //               ),
      //             ),
      //             ending: Text(
      //               "444",
      //               style: textTheme.titleSmall!.copyWith(
      //                 fontSize: 18,
      //                 color: Colors.white,
      //               ),
      //             ),
      //           ),
      //         ],
      //       ),
      //     )
      //   ],
      // ),
    );
  }
}
