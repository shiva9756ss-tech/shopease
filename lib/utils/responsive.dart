import 'package:flutter/widgets.dart';

class Responsive {
  static bool isDesktop(BuildContext c) => MediaQuery.of(c).size.width >= 1000;
  static bool isTablet(BuildContext c) => MediaQuery.of(c).size.width >= 600 && MediaQuery.of(c).size.width < 1000;
  static bool isMobile(BuildContext c) => MediaQuery.of(c).size.width < 600;
}
