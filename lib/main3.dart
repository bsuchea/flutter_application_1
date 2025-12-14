import 'package:flutter/cupertino.dart';
import 'dialog_widget.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'GestureDetector Example',
      home: CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('GestureDetector Example'),
        ),
        child: Builder(
          builder: (BuildContext innerContext) {
            return Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                      // Use the new 'innerContext'
                      onTap: () => DialogWidget.showTapDialog(innerContext),
                      child: const Text(
                        'Tap me!',
                        style: TextStyle(fontSize: 24.0),
                      )),
                  const SizedBox(width: 20),
                  GestureDetector(
                      // Use the new 'innerContext'
                      onDoubleTap: () =>
                          DialogWidget.showDoubleTapDialog(innerContext),
                      child: const Text(
                        "Double Tap me!",
                        style: TextStyle(fontSize: 24.0),
                      )),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
