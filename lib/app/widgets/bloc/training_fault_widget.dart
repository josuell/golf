import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_model.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';

class TrainingFaultWidget extends StatefulWidget {
  final TrainingFaultModel fault;
  final void Function() onFaultPressed;
  const TrainingFaultWidget(
      {super.key, required this.fault, required this.onFaultPressed});

  @override
  State<TrainingFaultWidget> createState() => _TrainingFaultWidgetState();
}

class _TrainingFaultWidgetState extends State<TrainingFaultWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      child: GestureDetector(
        onTap: widget.onFaultPressed,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            children: [
              Expanded(
                child: LayoutBuilder(builder: (context, constraints) {
                  var height = constraints.maxHeight;
                  return NetworkCircleAvatar(
                    size: height,
                    borderColor: Colors.transparent,
                    imageUrl: widget.fault.poster,
                  );
                }),
              ),
              const SizedBox(
                height: 7,
              ),
              Text(
                widget.fault.title!,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      fontSize: 14,
                    ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
