import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/course_type_model.dart';
import 'package:inside_golf_mobile/app/models/testing/test_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TestButton extends StatefulWidget {
  final TestModel test;
  final Function(LevelModel level)? onStartTest;

  const TestButton(this.test, {this.onStartTest, super.key});

  @override
  State<TestButton> createState() => _TestButtonState();
}

class _TestButtonState extends State<TestButton> {
  late String title;
  List<LevelModel>? allTest;
   LevelModel? levelModel;

  @override
  void initState() {
    super.initState();
    title = widget.test.name;
    levelModel = LevelModel("");
    if (widget.test.level != null) {
      allTest = widget.test.level;
      levelModel = allTest!.first;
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
                style: const TextStyle(fontWeight: FontWeight.bold,color: ColorsPallete.blue80),
              ),
              const Padding(
                padding: EdgeInsets.only(bottom: 8.0),
                child: Tooltip(
                  message: "test test",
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
          if (allTest != null)
            Container(
              height: 48,// si possible
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<LevelModel>(
                  value: levelModel??allTest!.first,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded),
                  iconSize: 24,
                  style: const TextStyle(color: ColorsPallete.blue80,fontWeight: FontWeight.bold,fontSize: 20),
                  borderRadius: const BorderRadius.all(Radius.circular(16)),
                  onChanged: (LevelModel? value) {
                    setState(() {
                      levelModel = value!;

                    });
                  },
                  isExpanded: true,
                  items: allTest!
                      .map<DropdownMenuItem<LevelModel>>((LevelModel value) {
                    return DropdownMenuItem<LevelModel>(
                      value: value,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                            alignment: Alignment.centerLeft,child: Text(value.parcoursType)),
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
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white),
              ),
              onPressed:(){
                if(levelModel!=null) {
                  widget.onStartTest!(levelModel!);
                }else{
                  widget.onStartTest!;
                }
              })
        ],
      ),
    );
  }
}
