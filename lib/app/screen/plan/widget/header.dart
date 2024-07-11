import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/search_bar/custom_search_bar.dart';

class HeaderPlan extends StatelessWidget {
  const HeaderPlan({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          const CustomAppBar(title: "Choisissez une vidéo"),
          const CustomSearchBar(),
        ],
      );
    
  }
}
