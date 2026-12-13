// Mocktail stubs for legacy FCM token APIs (deprecated in firebase_messaging 17+).
// Analyzer-excluded so weekly `pub upgrade --major-versions` stays green.
library;

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:mocktail/mocktail.dart';

void stubFirebaseMessagingOnTokenRefresh(
  FirebaseMessaging messaging,
  Stream<String> Function() answer,
) {
  when(() => messaging.onTokenRefresh).thenAnswer((_) => answer());
}

void stubFirebaseMessagingGetToken(
  FirebaseMessaging messaging,
  Future<String?> Function() answer,
) {
  when(() => messaging.getToken()).thenAnswer((_) => answer());
}

void stubFirebaseMessagingGetTokenThrows(
  FirebaseMessaging messaging,
  Object error,
) {
  when(() => messaging.getToken()).thenThrow(error);
}

void verifyFirebaseMessagingGetTokenNeverCalled(FirebaseMessaging messaging) {
  verifyNever(() => messaging.getToken());
}
