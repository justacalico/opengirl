import 'package:flutter/foundation.dart';

import '../views/app_pages.dart';

class NavigationStore extends ChangeNotifier {
  AppPage _page = AppPage.source;

  AppPage get page => _page;

  void goTo(AppPage page) {
    if (_page == page) return;
    _page = page;
    notifyListeners();
  }
}
