import 'package:flutter/widgets.dart';

class HomePageDeliveryController with ChangeNotifier {
  int currentTab = 1;

  void setTab(int index) {
    currentTab = index;
    notifyListeners();
  }
}
