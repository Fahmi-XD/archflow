import 'package:flutter/cupertino.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('About')),
      child: Center(
        child: SafeArea(
          child: Column(
            children: [
              CupertinoContextMenu(
                actions: <CupertinoContextMenuAction>[
                  CupertinoContextMenuAction(
                    trailingIcon: CupertinoIcons.heart,
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    child: const Text('Action 1'),
                  ),
                  CupertinoContextMenuAction(
                    trailingIcon: CupertinoIcons.share,
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    child: const Text('Action 2'),
                  ),
                  CupertinoContextMenuAction(
                    isDestructiveAction: true,
                    trailingIcon: CupertinoIcons.trash,
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    child: const Text('Delete'),
                  ),
                ],
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.0),
                  child: Image.network(
                    'https://i.pinimg.com/736x/ca/45/aa/ca45aa80634131a2d6b4f275c9fc5a84.jpg',
                    width: 250,
                    height: 250,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return CupertinoActivityIndicator();
                    },
                  ),
                ),
              ),
              CupertinoContextMenu(
                actions: <CupertinoContextMenuAction>[
                  CupertinoContextMenuAction(
                    trailingIcon: CupertinoIcons.heart,
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    child: const Text('Action 1'),
                  ),
                  CupertinoContextMenuAction(
                    trailingIcon: CupertinoIcons.share,
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    child: const Text('Action 2'),
                  ),
                  CupertinoContextMenuAction(
                    isDestructiveAction: true,
                    trailingIcon: CupertinoIcons.trash,
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    child: const Text('Delete'),
                  ),
                ],
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.0),
                  child: Image.network(
                    'https://i.pinimg.com/736x/ca/45/aa/ca45aa80634131a2d6b4f275c9fc5a84.jpg',
                    width: 250,
                    height: 250,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return CupertinoActivityIndicator();
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
