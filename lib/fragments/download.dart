import 'package:flutter/cupertino.dart';

class PhotoGridPage extends StatelessWidget {
  PhotoGridPage({super.key});

  final List<String> photos = List.generate(
    30,
    (index) => "assets/images/logo.jpg",
  );

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text("Photo Grid")),
      child: SafeArea(
        child: GridView.builder(
          physics: BouncingScrollPhysics(),
          padding: EdgeInsets.all(8),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: photos.length,
          itemBuilder: (context, index) {
            return CupertinoContextMenu(
              actions: [
                CupertinoContextMenuAction(
                  trailingIcon: CupertinoIcons.heart,
                  onPressed: () =>
                      Navigator.of(context, rootNavigator: true).pop(),
                  child: const Text('Favorite'),
                ),
                CupertinoContextMenuAction(
                  trailingIcon: CupertinoIcons.share,
                  onPressed: () =>
                      Navigator.of(context, rootNavigator: true).pop(),
                  child: const Text('Share'),
                ),
                CupertinoContextMenuAction(
                  isDestructiveAction: true,
                  trailingIcon: CupertinoIcons.trash,
                  onPressed: () =>
                      Navigator.of(context, rootNavigator: true).pop(),
                  child: const Text('Delete'),
                ),
              ],
              child: SizedBox(
                width: 300,
                height: 300,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.all(Radius.circular(20.0)),
                  child: Image.asset(
                    photos[index],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: CupertinoColors.systemGrey4,
                        child: const Icon(
                          CupertinoIcons.exclamationmark_triangle,
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
