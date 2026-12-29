import 'package:material_ui/material_ui.dart';

abstract final class AppSpace {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const xxl = 32.0;
  static const touchTarget = 48.0;
}

abstract final class AppShape {
  static const pill = BorderRadius.all(Radius.circular(99));
  static const dock = BorderRadius.all(Radius.circular(30));
  static const hero = BorderRadiusDirectional.only(
    topStart: Radius.circular(30),
    topEnd: Radius.circular(66),
    bottomStart: Radius.circular(30),
    bottomEnd: Radius.circular(36),
  );
  static const primaryAction = BorderRadiusDirectional.only(
    topStart: Radius.circular(24),
    topEnd: Radius.circular(25),
    bottomStart: Radius.circular(20),
    bottomEnd: Radius.circular(10),
  );
  static const quickAction = BorderRadiusDirectional.only(
    topStart: Radius.circular(23),
    topEnd: Radius.circular(32),
    bottomStart: Radius.circular(25),
    bottomEnd: Radius.circular(22),
  );
}

abstract final class AppMotion {
  static const press = Duration(milliseconds: 130);
  static const selection = Duration(milliseconds: 220);
  static const entrance = Duration(milliseconds: 360);
  static const revealProgress = Duration(milliseconds: 740);
  static const easeOut = Curves.easeOutCubic;

  static Duration duration(BuildContext context, Duration duration) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
}
