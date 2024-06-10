import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/training/provider/fault_provider.dart';
import 'package:inside_golf_mobile/app/models/training/faults/fault_details.dart';
import 'package:inside_golf_mobile/app/models/training/faults/fault_model.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/details.dart';
import 'package:provider/provider.dart';

class FaultDetailsScreen extends StatefulWidget {
  final FaultModel fault;

  const FaultDetailsScreen({super.key, required this.fault});

  @override
  State<FaultDetailsScreen> createState() => _FaultDetailsScreenState();
}

class _FaultDetailsScreenState extends State<FaultDetailsScreen> {
  bool onError = false;

  @override
  initState() {
    print("fault id: ${widget.fault.id}");
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      getFaultDetails();
    });
    super.initState();
  }

  getFaultDetails() async {
    try {
      var provider = Provider.of<FoulProvider>(context);
      await provider
          .getTrainingFaultDetails(widget.fault.id as FaultDetailsModel);
      print("faultDetailsData ${provider.faultDetailsData}");
    } catch (error) {
      setState(() {
        onError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Details(
        detailsTitle: 'test title',
        videoUrl: 'https://vimeo.com/943430183/f45781f231?share=copy',
        thumbnail: 'https://spin360.madiapps.com/image/image.png',
        uuid: '1ef23fc3-3e2e-691c-ab5f-bbaba01e3874',
        subTitle: "D'où provient le SWAY ?",
        solutionsLength: 1);
  }
}
