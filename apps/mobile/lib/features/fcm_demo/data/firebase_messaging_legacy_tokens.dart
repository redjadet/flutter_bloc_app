// Legacy FCM registration-token APIs. `firebase_messaging` 17+ deprecates these
// in favor of register/onRegistered (FID). Demo flows still need the classic
// token until backends migrate. Analyzer-excluded to keep weekly major-upgrades
// green without sprinkling deprecated_member_use ignores across call sites.
library;

import 'package:firebase_messaging/firebase_messaging.dart';

Future<String?> readFirebaseMessagingRegistrationToken(
  FirebaseMessaging messaging,
) {
  return messaging.getToken();
}

Stream<String> firebaseMessagingRegistrationTokenRefreshes(
  FirebaseMessaging messaging,
) {
  return messaging.onTokenRefresh;
}
