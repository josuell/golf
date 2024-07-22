import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/helper/service/helper_service.dart';
import 'package:inside_golf_mobile/app/models/helper/home_page_parameter.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class HelperProvider with ChangeNotifier {
  final UtilsService _service = UtilsService();
  String link = "";
  bool isLoading = false;
  bool isConnectedToInternet = true;
  PersistentTabController? persistentTabController;
  bool hideBottomNavbar = false;
  GlobalKey<NavigatorState>? navigatorKey;
  Widget? screenRedirection;
  bool isRedirected = false;
  TabController? tabController;
  bool hasError = false;
  HomePageParameter onBoardingParameter = HomePageParameter(
    description: [],
    imageUrl: "",
    videoUrl: "",
  );

  bool isAllPermissionAccepted = true;
  int? defaultTabIndex;

  void setBottomNavbarVisibility(bool hide) {
    hideBottomNavbar = hide;
    notifyListeners();
  }

  void setPersistenNavbarConfig(
      {required PersistentTabController controller,
      required GlobalKey<NavigatorState> key}) {
    persistentTabController = controller;
    navigatorKey = key;
  }

  void redirectionTo(Widget screen) {
    screenRedirection = screen;
    isRedirected = true;
    notifyListeners();
  }

  void resetRedirection({bool? isRedirected, bool? resetScreen = false}) {
    if (resetScreen!) {
      screenRedirection = null;
    }
    if (isRedirected != null) {
      this.isRedirected = isRedirected;
    }
    notifyListeners();
  }

  onLoading(bool loading) {
    isLoading = loading;
    notifyListeners();
  }

  setError(bool error) {
    hasError = error;
    notifyListeners();
  }

  Future<String> shareLink() async {
    try {
      if (link.isEmpty) {
        onLoading(true);
        link = await _service.shareLink();
      }
      return link;
    } catch (error) {
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> onBoarding() async {
    try {
      onLoading(true);
      onBoardingParameter = await _service.getParameters();
      await downloadMedia(
        onBoardingParameter.videoUrl,
        onBoardingParameter.imageUrl,
      );
    } catch (error) {
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<bool> permissionAccess() async {
    late final Map<Permission, PermissionStatus> status;
    bool isAllAccepted = true;
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        status = await [
          Permission.storage,
        ].request();
      } else {
        status = await [
          Permission.photos,
        ].request();
      }
    } else if (Platform.isIOS) {
      status = await [
        Permission.storage,
      ].request();
    }

    status.forEach((permission, status) {
      if (status != PermissionStatus.granted) {
        isAllAccepted = true;
      }
    });

    return isAllAccepted;
  }

  void setAllPermissionAcceptedValue(bool isAccepted) {
    isAllPermissionAccepted = isAccepted;
    notifyListeners();
  }

  Future<void> downloadMedia(String backgroundUrl, String logoUrl) async {
    var tempPath = await getTemporaryDirectory();

    String backgroundfileName = backgroundUrl.split("/").last;
    String backgroundSavePath = "${tempPath.path}/$backgroundfileName";
    bool backgroundfileExist = File(backgroundSavePath).existsSync();

    String logoFileName = logoUrl.split("/").last;
    String logoSavePath = "${tempPath.path}/$logoFileName";
    bool logoFileExist = File(logoSavePath).existsSync();

    if (backgroundfileExist && logoFileExist) {
      onBoardingParameter.setLocalPath(
        backgroundImagePath: backgroundSavePath,
        logoImagePath: logoSavePath,
      );
    } else {
      try {
        await Future.wait([
          _service.downloadMedia(
            backgroundUrl,
            backgroundfileName,
            backgroundSavePath,
          ),
          _service.downloadMedia(
            logoUrl,
            logoFileName,
            logoSavePath,
          ),
        ]);
        onBoardingParameter.setLocalPath(
          backgroundImagePath: backgroundSavePath,
          logoImagePath: logoSavePath,
        );
      } catch (e) {
        onBoardingParameter.setLocalPath(
          backgroundImagePath: "",
          logoImagePath: "",
        );
        throw Exception(e);
      }
    }
  }

  Future<void> viewedVideo({required VideoModel video}) async {
    try {
      await _service.viewVideo(
        videoUuid: video.uuid,
      );
      video.isViewed = true;
      notifyListeners();
    } catch (error) {
      setError(false);
    }
  }

  void pauseVideo(VideoModel video) {
    video.isPlaying = false;
    notifyListeners();
  }

  jumpToTab(int index) {
    if (tabController != null) {
      defaultTabIndex = null;
      tabController!.index = index;
    } else {
      defaultTabIndex = index;
    }
    notifyListeners();
  }
}
