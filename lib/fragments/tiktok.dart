import 'dart:io';

import 'package:archflow/models/tiktok/neko_model.dart';
import "package:flutter/cupertino.dart";
import 'package:dio/dio.dart';

import 'package:archflow/services/tiktok.dart';
import 'package:archflow/services/download.dart';

final dio = Dio();

class Tiktok extends StatefulWidget {
  const Tiktok({super.key});

  @override
  State<StatefulWidget> createState() => _Tiktok();
}

class _Tiktok extends State<Tiktok> {
  final TextEditingController _textEditingController = TextEditingController(
    text: "",
  );
  final TextEditingController _copy = TextEditingController(text: "");
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _textEditingController.dispose();
    _copy.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void handleNext(BuildContext context) async {
    _focusNode.unfocus();

    showCupertinoDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PopScope(
          canPop: false,
          child: CupertinoPopupSurface(
            blurSigma: 2.0,
            isSurfacePainted: false,
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: CupertinoColors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CupertinoActivityIndicator(),
                    SizedBox(width: 10),
                    Text("Tunggu..."),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );

    INekoModel response = await TiktokService.neko(_textEditingController.text);

    if (context.mounted) {
      Navigator.of(context, rootNavigator: true).pop();
    }

    _copy.text = response.result.videoUrl;

    if (context.mounted) {
      showCupertinoSheet(
        context: context,
        builder: (context) => CupertinoPageScaffold(
          navigationBar: CupertinoNavigationBar(
            middle: Text("Media siap"),
            leading: CupertinoNavigationBarBackButton(
              previousPageTitle: "Back",
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          child: SafeArea(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.directional(
                      top: 20.0,
                      bottom: 20.0,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: Image.network(
                        response.result.cover,
                        width: 290,
                        height: 290,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return SizedBox(
                            height: 290.0,
                            width: 290.0,
                            child: CupertinoActivityIndicator(radius: 20.0),
                          );
                        },
                      ),
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoButton.filled(
                      onPressed: () async {
                        Directory dir = Directory('/storage/emulated/0/Download');
                        String filename = (response.result.title == "" ? response.result.author.name : response.result.title).replaceAll(" ", "-");
                        String fullPath = "${dir.path}/$filename.mp4";

                        await download2(dio, response.result.videoUrl, fullPath, context);
                      },
                      child: const Text("Download"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: const Text("Tiktok")),
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: Column(
            children: [
              const Text(
                "Linknya Mana Wak?",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25.0),
              ),
              Padding(
                padding: EdgeInsetsGeometry.directional(
                  top: 20.0,
                  bottom: 20.0,
                ),
                child: const Text(
                  "Jangan lupa masukin linknya doang ya mas, jangan sama teks lain :)",
                  style: TextStyle(
                    fontWeight: FontWeight.normal,
                    color: Color.fromARGB(255, 156, 156, 156),
                    fontSize: 15.0,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.directional(bottom: 20.0),
                child: CupertinoTextField(
                  controller: _textEditingController,
                  autofocus: false,
                  focusNode: _focusNode,
                  padding: EdgeInsetsGeometry.all(15.0),
                  placeholder: "Masukan link tiktok",
                  clearButtonMode: OverlayVisibilityMode.editing,
                ),
              ),
              CupertinoButton.filled(
                child: const Text("Lanjut"),
                onPressed: () => handleNext(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}