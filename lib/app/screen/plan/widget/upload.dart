import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class Upload extends StatefulWidget {
  final void Function(FilePickerResult?) onHandleUpload;

  const Upload({super.key, required this.onHandleUpload});

  @override
  State<Upload> createState() => _UploadState();
}

class _UploadState extends State<Upload> {
  FilePickerResult result = const FilePickerResult([]);

  uploadHandler() async {
    try {
      _dialogBuilder(context);

      // result = (await FilePicker.platform.pickFiles(allowMultiple: true))!;
      // if (result == FilePickerResult([])) {
      //   print("No file selected");
      // } else {
      //   setState(() {});
      //   for (var element in result.files) {
      //     print(element.name);
      //   }
      // }
    } catch (e) {
      throw Exception(e);
    } finally {
      widget.onHandleUpload(result);
    }
  }

  Future<void> _dialogBuilder(BuildContext context) {

    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
      TextTheme textTheme = Theme.of(context).textTheme;

        return AlertDialog(
          backgroundColor:  ColorsPallete.uploadDialogBackground,
          title:  Text(textAlign: TextAlign.center,'Importer une vidéo de', style: textTheme.labelLarge?.copyWith(
            fontSize: 18,
            color: ColorsPallete.white
          )),
          content: Text("dsd"),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Disable'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Enable'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: ColorsPallete.blue80,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: GestureDetector(
          onTap: () => uploadHandler(),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.add,
                  color: Colors.black,
                ),
              ),
              Text(
                "Importer une vidéo",
                style: textTheme.labelLarge?.copyWith(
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
