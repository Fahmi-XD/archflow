import "package:flutter/cupertino.dart";

import 'package:archflow/services/notification.dart';

class Youtube extends StatelessWidget {
  const Youtube({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: const Text("Youtube")),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 15.0,
          children: [
            CupertinoButton.filled(
              child: const Text("Tampilkan alert"),
              onPressed: () {
                showCupertinoDialog(
                  context: context,
                  builder: (BuildContext context) => CupertinoAlertDialog(
                    title: const Text("Hmmmm, ngapain?"),
                    content: const Text(
                      "bosen? tenang, ada Archflow yang siap membantu mendownload media dari berbagai aplikasi.",
                    ),
                    actions: <Widget>[
                      CupertinoDialogAction(
                        child: const Text("OK"),
                        onPressed: () {
                          Navigator.pop(context, "ok");
                        },
                      ),
                    ],
                  ),
                );
              },
            ),

            CupertinoButton.filled(
              child: const Text("Munculkan notif"),
              onPressed: () async {
                await showNotification();
              },
            ),

            CupertinoButton.filled(
              child: const Text("Tampilkan action sheet"),
              onPressed: () {
                showCupertinoModalPopup(
                  context: context,
                  builder: (context) => CupertinoActionSheet(
                    title: const Text("Modalsheet"),
                    message: const Text("Ini messagenya"),
                    actions: <CupertinoActionSheetAction>[
                      CupertinoActionSheetAction(
                        child: const Text('Option 1'),
                        onPressed: () {
                          Navigator.pop(context, 'Option 1 selected');
                        },
                      ),
                      CupertinoActionSheetAction(
                        child: const Text('Option 2'),
                        onPressed: () {
                          Navigator.pop(context, 'Option 2 selected');
                        },
                      ),
                    ],
                    cancelButton: CupertinoActionSheetAction(
                      isDefaultAction: true,
                      onPressed: () {
                        Navigator.pop(context, 'Cancelled');
                      },
                      child: const Text('Cancel'),
                    ),
                  ),
                );
              },
            ),

            CupertinoButton.filled(
              child: const Text("Tampilkan modal bottom"),
              onPressed: () {
                showCupertinoSheet(
                  context: context,
                  builder: (context) => CupertinoPageScaffold(
                    navigationBar: CupertinoNavigationBar(
                      middle: Text("Modal Title"),
                      leading: CupertinoNavigationBarBackButton(
                        previousPageTitle: "Back",
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    child: Center(child: Text("Isi modal di sini")),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
