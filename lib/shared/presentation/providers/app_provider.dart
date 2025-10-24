import 'package:flutter/cupertino.dart';

class AppProvider extends ChangeNotifier{
   int _currentIndex = 0;
   get currentIndex => _currentIndex;
   void setCurrentIndex(int newIndex){
     _currentIndex = newIndex;
     notifyListeners();
   }
}