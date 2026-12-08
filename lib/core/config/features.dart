import 'package:flutter/foundation.dart';

/// Features without a working backend yet (business accounts, underbanked
/// sign-up, fixed deposit, grants, zakat, Remita, flights).
///
/// Hidden in release builds so store users never reach a simulated flow;
/// visible in debug builds for development. Force on for a test build with
/// `--dart-define=SHOW_UNFINISHED=true`.
const bool kShowUnfinishedFeatures =
    bool.fromEnvironment('SHOW_UNFINISHED', defaultValue: !kReleaseMode);

/// Routes behind [kShowUnfinishedFeatures].
const unfinishedRoutes = <String>{
  '/business-account',
  '/business',
  '/fixed-deposit',
  '/grants-donation',
  '/zakat',
  '/remita',
  '/air-transport',
};
