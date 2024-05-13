import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomCircleAvatar extends StatefulWidget {
  final bool? isActivate;
  final String? imageUrl;
  final Color? borderColor;
  final bool? fromUrl;
  const CustomCircleAvatar({
    super.key,
    this.isActivate = false,
    this.imageUrl,
    this.borderColor,
    this.fromUrl = true,
  });

  @override
  State<CustomCircleAvatar> createState() => _CustomCircleAvatarState();
}

class _CustomCircleAvatarState extends State<CustomCircleAvatar> {
  ImageProvider? image;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      image = NetworkImage(widget.imageUrl!);
    });
  }

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
        child: !widget.fromUrl!
            ? CircleAvatar(
                backgroundImage: AssetImage(widget.imageUrl!),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                      color: widget.borderColor != null
                          ? widget.borderColor!
                          : (widget.isActivate!
                              ? ColorsPallete.green60
                              : ColorsPallete.grey60),
                      width: 2,
                    ),
                  ),
                ),
              )
            : CircleAvatar(
                backgroundImage: image!,
                onBackgroundImageError: (error, stackStrage) {
                  setState(() {
                    image = AssetImage(AppImageAssets.photo);
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(
                      color: widget.borderColor != null
                          ? widget.borderColor!
                          : (widget.isActivate!
                              ? ColorsPallete.green60
                              : ColorsPallete.grey60),
                      width: 2,
                    ),
                  ),
                ),
              ));
  }
}
