import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/plan/menu_import_list_model.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class Upload extends StatefulWidget {
  final List<String> menuImportData;
  final void Function(FilePickerResult?) onHandleUpload;

  const Upload({super.key, required this.onHandleUpload, required this.menuImportData});

  @override
  State<Upload> createState() => _UploadState();
}

class _UploadState extends State<Upload> {
  FilePickerResult result = const FilePickerResult([]);

  uploadHandler() async {
    try {
      await _dialogBuilder(context);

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
    final txt = ["Entry A", "Entry B", "Entry C","Entry C","Entry C","Entry C"];
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        TextTheme textTheme = Theme.of(context).textTheme;

        return SizedBox(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AlertDialog(
                backgroundColor: const Color.fromARGB(191, 11, 29, 55),
                title: Text(
                    textAlign: TextAlign.center,
                    'Importer une vidéo de',
                    style: textTheme.labelLarge
                        ?.copyWith(fontSize: 18, color: Colors.white)),
                content: SizedBox(
                  // height: 300,
                  width: 300,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => const Divider(
                      color: Colors.white,
                    ),
                    shrinkWrap: true,
                    itemCount: txt.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(
                          textAlign: TextAlign.center,
                         widget.menuImportData[index],
                          style: const TextStyle(color: Colors.white),
                        ),
                      );
                    },
                  ),
                ),
              ),
              Container(
                width: 320,
                decoration: const BoxDecoration(
                    color: Color.fromARGB(191, 11, 29, 55),
                    borderRadius: BorderRadius.all(Radius.circular(18))),
                child: TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text("Cancel")),
              )
            ],
          ),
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
