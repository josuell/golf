import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/models/helper/audio_model.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

class RecorderWithDropdown extends StatefulWidget {
  final List<AudioModel> dropdownList;
  final void Function(String value)? onChange;
  final void Function(AudioModel audioPath) onRecorded;
  final void Function(AudioModel audio)? onDelete;
  final int? maxAudio;

  const RecorderWithDropdown({
    super.key,
    required this.dropdownList,
    this.onChange,
    required this.onRecorded,
    this.onDelete,
    this.maxAudio = 2,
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
  final List<AudioModel> _dropdownList = [];

  bool isRecording = false;
  int timeRecordingValue = 0;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  Timer? timeRecording;

  final _audioRecorder = AudioRecorder();
  final _audioPlayer = AudioPlayer();
  int? _audioIndexPlaying;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _dropdownList.addAll(widget.dropdownList);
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
    _audioPlayer.dispose();
    super.dispose();
  }

  String _generateRandomId() {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final random = Random();
    return List.generate(
      10,
      (index) => chars[random.nextInt(chars.length)],
      growable: false,
    ).join();
  }

  void _toggleDropdown() {
    if (_isDropdownOpen) {
      _removeDropdown();
    } else {
      _createDropdown();
    }
  }

  Future<String> downloadAudio({
    required String audioUrl,
    required String savePath,
  }) async {
    Dio dio = Dio();
    try {
      await dio.download(
        audioUrl,
        savePath,
      );
      return savePath;
    } catch (e) {
      ScaffoldMessenger.maybeOf(context)!.showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.errorOccuredWhilePlayingAudio,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
          backgroundColor: ColorsPallete.red70,
        ),
      );
      throw Exception();
    }
  }

  Future<void> playPause({
    required int index,
    required bool isPlaying,
    required String localPath,
  }) async {
    if (_audioIndexPlaying != null && _audioIndexPlaying == index) {
      if (isPlaying) {
        _audioPlayer.pause();
      } else {
        _audioPlayer.play();
      }
    } else if ((_audioIndexPlaying != null && _audioIndexPlaying != index) ||
        (_audioIndexPlaying == null)) {
      if (isPlaying) {
        _audioPlayer.stop();
      }
      _audioPlayer.setAudioSource(
        AudioSource.file(
          localPath,
        ),
      );
      try {
        await _audioPlayer.play();
      } catch (e) {
        ScaffoldMessenger.maybeOf(context)!.showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context)!.errorOccuredWhilePlayingAudio,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
              ),
            ),
            backgroundColor: ColorsPallete.red70,
          ),
        );
      }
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
        child: StatefulBuilder(builder: (context, state) {
          return CompositedTransformFollower(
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
                  child: _dropdownList.isEmpty
                      ? Center(
                          child: Text(
                            AppLocalizations.of(context)!.noData,
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(
                                  color: Colors.white,
                                ),
                          ),
                        )
                      : ListView(
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          children:
                              List.generate(_dropdownList.length, (index) {
                            AudioModel item = _dropdownList[index];
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 5,
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      StreamBuilder<PlayerState>(
                                        stream: _audioPlayer.playerStateStream,
                                        builder: (context, playingSnapshot) {
                                          bool isPlaying = playingSnapshot
                                                  .hasData
                                              ? playingSnapshot.data!.playing
                                              : false;
                                          return InkWell(
                                            onTap: () async {
                                              String localPath = item.audioUrl!
                                                  .split("/")
                                                  .last;
                                              var dir =
                                                  await getTemporaryDirectory();

                                              if (!File(
                                                "${dir.path}/$localPath.wav",
                                              ).existsSync()) {
                                                state(() {
                                                  isLoading = true;
                                                });
                                                await downloadAudio(
                                                  audioUrl: item.audioUrl!,
                                                  savePath:
                                                      "${dir.path}/$localPath.wav",
                                                ).then((value) async {
                                                  state(() {
                                                    item.setLocalPath = value;
                                                    isLoading = false;
                                                  });
                                                  await playPause(
                                                    index: index,
                                                    isPlaying: isPlaying,
                                                    localPath: value,
                                                  );
                                                });
                                              } else {
                                                await playPause(
                                                  index: index,
                                                  isPlaying: isPlaying,
                                                  localPath:
                                                      "${dir.path}/$localPath.wav",
                                                );
                                              }
                                              state(() {
                                                _audioIndexPlaying = index;
                                              });
                                            },
                                            child: isLoading &&
                                                    _audioIndexPlaying !=
                                                        null &&
                                                    _audioIndexPlaying == index
                                                ? const SizedBox(
                                                    height: 5,
                                                    width: 5,
                                                    child:
                                                        CircularProgressIndicator(
                                                      color: Colors.white,
                                                    ),
                                                  )
                                                : Icon(
                                                    ((_audioIndexPlaying !=
                                                                    null &&
                                                                _audioIndexPlaying ==
                                                                    index) &&
                                                            isPlaying)
                                                        ? FontAwesomeIcons
                                                            .circlePause
                                                        : FontAwesomeIcons
                                                            .circlePlay,
                                                    color: Colors.white,
                                                    size: 28,
                                                  ),
                                          );
                                        },
                                      ),
                                      const SizedBox(
                                        width: 15,
                                      ),
                                      StreamBuilder<Duration>(
                                        initialData:
                                            const Duration(seconds: 10),
                                        stream: _audioPlayer.positionStream,
                                        builder: (context, snapshotProgress) {
                                          final progress =
                                              snapshotProgress.hasData
                                                  ? snapshotProgress.data!
                                                  : Duration.zero;
                                          if (progress ==
                                              _audioPlayer.duration) {
                                            _audioPlayer.stop();
                                            _audioIndexPlaying = null;
                                          }
                                          return Expanded(
                                            child: Text(
                                              FormatStringUtils.formatDuration(
                                                _audioIndexPlaying != index
                                                    ? item.duration!
                                                    : progress.inSeconds,
                                              ),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall!
                                                  .copyWith(
                                                    color: Colors.white,
                                                  ),
                                            ),
                                          );
                                        },
                                      ),
                                      InkWell(
                                        onTap: () {
                                          if (_audioPlayer.playing) {
                                            _audioPlayer.stop();
                                          }
                                          if (widget.onDelete != null) {
                                            widget.onDelete!(item);
                                            state(() {
                                              _dropdownList.removeAt(index);
                                            });
                                          }
                                        },
                                        child: const Icon(
                                          FontAwesomeIcons.xmark,
                                          color: Colors.white,
                                          size: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Divider(
                                    color: Colors.white,
                                  )
                                ],
                              ),
                            );
                          }),
                        ),
                ),
              ),
            ),
          );
        }),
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
          _audioIndexPlaying = null;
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
              IgnorePointer(
                ignoring: _dropdownList.length >= widget.maxAudio!,
                child: InkWell(
                  onTap: () async {
                    if (_isDropdownOpen) {
                      _removeDropdown();
                    }
                    PermissionStatus audioPermission =
                        await Permission.microphone.request();
                    String filePath = await getTemporaryDirectory().then(
                        (value) => '${value.path}/${_generateRandomId()}.wav');
                    if (audioPermission != PermissionStatus.granted) {
                      DialogUtils.showMessageDialog(
                        context,
                        text: AppLocalizations.of(context)!
                            .permissionsSettingsMessage,
                        dialogType: DialogType.error,
                        primaryButtonText:
                            AppLocalizations.of(context)!.settings,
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
                        await _audioRecorder.start(
                          const RecordConfig(
                            encoder: AudioEncoder.wav,
                          ),
                          path: filePath,
                        );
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

                        String? file = await _audioRecorder.stop();
                        bool exist = File(file!).existsSync();
                        print(exist);
                        if (timeRecording != null) {
                          timeRecording!.cancel();
                        }
                        widget.onRecorded(
                          AudioModel(localPath: file),
                        );

                        setState(() {
                          _dropdownList.add(
                            AudioModel(localPath: file),
                          );
                        });
                      }
                    }
                  },
                  child: Icon(
                    FontAwesomeIcons.recordVinyl,
                    color: isRecording
                        ? ColorsPallete.red40
                        : ColorsPallete.gray20,
                  ),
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
