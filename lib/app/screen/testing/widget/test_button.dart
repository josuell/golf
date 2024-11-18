import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/situation_model.dart';
import 'package:inside_golf_mobile/app/models/testing/testing_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TestButton extends StatefulWidget {
  final TestingModel option;
  final Function(SituationModel level)? onStartTest;

  const TestButton(this.option, {this.onStartTest, super.key});

  @override
  State<TestButton> createState() => _TestButtonState();
}

class _TestButtonState extends State<TestButton> {
  late String title;
  List<SituationModel> allSituations = [];
   SituationModel? situation;

  @override
  void initState() {
    super.initState();
    // title = widget.option.nomOption;
    // allSituations = widget.option.situations ?? [];
    if(allSituations.isNotEmpty){
      situation = allSituations.first;
    } else{
      situation = SituationModel("");
    }
    }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 8.0),
                child: Tooltip(
                  message: "option option",
                  triggerMode: TooltipTriggerMode.tap,
                  child: SizedBox(
                    width: 20,
                    child: Icon(
                      FontAwesomeIcons.circleQuestion,
                      size: 16,
                      color: ColorsPallete.blue80,
                    ),
                  ),
                ),
              ),
            ],
          ),
          allSituations.isEmpty ? Container() : Container(
            height: 40,// si possible
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<SituationModel>(
                value: situation??allSituations.first,
                icon: const Padding(
                  padding: EdgeInsets.only(right: 16.0),
                  child: Icon(Icons.keyboard_arrow_down_rounded),
                ),
                iconSize: 24,
                style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
                borderRadius: const BorderRadius.all(Radius.circular(16)),
                onChanged: (SituationModel? value) {
                  setState(() {
                    situation = value!;

                  });
                },
                isExpanded: true,
                items: allSituations
                    .map<DropdownMenuItem<SituationModel>>((SituationModel value) {
                  return DropdownMenuItem<SituationModel>(
                    value: value,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 16.0),
                      child: Container(
                          alignment: Alignment.centerLeft,child: Text(value.nameCourse)),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          const Gap(9),
          CustomButton(
              backgroundColor: ColorsPallete.green80,
              text: Text(
                "Démarrer".toUpperCase(),
                style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.white,fontWeight: FontWeight.bold),
              ),
              onPressed:(){
                if( situation!=null) {
                  widget.onStartTest!(situation!);
                }else{
                  widget.onStartTest!;
                }
              }),
          const Gap(17)

        ],
      ),
    );
  }
}
