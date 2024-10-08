import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

class RecorderWithDropdown extends StatefulWidget {
  final List<String> dropdownList;
  final void Function(String value) onChange;
  final void Function() onRecorded;
  const RecorderWithDropdown({
    super.key,
    required this.dropdownList,
    required this.onChange,
    required this.onRecorded,
  });

  @override
  State<RecorderWithDropdown> createState() => _RecorderWithDropdownState();
}

class _RecorderWithDropdownState extends State<RecorderWithDropdown>
    with TickerProviderStateMixin {
  int _currIndex = 0;

  OverlayEntry? _overlayEntry;
  bool _isDropdownOpen = false;
  late LayerLink _layerLink;

  bool isRecording = false;
  int timeRecordingValue = 0;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  Timer? timeRecording;

  final _audioRecorder = AudioRecorder();

  @override
  void initState() {
    super.initState();

    _layerLink = LayerLink();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    // Define the fade animation
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    // Define the scale animation for dropdown expansion
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _audioRecorder.dispose();
    super.dispose();
  }

  void _toggleDropdown() {
    if (_isDropdownOpen) {
      _removeDropdown();
    } else {
      _createDropdown();
    }
  }

  void _createDropdown() {
    final overlay = Overlay.of(context);
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    setState(() {
      _currIndex = 1;
    });

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: 20,
        width: size.width,
        child: CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          offset: Offset(0, size.height + 10),
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: ColorsPallete.green60,
              ),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ListView(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  children: widget.dropdownList.map((item) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 5,
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Icon(
                                FontAwesomeIcons.circlePlay,
                                color: Colors.white,
                                size: 28,
                              ),
                              const SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                child: Text(
                                  item,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall!
                                      .copyWith(
                                        color: Colors.white,
                                      ),
                                ),
                              ),
                              Icon(
                                FontAwesomeIcons.xmark,
                                color: Colors.white,
                                size: 15,
                              ),
                            ],
                          ),
                          const Divider(
                            color: Colors.white,
                          )
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    overlay.insert(_overlayEntry!);
    _animationController.forward(); // Start animation on open
    setState(() {
      _isDropdownOpen = true;
    });
  }

  void _removeDropdown() {
    if (_overlayEntry != null) {
      setState(() {
        _currIndex = 0;
      });
      _animationController.reverse().then((_) {
        _overlayEntry!.remove();
        setState(() {
          _isDropdownOpen = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // TextTheme textTheme = Theme.of(context).textTheme;
    return InkWell(
      onTap: _toggleDropdown,
      child: CompositedTransformTarget(
        link: _layerLink,
        child: Container(
          height: 39,
          padding: const EdgeInsets.only(left: 8, right: 12),
          width: double.maxFinite,
          decoration: BoxDecoration(
            color: ColorsPallete.gray60,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              SvgPicture.asset(
                AppIconAssets.microphone,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 7),
                child: VerticalDivider(
                  color: Colors.white,
                ),
              ),
              InkWell(
                onTap: () async {
                  String filePath = await getTemporaryDirectory()
                      .then((value) => '${value.path}/record1.wav');
                  PermissionStatus audioPermission =
                      await Permission.microphone.request();
                  if (audioPermission != PermissionStatus.granted) {
                    DialogUtils.showMessageDialog(
                      context,
                      text: AppLocalizations.of(context)!
                          .permissionsSettingsMessage,
                      dialogType: DialogType.error,
                      primaryButtonText: AppLocalizations.of(context)!.settings,
                      autoCloseOnPrimaryButtonClicked: false,
                      primaryButtonAction: (context) {
                        openAppSettings();
                      },
                    );
                  } else {
                    setState(() {
                      timeRecordingValue = 60;
                    });
                    if (!isRecording) {
                      isRecording = true;
                      try {
                        await _audioRecorder.start(
                          const RecordConfig(
                            encoder: AudioEncoder.wav,
                          ),
                          path: filePath,
                        );
                      } catch (e) {
                        throw Exception();
                      }
                      timeRecording = Timer.periodic(
                        const Duration(seconds: 1),
                        (timer) {
                          if (timeRecordingValue > 0) {
                            setState(() {
                              timeRecordingValue--;
                            });
                          } else {
                            timer.cancel();
                          }
                        },
                      );
                    } else {
                      isRecording = false;
                      timeRecordingValue = 0;
                      await _audioRecorder.stop();
                      if (timeRecording != null) {
                        timeRecording!.cancel();
                      }
                    }
                  }
                },
                child: Icon(
                  FontAwesomeIcons.recordVinyl,
                  color:
                      isRecording ? ColorsPallete.red40 : ColorsPallete.gray20,
                ),
              ),
              Expanded(
                child: Text(
                  FormatStringUtils.formatDuration(timeRecordingValue),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, anim) => RotationTransition(
                  turns: child.key == const ValueKey('icon1')
                      ? Tween<double>(begin: 1, end: 0).animate(anim)
                      : Tween<double>(begin: 0, end: 1).animate(anim),
                  child: FadeTransition(opacity: anim, child: child),
                ),
                child: _currIndex == 0
                    ? const Icon(
                        FontAwesomeIcons.chevronDown,
                        key: ValueKey('icon1'),
                        size: 16,
                        color: ColorsPallete.white,
                      )
                    : const Icon(
                        FontAwesomeIcons.chevronUp,
                        key: ValueKey('icon2'),
                        size: 16,
                        color: ColorsPallete.white,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
