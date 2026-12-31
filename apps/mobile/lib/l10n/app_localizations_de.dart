// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get onlineTherapyAdminVerified => 'Verifiziert';

  @override
  String get onlineTherapyAdminUnverified => 'Nicht verifiziert';

  @override
  String get onlineTherapyAdminVerify => 'Verifizieren';

  @override
  String get onlineTherapyAdminRevoke => 'Verifizierung widerrufen';

  @override
  String get onlineTherapyAdminNoCandidates => 'Keine Therapeuten zur Prüfung';

  @override
  String get onlineTherapyAdminNoEvents => 'Noch keine Audit-Ereignisse';

  @override
  String get onlineTherapyAdminDenied => 'Administratorzugriff erforderlich';

  @override
  String get onlineTherapyAdminLoadFailed =>
      'Administratoransicht konnte nicht geladen oder aktualisiert werden';

  @override
  String get onlineTherapyAdminAuditBookingCreated => 'Termin gebucht';

  @override
  String get onlineTherapyAdminAuditBookingCancelled => 'Termin storniert';

  @override
  String get onlineTherapyAdminAuditVerificationChanged =>
      'Therapeutenverifizierung geändert';

  @override
  String get onlineTherapyConnectedTitle => 'Demo für verbundene Buchung';

  @override
  String get onlineTherapyConnectedUnavailable =>
      'Verbundene Buchung erfordert ein konfiguriertes Demo-Backend und eine Supabase-Anmeldung';

  @override
  String get onlineTherapyConnectedLoadFailed =>
      'Buchungen konnten nicht geladen oder aktualisiert werden. Erneut versuchen';

  @override
  String get onlineTherapyConnectedDate => 'Verfügbarkeitsdatum (UTC)';

  @override
  String get onlineTherapyConnectedNoSlots =>
      'Keine verfügbaren Zeiten für dieses Datum';

  @override
  String get onlineTherapyConnectedNoAppointments => 'Noch keine Termine';

  @override
  String get onlineTherapyConnectedMessages => 'Nachrichten';

  @override
  String get onlineTherapyConnectedMessagesEmpty => 'Noch keine Nachrichten.';

  @override
  String get onlineTherapyConnectedMessagesUnavailable =>
      'Die Nachrichten für diesen Termin sind nicht verfügbar.';

  @override
  String get onlineTherapyConnectedMessagesLoadFailed =>
      'Nachrichten konnten nicht geladen werden. Versuche es erneut.';

  @override
  String get onlineTherapyConnectedMessageSendFailed =>
      'Der Versand konnte nicht bestätigt werden. Versuche es erneut.';

  @override
  String get onlineTherapyConnectedMessageRejected =>
      'Die Nachricht konnte nicht gesendet werden. Prüfe den Text und versuche es erneut.';

  @override
  String get onlineTherapyConnectedMessageInput => 'Nachricht schreiben';

  @override
  String get onlineTherapyConnectedMessageOwn => 'Du';

  @override
  String get onlineTherapyConnectedMessageDiscard => 'Entwurf verwerfen';

  @override
  String get onlineTherapyConnectedMessageSent => 'Nachricht gesendet.';

  @override
  String get autoLabel => 'Automatisch';

  @override
  String get pausedLabel => 'Pausiert';

  @override
  String nextAutoDecrementIn(int s) {
    return 'Nächste automatische Verringerung in: ${s}s';
  }

  @override
  String get autoDecrementPaused => 'Automatische Verringerung pausiert';

  @override
  String get lastChangedLabel => 'Zuletzt geändert:';

  @override
  String get appTitle => 'Flutter BLoC App';

  @override
  String get homeTitle => 'Startseite';

  @override
  String get pushCountLabel => 'Aktueller Zählerstand:';

  @override
  String get incrementTooltip => 'Erhöhen';

  @override
  String get decrementTooltip => 'Verringern';

  @override
  String get loadErrorMessage =>
      'Gespeicherter Zähler konnte nicht geladen werden';

  @override
  String get saveErrorMessage => 'Zähler konnte nicht gespeichert werden';

  @override
  String get startAutoHint =>
      'Bei Zähler 0: Tippen Sie auf + für Auto-Verringerung';

  @override
  String get cannotGoBelowZero => 'Der Zähler kann nicht unter 0 gehen';

  @override
  String get openExampleTooltip => 'Beispielseite öffnen';

  @override
  String get openCaseStudyDemoTooltip => 'Zahnarzt-Fallstudien-Demo öffnen';

  @override
  String get openCalculatorTooltip => 'Zahlungsrechner öffnen';

  @override
  String get examplePageTitle => 'Feature-Demos';

  @override
  String get examplePageDescription =>
      'Entdecke zentrale Abläufe, native Integrationen und weitere Feature-Demos. Beginne mit Zähler, Aufgaben, Chat und Einstellungen.';

  @override
  String get exampleBackButtonLabel => 'Zurück zum Zähler';

  @override
  String get exampleNativeInfoButton => 'Native Infos abrufen';

  @override
  String get exampleNativeInfoTitle => 'Plattforminformationen';

  @override
  String get exampleNativeInfoError =>
      'Native Plattforminformationen konnten nicht abgerufen werden.';

  @override
  String get exampleNativeInfoDialogTitle => 'Plattformdetails';

  @override
  String get exampleNativeInfoDialogPlatformLabel => 'Plattform';

  @override
  String get exampleNativeInfoDialogVersionLabel => 'Version';

  @override
  String get exampleNativeInfoDialogManufacturerLabel => 'Hersteller';

  @override
  String get exampleNativeInfoDialogModelLabel => 'Modell';

  @override
  String get exampleNativeInfoDialogBatteryLabel => 'Akkustand';

  @override
  String get exampleDialogCloseButton => 'Schließen';

  @override
  String get exampleRunIsolatesButton => 'Isolat-Beispiele ausführen';

  @override
  String get exampleIsolateParallelPending =>
      'Parallele Aufgaben werden ausgeführt...';

  @override
  String exampleIsolateFibonacciLabel(int input, int value) {
    return 'Fibonacci($input) = $value';
  }

  @override
  String exampleIsolateParallelComplete(String values, int milliseconds) {
    return 'Parallel verdoppelte Werte: $values (abgeschlossen in $milliseconds ms)';
  }

  @override
  String get calculatorTitle => 'Zahlungsrechner';

  @override
  String get calculatorSummaryHeader => 'Zahlungsübersicht';

  @override
  String get calculatorResultLabel => 'Ergebnis';

  @override
  String get calculatorSubtotalLabel => 'Zwischensumme';

  @override
  String calculatorTaxLabel(String rate) {
    return 'Steuer ($rate)';
  }

  @override
  String calculatorTipLabel(String rate) {
    return 'Trinkgeld ($rate)';
  }

  @override
  String get calculatorTotalLabel => 'Zu kassierender Betrag';

  @override
  String get calculatorTaxPresetsLabel => 'Steuervorgaben';

  @override
  String get calculatorCustomTaxLabel => 'Individueller Steuersatz';

  @override
  String get calculatorCustomTaxDialogTitle => 'Individueller Steuersatz';

  @override
  String get calculatorCustomTaxFieldLabel => 'Steuersatz in Prozent';

  @override
  String get calculatorResetTax => 'Steuer zurücksetzen';

  @override
  String get calculatorTipRateLabel => 'Trinkgeld-Voreinstellungen';

  @override
  String get calculatorCustomTipLabel => 'Individuelles Trinkgeld';

  @override
  String get calculatorResetTip => 'Trinkgeld löschen';

  @override
  String get calculatorCustomTipDialogTitle => 'Individuelles Trinkgeld';

  @override
  String get calculatorCustomTipFieldLabel => 'Trinkgeld in Prozent';

  @override
  String get calculatorCancel => 'Abbrechen';

  @override
  String get calculatorApply => 'Übernehmen';

  @override
  String get calculatorKeypadHeader => 'Tastatur';

  @override
  String get calculatorClearLabel => 'Zurücksetzen';

  @override
  String get calculatorBackspace => 'Rücktaste';

  @override
  String get calculatorPercentCommand => 'Prozent';

  @override
  String get calculatorToggleSign => 'Vorzeichen wechseln';

  @override
  String get calculatorDecimalPointLabel => 'Dezimaltrennzeichen';

  @override
  String get calculatorErrorTitle => 'Fehler';

  @override
  String get calculatorErrorDivisionByZero =>
      'Division durch Null ist nicht möglich';

  @override
  String get calculatorErrorInvalidResult =>
      'Das Ergebnis ist keine gültige Zahl';

  @override
  String get calculatorErrorNonPositiveTotal =>
      'Der Gesamtbetrag muss größer als null sein';

  @override
  String get calculatorEquals => 'Betrag berechnen';

  @override
  String get calculatorPaymentTitle => 'Zahlungsübersicht';

  @override
  String get calculatorNewCalculation => 'Neue Berechnung';

  @override
  String get settingsBiometricPrompt =>
      'Authentifiziere dich, um die Einstellungen zu öffnen';

  @override
  String get settingsBiometricFailed =>
      'Identität konnte nicht bestätigt werden.';

  @override
  String get settingsBiometricUnavailable =>
      'Biometrische Authentifizierung ist im Web nicht verfügbar. Einstellungen werden trotzdem geöffnet.';

  @override
  String get openChartsTooltip => 'Diagramme öffnen';

  @override
  String get openGraphqlTooltip => 'GraphQL-Demo anzeigen';

  @override
  String get openSettingsTooltip => 'Einstellungen öffnen';

  @override
  String get settingsPageTitle => 'Einstellungen';

  @override
  String get settingsThrowTestException => 'Test-Exception auslösen';

  @override
  String get accountSectionTitle => 'Konto';

  @override
  String accountSignedInAs(String name) {
    return 'Angemeldet als $name';
  }

  @override
  String get accountSignedOutLabel => 'Nicht angemeldet.';

  @override
  String get accountSignInButton => 'Anmelden';

  @override
  String get accountManageButton => 'Konto verwalten';

  @override
  String get accountGuestLabel => 'Gastkonto wird verwendet';

  @override
  String get accountGuestDescription =>
      'Du bist anonym angemeldet. Erstelle ein Konto, um deine Daten zwischen Geräten zu synchronisieren.';

  @override
  String get accountUpgradeButton => 'Konto erstellen oder verknüpfen';

  @override
  String get themeSectionTitle => 'Erscheinungsbild';

  @override
  String get themeModeSystem => 'Systemstandard';

  @override
  String get themeModeLight => 'Hell';

  @override
  String get themeModeDark => 'Dunkel';

  @override
  String get languageSectionTitle => 'Sprache';

  @override
  String get languageSystemDefault => 'Gerätesprache verwenden';

  @override
  String get languageEnglish => 'Englisch';

  @override
  String get languageTurkish => 'Türkisch';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageFrench => 'Französisch';

  @override
  String get languageSpanish => 'Spanisch';

  @override
  String get languageArabic => 'Arabisch';

  @override
  String get appInfoSectionTitle => 'App-Informationen';

  @override
  String get settingsRemoteConfigSectionTitle => 'Remote Config';

  @override
  String get settingsRemoteConfigStatusIdle => 'Warte auf ersten Abruf';

  @override
  String get settingsRemoteConfigStatusLoading => 'Lade aktuelle Werte...';

  @override
  String get settingsRemoteConfigStatusLoaded => 'Aktuelle Werte geladen';

  @override
  String get settingsRemoteConfigStatusError =>
      'Remote Config konnte nicht geladen werden';

  @override
  String get settingsRemoteConfigErrorLabel => 'Letzter Fehler';

  @override
  String get remoteConfigAwesomeFeatureEnabled =>
      'Awesome-Funktion ist aktiviert';

  @override
  String get settingsRemoteConfigFlagLabel => 'Awesome-Feature-Flag';

  @override
  String get settingsRemoteConfigFlagEnabled => 'Aktiviert';

  @override
  String get settingsRemoteConfigFlagDisabled => 'Deaktiviert';

  @override
  String get settingsRemoteConfigTestValueLabel => 'Testwert';

  @override
  String get settingsRemoteConfigTestValueEmpty => 'Nicht gesetzt';

  @override
  String get settingsRemoteConfigRetryButton => 'Erneut abrufen';

  @override
  String get settingsRemoteConfigClearCacheButton => 'Konfig-Cache löschen';

  @override
  String get settingsSyncDiagnosticsTitle => 'Sync-Diagnostik';

  @override
  String get settingsSyncDiagnosticsEmpty =>
      'Noch keine Sync-Durchläufe aufgezeichnet.';

  @override
  String settingsSyncLastRunLabel(String timestamp) {
    return 'Letzter Lauf: $timestamp';
  }

  @override
  String settingsSyncOperationsLabel(int processed, int failed) {
    return 'Vorgänge: $processed verarbeitet, $failed fehlgeschlagen';
  }

  @override
  String settingsSyncPendingLabel(int count) {
    return 'Zu Beginn offen: $count';
  }

  @override
  String settingsSyncPrunedLabel(int count) {
    return 'Bereinigt: $count';
  }

  @override
  String settingsSyncDurationLabel(int ms) {
    return 'Dauer: ${ms}ms';
  }

  @override
  String get settingsSyncHistoryTitle => 'Aktuelle Sync-Läufe';

  @override
  String get settingsGraphqlCacheSectionTitle => 'GraphQL-Cache';

  @override
  String get settingsGraphqlCacheDescription =>
      'Lösche den zwischengespeicherten Länder/Kontinente-Datensatz der GraphQL-Demo. Daten werden beim nächsten Laden erneuert.';

  @override
  String get settingsGraphqlCacheClearButton => 'GraphQL-Cache leeren';

  @override
  String get settingsGraphqlCacheClearedMessage => 'GraphQL-Cache geleert';

  @override
  String get settingsGraphqlCacheErrorMessage =>
      'GraphQL-Cache konnte nicht geleert werden';

  @override
  String get settingsProfileCacheSectionTitle => 'Profil-Cache';

  @override
  String get settingsProfileCacheDescription =>
      'Lösche den lokal gespeicherten Profil-Snapshot, der die Profilseite offline rendert.';

  @override
  String get settingsProfileCacheClearButton => 'Profil-Cache löschen';

  @override
  String get settingsProfileCacheClearedMessage => 'Profil-Cache gelöscht';

  @override
  String get settingsProfileCacheErrorMessage =>
      'Profil-Cache konnte nicht gelöscht werden';

  @override
  String settingsDiagnosticsLastSyncedAt(
    String formattedDate,
    String formattedTime,
  ) {
    return 'Zuletzt synchronisiert: $formattedDate $formattedTime';
  }

  @override
  String settingsDiagnosticsCacheSizeKb(int kilobytes) {
    return 'Cache-Größe: $kilobytes KB';
  }

  @override
  String settingsDiagnosticsDataSource(String name) {
    return 'Quelle: $name';
  }

  @override
  String get networkRetryingSnackBarMessage => 'Wird erneut versucht…';

  @override
  String get appInfoVersionLabel => 'Version';

  @override
  String get appInfoBuildNumberLabel => 'Build-Nummer';

  @override
  String get appInfoLoadingLabel => 'App-Informationen werden geladen...';

  @override
  String get appInfoLoadErrorLabel =>
      'App-Informationen konnten nicht geladen werden.';

  @override
  String get appInfoRetryButtonLabel => 'Erneut versuchen';

  @override
  String get openChatTooltip => 'Mit KI chatten';

  @override
  String get openGenuiDemoTooltip => 'GenUI Demo';

  @override
  String get openGoogleMapsTooltip => 'Google-Maps-Demo öffnen';

  @override
  String get openWhiteboardTooltip => 'Whiteboard öffnen';

  @override
  String get openMarkdownEditorTooltip => 'Markdown-Editor öffnen';

  @override
  String get openTodoTooltip => 'Todo-Liste öffnen';

  @override
  String get openWalletconnectAuthTooltip => 'Wallet verbinden';

  @override
  String get chatPageTitle => 'KI-Chat';

  @override
  String get chatTransportSupabase => 'Supabase';

  @override
  String get chatTransportDirect => 'Direkt';

  @override
  String get chatTransportSupabaseSemanticsLabel =>
      'Supabase. Antworten laufen über den Supabase-Edge-Proxy; Hugging Face läuft auf dem Server.';

  @override
  String get chatTransportDirectSemanticsLabel =>
      'Direkt. Diese App ruft Hugging Face direkt auf.';

  @override
  String get chatTransportRenderOrchestration => 'Orchestrierung';

  @override
  String get chatTransportRenderOrchestrationSemanticsLabel =>
      'Orchestrierung. Antworten nutzen deinen FastAPI-Cloud-Dienst, der zu Hugging Face routet.';

  @override
  String get chatFastApiCloudBadgeLabel => 'FastAPI Cloud';

  @override
  String get chatFastApiCloudBadgeSemanticsLabel =>
      'FastAPI Cloud. Orchestrierung läuft auf FastAPI Cloud.';

  @override
  String get chatModelAuto => 'Auto';

  @override
  String get chatRenderStrictMode =>
      'FastAPI-Cloud-Demo im Strict-Modus; kein Fallback.';

  @override
  String get chatAuthRefreshRequired =>
      'Melde dich erneut an, um die FastAPI-Cloud-Chat-Demo fortzusetzen.';

  @override
  String get chatSessionEnded =>
      'Sitzung beendet. Starte nach dem Anmelden einen neuen Chat.';

  @override
  String get chatSwitchAccount =>
      'Konto wechseln, um die FastAPI-Cloud-Chat-Demo-Anmeldedaten zu aktualisieren.';

  @override
  String get chatTokenMissing =>
      'Hugging-Face-Token fehlt. Verbindung prüfen und erneut versuchen.';

  @override
  String get chatOrchestrationTooltip =>
      'Serverseitige Modellwahl, wenn Auto gewählt ist.';

  @override
  String get chatOfflineBadgeLabel => 'Offline';

  @override
  String get chatOfflineBadgeSemanticsLabel =>
      'Offline. Nachrichten werden synchronisiert, sobald du wieder online bist.';

  @override
  String get chatInputHint => 'Frag den Assistenten etwas...';

  @override
  String get searchHint => 'Suchen...';

  @override
  String get retryButtonLabel => 'ERNEUT VERSUCHEN';

  @override
  String get featureLoadError =>
      'Diese Funktion konnte nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get chatSendButton => 'Nachricht senden';

  @override
  String get chatEmptyState => 'Beginne das Gespräch mit einer Nachricht.';

  @override
  String get chatModelLabel => 'Modell';

  @override
  String get chatModelGptOss20b => 'GPT-OSS-20B';

  @override
  String get chatModelGptOss120b => 'GPT-OSS-120B';

  @override
  String get chatHistoryShowTooltip => 'Verlauf anzeigen';

  @override
  String get chatHistoryHideTooltip => 'Verlauf ausblenden';

  @override
  String get chatHistoryPanelTitle => 'Konversationsverlauf';

  @override
  String get chatHistoryStartNew => 'Neue Unterhaltung starten';

  @override
  String get chatHistoryClearAll => 'Verlauf löschen';

  @override
  String get chatHistoryDeleteConversation => 'Unterhaltung löschen';

  @override
  String get chatHistoryClearAllWarning =>
      'Dadurch werden alle gespeicherten Unterhaltungen dauerhaft gelöscht.';

  @override
  String get chatMessageStatusPending => 'Synchronisation ausstehend';

  @override
  String get chatMessageStatusSyncing => 'Wird synchronisiert…';

  @override
  String get chatMessageStatusOffline =>
      'Offline – wird bei Verbindung gesendet';

  @override
  String get registerTitle => 'Registrieren';

  @override
  String get registerFullNameLabel => 'Vollständiger Name';

  @override
  String get registerFullNameHint => 'Max Mustermann';

  @override
  String get registerEmailLabel => 'E-Mail-Adresse';

  @override
  String get registerEmailHint => 'max.mustermann@example.com';

  @override
  String get registerPhoneLabel => 'Telefonnummer';

  @override
  String get registerPhoneHint => '5551234567';

  @override
  String get registerCountryPickerTitle => 'Wähle deine Ländervorwahl';

  @override
  String get registerPasswordLabel => 'Passwort';

  @override
  String get registerPasswordHint => 'Passwort erstellen';

  @override
  String get registerConfirmPasswordLabel => 'Passwort bestätigen';

  @override
  String get registerConfirmPasswordHint => 'Passwort erneut eingeben';

  @override
  String get registerSubmitButton => 'Weiter';

  @override
  String get registerDialogTitle => 'Registrierung abgeschlossen';

  @override
  String registerDialogMessage(String name) {
    return 'Willkommen an Bord, $name!';
  }

  @override
  String get registerDialogOk => 'OK';

  @override
  String get registerFullNameEmptyError =>
      'Bitte geben Sie Ihren vollständigen Namen ein';

  @override
  String get registerFullNameTooShortError =>
      'Der Name muss mindestens 2 Zeichen lang sein';

  @override
  String get registerEmailEmptyError =>
      'Bitte geben Sie Ihre E-Mail-Adresse ein';

  @override
  String get registerEmailInvalidError =>
      'Bitte geben Sie eine gültige E-Mail-Adresse ein';

  @override
  String get registerPasswordEmptyError => 'Bitte geben Sie Ihr Passwort ein';

  @override
  String get registerPasswordTooShortError =>
      'Das Passwort muss mindestens 8 Zeichen lang sein';

  @override
  String get registerPasswordLettersAndNumbersError =>
      'Verwenden Sie Buchstaben und Zahlen';

  @override
  String get registerPasswordWhitespaceError =>
      'Das Passwort darf keine Leerzeichen enthalten';

  @override
  String get registerTermsCheckboxPrefix => 'Ich habe die ';

  @override
  String get registerTermsCheckboxSuffix => ' gelesen und akzeptiere sie.';

  @override
  String get registerTermsLinkLabel => 'Allgemeinen Geschäftsbedingungen';

  @override
  String get registerTermsError =>
      'Bitte akzeptieren Sie die Bedingungen, um fortzufahren';

  @override
  String get registerTermsDialogTitle => 'Allgemeine Geschäftsbedingungen';

  @override
  String get registerTermsDialogBody =>
      'Mit der Kontoerstellung verpflichten Sie sich, die App verantwortungsvoll zu nutzen, andere Nutzer zu respektieren und alle geltenden Gesetze einzuhalten. Sie stimmen unserer Datenschutzrichtlinie zu, erkennen an, dass sich die Verfügbarkeit des Dienstes ändern kann, und akzeptieren, dass Ihr Konto bei Missbrauch oder Verstößen gesperrt werden kann.';

  @override
  String get registerTermsAcceptButton => 'Akzeptieren';

  @override
  String get registerTermsRejectButton => 'Abbrechen';

  @override
  String get registerTermsPrompt =>
      'Bitte lesen und akzeptieren Sie die Bedingungen, bevor Sie fortfahren.';

  @override
  String get registerTermsButtonLabel =>
      'Allgemeine Geschäftsbedingungen lesen';

  @override
  String get registerTermsSheetTitle => 'Allgemeine Geschäftsbedingungen';

  @override
  String get registerTermsSheetBody =>
      'Diese Demo-Anwendung darf nur verantwortungsvoll genutzt werden. Durch die Registrierung verpflichten Sie sich, Ihre Zugangsdaten zu schützen, geltende Gesetze einzuhalten und zu akzeptieren, dass Inhalte ausschließlich illustrativen Charakter haben und ohne Ankündigung geändert werden können. Wenn Sie nicht zustimmen, brechen Sie die Registrierung ab.';

  @override
  String get registerTermsDialogAcknowledge =>
      'Ich habe die Bedingungen gelesen';

  @override
  String get registerTermsCheckboxLabel =>
      'Ich akzeptiere die Allgemeinen Geschäftsbedingungen';

  @override
  String get registerTermsCheckboxDisabledHint =>
      'Bitte lesen Sie zuerst die Bedingungen.';

  @override
  String get registerTermsNotAcceptedError =>
      'Sie müssen die Bedingungen akzeptieren, um fortzufahren.';

  @override
  String get registerConfirmPasswordEmptyError =>
      'Bitte bestätigen Sie Ihr Passwort';

  @override
  String get registerConfirmPasswordMismatchError =>
      'Passwörter stimmen nicht überein';

  @override
  String get registerPhoneEmptyError =>
      'Bitte geben Sie Ihre Telefonnummer ein';

  @override
  String get registerPhoneInvalidError => 'Geben Sie 6 bis 15 Ziffern ein';

  @override
  String get profilePageTitle => 'Profil';

  @override
  String get anonymousSignInButton => 'Als Gast fortfahren';

  @override
  String get anonymousSignInDescription =>
      'Du kannst die App ohne Konto ausprobieren. Später kannst du in den Einstellungen upgraden.';

  @override
  String get anonymousSignInFailed =>
      'Gast-Sitzung konnte nicht gestartet werden. Bitte versuche es erneut.';

  @override
  String get anonymousUpgradeHint =>
      'Du nutzt derzeit eine Gast-Sitzung. Melde dich an, um deine Daten dauerhaft zu sichern.';

  @override
  String get authErrorInvalidEmail =>
      'Die E-Mail-Adresse scheint ungültig zu sein.';

  @override
  String get authErrorUserDisabled =>
      'Dieses Konto wurde deaktiviert. Bitte wende dich an den Support.';

  @override
  String get authErrorUserNotFound =>
      'Wir konnten kein Konto mit diesen Angaben finden.';

  @override
  String get authErrorWrongPassword =>
      'Das Passwort ist falsch. Bitte überprüfe es und versuche es erneut.';

  @override
  String get authErrorEmailInUse =>
      'Diese E-Mail ist bereits mit einem anderen Konto verknüpft.';

  @override
  String get authErrorOperationNotAllowed =>
      'Diese Anmeldemethode ist derzeit deaktiviert. Bitte wähle eine andere Option.';

  @override
  String get authErrorWeakPassword => 'Bitte wähle ein stärkeres Passwort.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Bitte melde dich erneut an, um diesen Vorgang abzuschließen.';

  @override
  String get authErrorCredentialInUse =>
      'Diese Anmeldedaten sind bereits einem anderen Konto zugeordnet.';

  @override
  String get authErrorInvalidCredential =>
      'Die angegebenen Anmeldedaten sind ungültig oder abgelaufen.';

  @override
  String get authErrorGeneric =>
      'Die Anfrage konnte nicht abgeschlossen werden. Bitte versuche es erneut.';

  @override
  String get authErrorNetworkRequestFailed =>
      'Überprüfen Sie Ihre Verbindung und versuchen Sie es erneut.';

  @override
  String get authErrorTooManyRequests =>
      'Zu viele Versuche. Bitte warten Sie, bevor Sie es erneut versuchen.';

  @override
  String chatHistoryDeleteConversationWarning(String title) {
    return '\"$title\" löschen?';
  }

  @override
  String get cancelButtonLabel => 'Abbrechen';

  @override
  String get okButtonLabel => 'OK';

  @override
  String get doneButtonLabel => 'Fertig';

  @override
  String get logoutButtonLabel => 'Abmelden';

  @override
  String get sendButtonLabel => 'Senden';

  @override
  String get retryButtonShortLabel => 'Erneut';

  @override
  String get conversationHintLabel => 'Conversation';

  @override
  String get selectAppointmentHintLabel => 'Termin auswählen';

  @override
  String get cameraLabel => 'Kamera';

  @override
  String get microphoneLabel => 'Mikrofon';

  @override
  String get cameraPermissionGrantedLabel => 'Kameraberechtigung erteilt';

  @override
  String get microphonePermissionGrantedLabel => 'Mikrofonberechtigung erteilt';

  @override
  String get createSessionButtonLabel => 'Sitzung erstellen';

  @override
  String get joinButtonLabel => 'Beitreten';

  @override
  String get approveButtonLabel => 'Genehmigen';

  @override
  String get bookButtonLabel => 'Buchen';

  @override
  String get bookedLabel => 'Gebucht';

  @override
  String get cancelledLabel => 'Storniert';

  @override
  String get typeMessageHint => 'Nachricht eingeben…';

  @override
  String get onlineTherapyDemoControlsTitle => 'Demo controls';

  @override
  String get onlineTherapyDemoControlsIntro =>
      'Failure injection (demo-friendly). Changes affect the fake API behavior.';

  @override
  String onlineTherapyDemoControlsModeLabel(String mode) {
    return 'Mode: $mode';
  }

  @override
  String get onlineTherapyDemoControlsExplainNormal => 'Baseline success.';

  @override
  String get onlineTherapyDemoControlsExplainSlow =>
      'Adds delay so loading states are visible.';

  @override
  String get onlineTherapyDemoControlsExplainOffline =>
      'Throws Offline errors for failure UX.';

  @override
  String get onlineTherapyDemoControlsExplainMessageFailure =>
      'First message send fails (failed), retry succeeds (sent).';

  @override
  String get onlineTherapyDemoControlsExplainCallFailure =>
      'Video join fails and shows fallback state.';

  @override
  String get onlineTherapyDemoLoggedOutTitle => 'You are logged out.';

  @override
  String get onlineTherapyDemoLoggedOutMessage =>
      'Go back to the landing screen to sign in.';

  @override
  String get onlineTherapyDemoGoToLandingButton => 'Go to landing';

  @override
  String get onlineTherapyDemoClientHubTitle => 'Client — Therapy demo';

  @override
  String get onlineTherapyDemoTherapistHubTitle => 'Therapist — Therapy demo';

  @override
  String get onlineTherapyDemoAdminHubTitle => 'Admin — Therapy demo';

  @override
  String get onlineTherapyDemoNavTherapists => 'Therapists';

  @override
  String get onlineTherapyDemoNavMyAppointments => 'My appointments';

  @override
  String get onlineTherapyDemoNavAppointments => 'Appointments';

  @override
  String get onlineTherapyDemoNavMessaging => 'Messaging';

  @override
  String get onlineTherapyDemoNavCall => 'Call';

  @override
  String get onlineTherapyDemoNavControls => 'Controls';

  @override
  String get onlineTherapyDemoControlsNavTitle =>
      'Controls (network/failure injection)';

  @override
  String get onlineTherapyDemoNavTherapistVerification =>
      'Therapist verification';

  @override
  String get onlineTherapyDemoNavAuditFeed => 'Audit feed';

  @override
  String get deleteButtonLabel => 'Löschen';

  @override
  String get chatHistoryEmpty => 'Noch keine gespeicherten Unterhaltungen.';

  @override
  String chatHistoryConversationTitle(int index) {
    return 'Unterhaltung $index';
  }

  @override
  String chatHistoryUpdatedAt(String timestamp) {
    return 'Aktualisiert $timestamp';
  }

  @override
  String get chartPageTitle => 'Bitcoin-Preis (USD)';

  @override
  String get chartPageDescription =>
      'Schlusskurs der letzten 7 Tage (Quelle: CoinGecko)';

  @override
  String get chartPageError => 'Diagrammdaten konnten nicht geladen werden.';

  @override
  String get chartPageEmpty => 'Noch keine Diagrammdaten verfügbar.';

  @override
  String get chartZoomToggleLabel => 'Pinch-Zoom aktivieren';

  @override
  String get chartDataSourceCache => 'Cache';

  @override
  String get chartDataSourceSupabaseEdge => 'Supabase (Edge)';

  @override
  String get chartDataSourceSupabaseTables => 'Supabase (Tabellen)';

  @override
  String get chartDataSourceFirebaseCloud => 'Firebase (Cloud)';

  @override
  String get chartDataSourceFirebaseFirestore => 'Firebase (Firestore)';

  @override
  String get chartDataSourceRemote => 'Remote';

  @override
  String get graphqlSampleTitle => 'GraphQL-Länder';

  @override
  String get graphqlSampleFilterLabel => 'Nach Kontinent filtern';

  @override
  String get graphqlSampleAllContinents => 'Alle Kontinente';

  @override
  String get graphqlSampleErrorTitle => 'Etwas ist schiefgelaufen';

  @override
  String get graphqlSampleGenericError =>
      'Länder konnten derzeit nicht geladen werden.';

  @override
  String get graphqlSampleRetryButton => 'Erneut versuchen';

  @override
  String get graphqlSampleEmpty => 'Keine Länder entsprechen der Auswahl.';

  @override
  String get graphqlSampleCapitalLabel => 'Hauptstadt';

  @override
  String get graphqlSampleCurrencyLabel => 'Währung';

  @override
  String get graphqlSampleNetworkError =>
      'Netzwerkfehler. Bitte Verbindung prüfen und erneut versuchen.';

  @override
  String get graphqlSampleInvalidRequestError =>
      'Die Anfrage wurde abgelehnt. Bitte wähle einen anderen Filter.';

  @override
  String get graphqlSampleServerError =>
      'Der Dienst ist derzeit nicht verfügbar. Versuche es später erneut.';

  @override
  String get graphqlSampleDataError =>
      'Unerwartete Antwort empfangen. Bitte versuche es erneut.';

  @override
  String get graphqlSampleDataSourceCache => 'Cache';

  @override
  String get graphqlSampleDataSourceSupabaseEdge => 'Supabase (Edge)';

  @override
  String get graphqlSampleDataSourceSupabaseTables => 'Supabase (Tabellen)';

  @override
  String get graphqlSampleDataSourceRemote => 'Remote';

  @override
  String get exampleWebsocketButton => 'WebSocket-Demo öffnen';

  @override
  String get exampleEventBusDemoButton => 'Event-Bus-Demo öffnen';

  @override
  String get exampleNativePlatformShowcaseButton =>
      'Native-Platform-Showcase öffnen';

  @override
  String get nativePlatformShowcaseTitle => 'Native-Platform-Showcase';

  @override
  String get nativePlatformShowcaseIntro =>
      'Flutter läuft auf vielen Plattformen. Diese Seite ruft Swift, Kotlin und C/C++ aus Dart auf und zeigt, wie Nicht-Dart-Code hinter Repositories und Kanälen sitzt.';

  @override
  String get nativePlatformShowcaseInteropTitle => 'Live native Interop';

  @override
  String get nativePlatformShowcaseInteropSubtitle =>
      'Jede Zeile ist ein echter Aufruf von Dart in Host- oder nativen Code auf diesem Gerät.';

  @override
  String get nativePlatformShowcaseInteropSwiftLabel =>
      'Dart → Swift (MethodChannel)';

  @override
  String get nativePlatformShowcaseInteropKotlinLabel =>
      'Dart → Kotlin (MethodChannel)';

  @override
  String get nativePlatformShowcaseInteropCppLabel => 'Dart → C/C++ (FFI)';

  @override
  String get nativePlatformShowcaseInteropStatusSuccess => 'Erfolg';

  @override
  String get nativePlatformShowcaseInteropStatusUnavailable =>
      'Auf dieser Plattform nicht verfügbar';

  @override
  String get nativePlatformShowcaseInteropStatusFailed =>
      'Aufruf fehlgeschlagen';

  @override
  String get nativePlatformShowcaseRuntimePlatformLabel => 'Laufzeitplattform';

  @override
  String get nativePlatformShowcaseUiFamilyLabel => 'UI-Familie';

  @override
  String get nativePlatformShowcaseUiCupertino => 'Cupertino';

  @override
  String get nativePlatformShowcaseUiMaterial => 'Material';

  @override
  String get nativePlatformShowcasePlatformAndroid => 'Android';

  @override
  String get nativePlatformShowcasePlatformIos => 'iOS';

  @override
  String get nativePlatformShowcasePlatformMacos => 'macOS';

  @override
  String get nativePlatformShowcasePlatformWindows => 'Windows';

  @override
  String get nativePlatformShowcasePlatformLinux => 'Linux';

  @override
  String get nativePlatformShowcasePlatformWeb => 'Web';

  @override
  String get nativePlatformShowcaseCapabilityNativeViewEmbeddingTitle =>
      'Einbettung nativer Views';

  @override
  String get nativePlatformShowcaseCapabilityNativeViewEmbeddingSummary =>
      'Native UI-Oberflächen in Flutter-Layouts einbetten, wenn Widgets nicht reichen.';

  @override
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerTitle =>
      'Plattform-Packaging';

  @override
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerSummary =>
      'Plattformpakete zusammen mit dem Flutter-Bundle ausliefern und aktualisieren.';

  @override
  String get nativePlatformShowcaseCapabilityNativeCodeInteropTitle =>
      'Native Code-Interop';

  @override
  String get nativePlatformShowcaseCapabilityNativeCodeInteropSummary =>
      'Plattformsprachen hinter Repositories und Platform Channels aufrufen.';

  @override
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsTitle =>
      'Low-Level-Grafik';

  @override
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsSummary =>
      'GPU-gestützte APIs nutzen, wenn Flutters Canvas-Schicht an Grenzen stößt.';

  @override
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesTitle =>
      'Adaptive Gesten';

  @override
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesSummary =>
      'Bewegung, Haptik und Navigation an Plattformerwartungen anpassen.';

  @override
  String get nativePlatformShowcaseLesson1Title =>
      'Komponieren, nicht ersetzen';

  @override
  String get nativePlatformShowcaseLesson1Body =>
      'Flutter kann native Plattform-Views integrieren, statt sie zu ersetzen.';

  @override
  String get nativePlatformShowcaseLesson2Title => 'Designsysteme entkoppeln';

  @override
  String get nativePlatformShowcaseLesson2Body =>
      'Designsysteme sollten von der Kern-App-Logik getrennt sein.';

  @override
  String get nativePlatformShowcaseLesson3Title =>
      'Plattformverhalten isolieren';

  @override
  String get nativePlatformShowcaseLesson3Body =>
      'Plattformspezifisches Verhalten soll isoliert sein, nicht über Widgets verstreut.';

  @override
  String get nativePlatformShowcaseLesson4Title =>
      'Native Interop abstrahieren';

  @override
  String get nativePlatformShowcaseLesson4Body =>
      'Native Interop gehört hinter Abstraktionen, damit die App testbar bleibt.';

  @override
  String get nativePlatformShowcaseLoadError =>
      'Showcase-Daten konnten nicht geladen werden.';

  @override
  String get nativePlatformShowcaseRetry => 'Erneut versuchen';

  @override
  String get nativePlatformShowcaseTelemetryTitle =>
      'Nativer Telemetrie-Stream';

  @override
  String get nativePlatformShowcaseTelemetrySubtitle =>
      'Hochfrequente native Samples werden außerhalb des Hauptthreads aggregiert und als begrenzte EventChannel-Ereignisse geliefert.';

  @override
  String get nativePlatformShowcaseTelemetryWaiting =>
      'Warte auf native Telemetrie…';

  @override
  String get nativePlatformShowcaseTelemetryUnavailable =>
      'Nativer Telemetrie-Stream auf dieser Plattform nicht verfügbar.';

  @override
  String get nativePlatformShowcaseTelemetryFailed =>
      'Nativer Telemetrie-Stream fehlgeschlagen.';

  @override
  String get nativePlatformShowcaseTelemetrySourceRateLabel => 'Quellrate';

  @override
  String get nativePlatformShowcaseTelemetryDeliveredRateLabel => 'Lieferrate';

  @override
  String get nativePlatformShowcaseTelemetrySampleCountLabel =>
      'Samples pro Ereignis';

  @override
  String get nativePlatformShowcaseTelemetryDroppedCountLabel =>
      'Verworfene Samples';

  @override
  String get nativePlatformShowcaseTelemetryAverageValueLabel =>
      'Neuester Durchschnitt';

  @override
  String get nativePlatformShowcaseTelemetryValueAgeLabel => 'Wertalter';

  @override
  String get nativePlatformShowcaseTelemetryReceiptAgeLabel => 'Empfangsalter';

  @override
  String get nativePlatformShowcaseTelemetryValueStale =>
      'Angezeigter Wert ist veraltet';

  @override
  String get nativePlatformShowcaseTelemetryValueFresh =>
      'Angezeigter Wert ist aktuell';

  @override
  String get nativePlatformShowcaseTelemetrySourceLive => 'Quelle ist aktiv';

  @override
  String get nativePlatformShowcaseTelemetrySourceQuiet =>
      'Quellenempfang abgelaufen';

  @override
  String nativePlatformShowcaseTelemetryAgeValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String nativePlatformShowcaseTelemetryRateValue(int rate) {
    return '$rate Hz';
  }

  @override
  String get nativePlatformShowcasePlatformViewTitle =>
      'Native Platform-Ansicht';

  @override
  String get nativePlatformShowcasePlatformViewBody =>
      'Dieses Banner ist eine echte UiKitView oder AndroidView, gehostet von eigenen Swift/Kotlin-Factories.';

  @override
  String get nativePlatformShowcasePlatformViewUnavailable =>
      'Native Platform-View-Einbettung ist auf iOS- und Android-Geräten verfügbar.';

  @override
  String get nativePlatformShowcaseActionsTitle => 'Native Aktionen';

  @override
  String get nativePlatformShowcaseActionsSubtitle =>
      'Rufe Host-MethodChannel-Befehle für Haptik und das System-Share-Sheet auf.';

  @override
  String get nativePlatformShowcaseHapticButton => 'Haptik auslösen';

  @override
  String get nativePlatformShowcaseShareButton => 'Demo-Text teilen';

  @override
  String get nativePlatformShowcaseShareDemoText =>
      'Hallo vom Flutter Native-Platform-Showcase';

  @override
  String get nativePlatformShowcaseActionSuccess => 'Erfolg';

  @override
  String get nativePlatformShowcaseActionFailed => 'Fehlgeschlagen';

  @override
  String get nativePlatformShowcaseActionUnavailable => 'Nicht verfügbar';

  @override
  String get nativePlatformShowcaseLastActionLabel => 'Letzte Aktion';

  @override
  String get nativeSecurityShowcaseSectionTitle => 'Native security';

  @override
  String get nativeSecurityShowcaseSectionSubtitle =>
      'Live crypto, secure storage, and attestation calls into Android Keystore / biometrics and iOS CryptoKit / Keychain / Secure Enclave. Only status, reason codes, and counts ever reach Dart.';

  @override
  String get nativeSecurityCardCryptoTitle => 'Native crypto';

  @override
  String get nativeSecurityCardCryptoDescription =>
      'P-256 keys use Secure Enclave or Android Keystore when available; AES-GCM key residency is shown per device.';

  @override
  String get nativeSecurityRunP256Label => 'Run P-256 sign/verify';

  @override
  String get nativeSecurityRunAesLabel => 'Run AES-GCM round trip';

  @override
  String get nativeSecurityCardCertificateTitle => 'Certificate pinning policy';

  @override
  String get nativeSecurityCardCertificateDescription =>
      'Summary of the app\'s configured TLS/SPKI pin policy. Pins themselves are never shown.';

  @override
  String get nativeSecurityCertificateModeLabel => 'Mode';

  @override
  String get nativeSecurityCertificatePinHashLabel => 'Pin hash kind';

  @override
  String get nativeSecurityCertificateHostCountLabel => 'Configured hosts';

  @override
  String get nativeSecurityCertificatePrimaryPinCountLabel => 'Configured pins';

  @override
  String get nativeSecurityCertificateBackupPinCountLabel => 'Backup pins';

  @override
  String get nativeSecurityOpenCertificateDemoLabel => 'Open mutable pin demo';

  @override
  String get nativeSecurityCertificateMutableDemoUnavailable =>
      'Mutable demo unavailable in this build.';

  @override
  String get nativeSecurityCardStorageTitle => 'Secure storage lifecycle';

  @override
  String get nativeSecurityCardStorageDescription =>
      'Writes, reads back, and deletes a sentinel value from Keystore/Keychain-backed storage. The value itself is never logged or shown.';

  @override
  String get nativeSecurityRunStorageLabel => 'Run storage lifecycle';

  @override
  String get nativeSecurityCardAppCheckTitle => 'App Check attestation';

  @override
  String get nativeSecurityCardAppCheckDescription =>
      'Checks whether a cached Firebase App Check token is obtainable. Until providers are registered in Firebase Console, this probe reports setup needed — that is expected.';

  @override
  String get nativeSecurityAppCheckDisclaimer =>
      'The token itself is never shown or stored. Console registration is a separate Follow-up step and is not required for the other security cards.';

  @override
  String get nativeSecurityRunAppCheckLabel => 'Probe App Check token';

  @override
  String get nativeSecurityAppCheckIdleHint =>
      'If Firebase Console App Check registration is still pending, the result will say setup needed. That is normal for this demo.';

  @override
  String get nativeSecurityAppCheckStatusSetupNeeded => 'Setup needed';

  @override
  String get nativeSecurityAppCheckSetupGuidance =>
      'Register App Check providers in Firebase Console (Debug for local builds; Play Integrity on Android and App Attest on iOS for release), rebuild the app, then probe again. Other native security cards do not depend on this step.';

  @override
  String get nativeSecurityAppCheckErrorGuidance =>
      'Attestation failed on this device. If Console registration is still unfinished, complete provider setup and retry. Token material is never shown.';

  @override
  String nativeSecurityAppCheckIssuedDetail(String provider) {
    return 'Cached token obtainable (configured provider: $provider). Token material is never shown.';
  }

  @override
  String get nativeSecurityCardBiometricTitle =>
      'Biometric protected operation';

  @override
  String get nativeSecurityCardBiometricDescription =>
      'Runs a small crypto operation gated behind a biometric-strong prompt tied to a hardware-backed key.';

  @override
  String get nativeSecurityRunBiometricLabel => 'Run biometric operation';

  @override
  String get nativeSecurityOutcomeIdle => 'Not run yet';

  @override
  String get nativeSecurityStatusSuccess => 'Success';

  @override
  String get nativeSecurityStatusUnavailable => 'Unavailable';

  @override
  String get nativeSecurityStatusDenied => 'Denied';

  @override
  String get nativeSecurityStatusFailed => 'Failed';

  @override
  String get nativeSecurityReasonOk => 'Completed on-device.';

  @override
  String get nativeSecurityReasonMobileOnly =>
      'Available on iOS and Android only.';

  @override
  String get nativeSecurityReasonMissingPlugin =>
      'Native handler is not registered on this build.';

  @override
  String get nativeSecurityReasonTimeout => 'Native call timed out.';

  @override
  String get nativeSecurityReasonMalformedReply =>
      'Native reply was malformed.';

  @override
  String get nativeSecurityReasonPlatformError =>
      'Native platform call failed.';

  @override
  String get nativeSecurityReasonSecureEnclaveUnavailable =>
      'Secure Enclave unavailable on this device.';

  @override
  String get nativeSecurityReasonKeystoreUnavailable =>
      'Android Keystore could not create a key.';

  @override
  String get nativeSecurityReasonBiometricNotEnrolled =>
      'No biometrics enrolled on this device.';

  @override
  String get nativeSecurityReasonBiometricLockout =>
      'Biometric sensor is temporarily locked out.';

  @override
  String get nativeSecurityReasonBiometricCanceled =>
      'Biometric prompt was canceled.';

  @override
  String get nativeSecurityReasonBiometricUnsupported =>
      'Biometric hardware unsupported on this device.';

  @override
  String get nativeSecurityReasonConcurrentPrompt =>
      'Another biometric prompt is already active.';

  @override
  String get nativeSecurityReasonNotConfiguredOrTokenNull =>
      'No App Check token yet — Firebase Console registration is still pending.';

  @override
  String get nativeSecurityReasonAppCheckError =>
      'App Check attestation failed.';

  @override
  String get eventBusDemoTitle => 'Event-Bus-Demo';

  @override
  String get eventBusDemoIntro =>
      'Simuliert entkoppelte Kommunikation: Das Anmeldepanel löst Ereignisse aus; Home- und Benachrichtigungspanels hören zu, ohne sich gegenseitig zu referenzieren. Event Bus sparsam für app-weite Signale nutzen — Bildschirmzustand in Cubit/BLoC halten.';

  @override
  String get eventBusDemoLoginPanelTitle => 'Anmeldebildschirm (Publisher)';

  @override
  String get eventBusDemoHomePanelTitle => 'Startbildschirm (Listener)';

  @override
  String get eventBusDemoNotificationPanelTitle =>
      'Benachrichtigungsdienst (Listener)';

  @override
  String get eventBusDemoUserIdLabel => 'Benutzer-ID';

  @override
  String get eventBusDemoLoginButton => 'UserLoggedInEvent auslösen';

  @override
  String get eventBusDemoLogoutButton => 'UserLoggedOutEvent auslösen';

  @override
  String get eventBusDemoHomeWaiting => 'Warte auf UserLoggedInEvent…';

  @override
  String eventBusDemoHomeActive(String userId, int count) {
    return 'Benutzer $userId ist aktiv. Start $count Mal aktualisiert.';
  }

  @override
  String get eventBusDemoNotificationIdle => 'Push-Kanal inaktiv.';

  @override
  String eventBusDemoNotificationConnected(String userId) {
    return 'Push für Benutzer $userId verbunden.';
  }

  @override
  String get eventBusDemoGuidance =>
      'Gut geeignet: Analytics, Toasts, lose Modul-Hooks. Vermeiden: primärer UI-Zustand und Geschäftslogik — stattdessen Cubit/BLoC. Stream-Abos in dispose() immer abbrechen.';

  @override
  String get exampleGoogleMapsButton => 'Google-Maps-Demo öffnen';

  @override
  String exampleNativeBatteryLabel(int percent) {
    return 'Batteriestand: $percent%';
  }

  @override
  String get websocketDemoTitle => 'WebSocket-Demo';

  @override
  String get websocketDemoWebUnsupported =>
      'Die WebSocket-Demo ist in Web-Builds noch nicht verfügbar.';

  @override
  String get websocketReconnectTooltip => 'Neu verbinden';

  @override
  String get websocketEmptyState =>
      'Noch keine Nachrichten. Senden Sie eine Nachricht, um zu beginnen.';

  @override
  String get websocketMessageHint => 'Nachricht eingeben';

  @override
  String get websocketSendButton => 'Senden';

  @override
  String websocketStatusConnected(String endpoint) {
    return 'Verbunden mit $endpoint';
  }

  @override
  String websocketStatusConnecting(String endpoint) {
    return 'Verbinde mit $endpoint...';
  }

  @override
  String websocketErrorLabel(String error) {
    return 'WebSocket-Fehler: $error';
  }

  @override
  String get googleMapsPageTitle => 'Maps Demo';

  @override
  String get googleMapsPageGenericError =>
      'Kartendaten konnten nicht geladen werden.';

  @override
  String get googleMapsPageControlsHeading => 'Kartensteuerung';

  @override
  String get googleMapsPageMapTypeNormal => 'Standardkarte anzeigen';

  @override
  String get googleMapsPageMapTypeHybrid => 'Hybridkarte anzeigen';

  @override
  String get googleMapsPageTrafficToggle => 'Verkehr in Echtzeit anzeigen';

  @override
  String get googleMapsPageApiKeyHelp =>
      'Füge die Google-Maps-API-Schlüssel zu den nativen Projekten hinzu, um Live-Kacheln zu sehen.';

  @override
  String get googleMapsPageEmptyLocations => 'Noch keine Orte vorhanden.';

  @override
  String get googleMapsPageLocationsHeading => 'Ausgewählte Orte';

  @override
  String get googleMapsPageFocusButton => 'Fokussieren';

  @override
  String get googleMapsPageSelectedBadge => 'Ausgewählt';

  @override
  String get googleMapsPageMissingKeyTitle =>
      'Google-Maps-API-Schlüssel hinzufügen';

  @override
  String get googleMapsPageMissingKeyDescription =>
      'Hinterlege gültige Google-Maps-API-Schlüssel in den Plattformprojekten, um diese Demo zu verwenden.';

  @override
  String get googleMapsPageUnsupportedDescription =>
      'Die Google-Maps-Demo ist nur auf Android- und iOS-Builds verfügbar.';

  @override
  String get syncStatusOfflineTitle => 'Du bist offline';

  @override
  String syncStatusOfflineMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: '# Änderungen',
      one: '# Änderung',
      zero: 'deine Änderungen',
    );
    return 'Wir synchronisieren $_temp0, sobald du wieder online bist.';
  }

  @override
  String get syncStatusSyncingTitle => 'Änderungen werden synchronisiert';

  @override
  String syncStatusSyncingMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: 'Synchronisiere # Änderungen…',
      one: 'Synchronisiere # Änderung…',
      zero: 'Aktualisiere letzte Änderungen.',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusPendingTitle => 'Änderungen in Warteschlange';

  @override
  String syncStatusPendingMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: '# Änderungen warten auf Synchronisierung.',
      one: '# Änderung wartet auf Synchronisierung.',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusDegradedTitle => 'Synchronisationsprobleme erkannt';

  @override
  String get syncStatusDegradedMessage =>
      'Einige Daten wurden möglicherweise noch nicht synchronisiert. Tippe auf „Erneut versuchen“, um die Synchronisierung erneut zu starten.';

  @override
  String get backendDisabledTitle => 'Backend deaktiviert';

  @override
  String get backendDisabledMessage =>
      'Web-Modus ohne Backend. Firebase/Supabase sind nicht konfiguriert.';

  @override
  String get syncStatusSyncNowButton => 'Jetzt synchronisieren';

  @override
  String counterLastSynced(Object timestamp) {
    return 'Zuletzt synchronisiert: $timestamp';
  }

  @override
  String counterChangeId(Object changeId) {
    return 'Änderungs-ID: $changeId';
  }

  @override
  String get syncQueueInspectorButton => 'Sync-Warteschlange anzeigen';

  @override
  String get syncQueueInspectorEmpty => 'Keine ausstehenden Vorgänge.';

  @override
  String get syncQueueInspectorTitle => 'Ausstehende Synchronisationen';

  @override
  String syncQueueInspectorOperation(String entity, int attempts) {
    return 'Eintrag: $entity, Versuche: $attempts';
  }

  @override
  String get exampleTodoListButton => 'Aufgabenlisten-Demo';

  @override
  String get exampleChatListButton => 'Chatlisten-Demo';

  @override
  String get exampleSearchDemoButton => 'Search Demo';

  @override
  String get exampleProfileButton => 'Profile Demo';

  @override
  String get exampleRegisterButton => 'Register Demo';

  @override
  String get exampleLoggedOutButton => 'Logged Out Demo';

  @override
  String get exampleLibraryDemoButton => 'Library Demo';

  @override
  String get libraryDemoPageTitle => 'Library Demo';

  @override
  String get libraryDemoBrandName => 'Epoch';

  @override
  String get libraryDemoPanelTitle => 'Library';

  @override
  String get libraryDemoSearchHint => 'Search your library';

  @override
  String get libraryDemoCategoryScapes => 'Scapes';

  @override
  String get libraryDemoCategoryPacks => 'Packs';

  @override
  String get libraryDemoAssetsTitle => 'All Assets';

  @override
  String get libraryDemoAssetName => 'Asset Name';

  @override
  String get libraryDemoAssetTypeObject => 'Object';

  @override
  String get libraryDemoAssetTypeImage => 'Image';

  @override
  String get libraryDemoAssetTypeSound => 'Sound';

  @override
  String get libraryDemoAssetTypeFootage => 'Footage';

  @override
  String get libraryDemoAssetDuration => '00:00';

  @override
  String get libraryDemoFormatObj => 'OBJ';

  @override
  String get libraryDemoFormatJpg => 'JPG';

  @override
  String get libraryDemoFormatMp4 => 'MP4';

  @override
  String get libraryDemoFormatMp3 => 'MP3';

  @override
  String get libraryDemoBackButtonLabel => 'Back';

  @override
  String get libraryDemoFilterButtonLabel => 'Filter';

  @override
  String get todoListTitle => 'Todo List';

  @override
  String get todoListLoadError => 'Unable to load todos';

  @override
  String get todoListAddAction => 'Add todo';

  @override
  String get todoListSaveAction => 'Save';

  @override
  String get todoListCancelAction => 'Cancel';

  @override
  String get todoListDeleteAction => 'Delete';

  @override
  String get todoListEditAction => 'Bearbeiten';

  @override
  String get todoListCompleteAction => 'Abschließen';

  @override
  String get todoListUndoAction => 'Als aktiv markieren';

  @override
  String get todoListDeleteDialogTitle => 'Delete todo?';

  @override
  String todoListDeleteDialogMessage(String title) {
    return 'Delete \"$title\"? This cannot be undone.';
  }

  @override
  String get todoListSearchHint => 'Todos suchen...';

  @override
  String get todoListDeleteUndone => 'Todo gelöscht';

  @override
  String get todoListSortAction => 'Sortieren';

  @override
  String get todoListSortDateDesc => 'Datum (neueste zuerst)';

  @override
  String get todoListSortDateAsc => 'Datum (älteste zuerst)';

  @override
  String get todoListSortTitleAsc => 'Titel (A bis Z)';

  @override
  String get todoListSortTitleDesc => 'Titel (Z bis A)';

  @override
  String get todoListSortManual => 'Manuell (zum Sortieren ziehen)';

  @override
  String get todoListSortPriorityDesc => 'Priorität (hoch bis niedrig)';

  @override
  String get todoListSortPriorityAsc => 'Priorität (niedrig bis hoch)';

  @override
  String get todoListSortDueDateAsc => 'Fälligkeitsdatum (frühestes zuerst)';

  @override
  String get todoListSortDueDateDesc => 'Fälligkeitsdatum (spätestes zuerst)';

  @override
  String get todoListPriorityNone => 'None';

  @override
  String get todoListPriorityLow => 'Low';

  @override
  String get todoListPriorityMedium => 'Medium';

  @override
  String get todoListPriorityHigh => 'High';

  @override
  String get todoListDueDateLabel => 'Due date';

  @override
  String get todoListNoDueDate => 'Kein Fälligkeitsdatum';

  @override
  String get todoListClearDueDate => 'Fälligkeitsdatum entfernen';

  @override
  String get todoListPriorityLabel => 'Priority';

  @override
  String get todoListSelectAll => 'Select all';

  @override
  String get todoListClearSelection => 'Clear selection';

  @override
  String get todoListBatchDelete => 'Delete selected';

  @override
  String get todoListBatchDeleteDialogTitle => 'Delete selected todos?';

  @override
  String todoListBatchDeleteDialogMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count todos',
      one: '1 todo',
    );
    return 'Delete $_temp0? This cannot be undone.';
  }

  @override
  String get todoListBatchComplete => 'Complete selected';

  @override
  String get todoListBatchUncomplete => 'Uncomplete selected';

  @override
  String todoListItemsSelected(int count) {
    return '$count selected';
  }

  @override
  String get todoListAddDialogTitle => 'New todo';

  @override
  String get todoListEditDialogTitle => 'Edit todo';

  @override
  String get todoListTitlePlaceholder => 'Title';

  @override
  String get todoListDescriptionPlaceholder => 'Description (optional)';

  @override
  String get todoListEmptyTitle => 'No todos yet';

  @override
  String get todoListEmptyMessage => 'Add your first task to get started.';

  @override
  String get todoListFilterAll => 'All';

  @override
  String get todoListFilterActive => 'Active';

  @override
  String get todoListFilterCompleted => 'Completed';

  @override
  String get todoListClearCompletedAction => 'Clear completed';

  @override
  String get todoListClearCompletedDialogTitle => 'Clear completed todos?';

  @override
  String todoListClearCompletedDialogMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count completed todos',
      one: '1 completed todo',
    );
    return 'Delete $_temp0? This cannot be undone.';
  }

  @override
  String get exampleScapesButton => 'Scapes Demo';

  @override
  String get exampleWalletconnectAuthButton => 'WalletConnect Auth (Demo)';

  @override
  String get exampleCameraGalleryButton => 'Kamera & Galerie Demo';

  @override
  String get cameraGalleryPageTitle => 'Kamera & Galerie';

  @override
  String get cameraGalleryTakePhoto => 'Foto aufnehmen';

  @override
  String get cameraGalleryPickFromGallery => 'Aus Galerie wählen';

  @override
  String get cameraGalleryNoImage => 'Kein Bild ausgewählt';

  @override
  String get cameraGalleryPermissionDenied =>
      'Kamera- oder Galeriezugriff wurde verweigert.';

  @override
  String get cameraGalleryCancelled => 'Auswahl wurde abgebrochen.';

  @override
  String get cameraGalleryGenericError =>
      'Etwas ist schiefgelaufen. Bitte erneut versuchen.';

  @override
  String get cameraGalleryFileTooLarge =>
      'Diese Datei ist zu groß. Wählen Sie ein kleineres Bild.';

  @override
  String get cameraGalleryCameraUnavailable =>
      'Kamera ist nicht verfügbar. Nutzen Sie ein echtes Gerät oder wählen Sie aus der Galerie.';

  @override
  String get cameraGalleryProcessingLabel => 'Verarbeitung auf dem Gerät';

  @override
  String get cameraGalleryFilterOriginal => 'Original';

  @override
  String get cameraGalleryFilterGrayscale => 'Graustufen';

  @override
  String get cameraGalleryFilterSepia => 'Sepia';

  @override
  String get cameraGalleryFilterInvert => 'Invertieren';

  @override
  String get scapesPageTitle => 'Library / Scapes';

  @override
  String get scapeNameLabel => 'Scape Name';

  @override
  String scapeMetadataFormat(String duration, int assetCount) {
    String _temp0 = intl.Intl.pluralLogic(
      assetCount,
      locale: localeName,
      other: '$assetCount ASSETS',
      one: '1 ASSET',
    );
    return '$duration • $_temp0';
  }

  @override
  String get scapeFavoriteAddTooltip => 'Add favorite';

  @override
  String get scapeFavoriteRemoveTooltip => 'Remove favorite';

  @override
  String get scapeMoreOptionsTooltip => 'More options';

  @override
  String get scapesGridViewTooltip => 'Grid view';

  @override
  String get scapesListViewTooltip => 'List view';

  @override
  String get noWalletConnected =>
      'No wallet connected. Please connect a wallet first.';

  @override
  String get noWalletLinked => 'No wallet linked. Connect and link first.';

  @override
  String get couldNotPlayAudio => 'Could not play audio';

  @override
  String get scapesErrorOccurred => 'An error occurred';

  @override
  String get noScapesAvailable => 'No scapes available';

  @override
  String get genuiDemoPageTitle => 'GenUI Demo';

  @override
  String get genuiDemoHintText =>
      'Geben Sie eine Nachricht ein, um UI zu generieren...';

  @override
  String get genuiDemoSendButton => 'Senden';

  @override
  String get genuiDemoErrorTitle => 'Fehler';

  @override
  String get genuiDemoNoApiKey =>
      'GEMINI_API_KEY nicht konfiguriert. Bitte fügen Sie es zu secrets.json hinzu oder verwenden Sie --dart-define=GEMINI_API_KEY=...';

  @override
  String get walletconnectAuthTitle => 'Wallet verbinden';

  @override
  String get connectWalletButton => 'Wallet verbinden';

  @override
  String get walletAddress => 'Wallet-Adresse';

  @override
  String get linkToFirebase => 'Mit Konto verknüpfen';

  @override
  String get relinkToAccount => 'Erneut mit Konto verknüpfen';

  @override
  String get disconnectWallet => 'Trennen';

  @override
  String get walletConnected => 'Wallet verbunden';

  @override
  String get walletLinked => 'Wallet mit Konto verknüpft';

  @override
  String get walletConnectError => 'Wallet-Verbindung fehlgeschlagen';

  @override
  String get walletLinkError =>
      'Wallet konnte nicht mit Konto verknüpft werden';

  @override
  String get walletProfileSection => 'Profil';

  @override
  String get balanceOffChain => 'Saldo (Off-Chain)';

  @override
  String get balanceOnChain => 'Saldo (On-Chain)';

  @override
  String get rewards => 'Belohnungen';

  @override
  String get lastClaim => 'Letzte Auszahlung';

  @override
  String get lastClaimNever => 'Nie';

  @override
  String get nfts => 'NFTs';

  @override
  String nftsCount(int count) {
    return '$count NFT(s)';
  }

  @override
  String get playlearnTitle => 'Playlearn';

  @override
  String get playlearnTopicAnimals => 'Tiere';

  @override
  String get playlearnListen => 'Hören';

  @override
  String get playlearnTapToListen => 'Tippen zum Hören';

  @override
  String get playlearnBack => 'Zurück';

  @override
  String get openPlaylearnTooltip => 'Playlearn öffnen';

  @override
  String get openIgamingDemoTooltip => 'iGaming Demo';

  @override
  String get whiteboardChoosePenColor => 'Stiftfarbe wählen';

  @override
  String get whiteboardPickColor => 'Farbe wählen';

  @override
  String get whiteboardUndo => 'Rückgängig';

  @override
  String get whiteboardUndoLastStroke => 'Letzten Strich rückgängig';

  @override
  String get whiteboardRedo => 'Wiederholen';

  @override
  String get whiteboardRedoLastStroke =>
      'Rückgängig gemachten Strich wiederherstellen';

  @override
  String get whiteboardClear => 'Löschen';

  @override
  String get whiteboardClearAllStrokes => 'Alle Striche löschen';

  @override
  String get whiteboardPenColor => 'Stiftfarbe';

  @override
  String get whiteboardStrokeWidth => 'Strichstärke';

  @override
  String get whiteboardStrokeWidthThin => 'Dünn';

  @override
  String get whiteboardStrokeWidthMedium => 'Mittel';

  @override
  String get whiteboardStrokeWidthThick => 'Dick';

  @override
  String get whiteboardStrokeWidthExtra => 'Extra';

  @override
  String get errorUnknown => 'Ein unbekannter Fehler ist aufgetreten';

  @override
  String get errorNetwork =>
      'Netzwerkverbindungsfehler. Bitte überprüfen Sie Ihre Internetverbindung.';

  @override
  String get errorTimeout =>
      'Zeitüberschreitung der Anfrage. Bitte versuchen Sie es erneut.';

  @override
  String get errorUnauthorized =>
      'Anmeldung erforderlich. Bitte melden Sie sich erneut an.';

  @override
  String get errorForbidden =>
      'Zugriff verweigert. Sie haben keine Berechtigung für diese Aktion.';

  @override
  String get errorNotFound =>
      'Die angeforderte Ressource wurde nicht gefunden.';

  @override
  String get errorServer =>
      'Serverfehler. Bitte versuchen Sie es später erneut.';

  @override
  String get errorGeneric =>
      'Etwas ist schiefgelaufen. Bitte versuchen Sie es erneut.';

  @override
  String get errorClient =>
      'Clientfehler. Bitte überprüfen Sie Ihre Anfrage und versuchen Sie es erneut.';

  @override
  String get errorTooManyRequests =>
      'Zu viele Anfragen. Bitte warten Sie, bevor Sie es erneut versuchen.';

  @override
  String get errorServiceUnavailable =>
      'Dienst vorübergehend nicht verfügbar. Bitte versuchen Sie es in einer Minute erneut.';

  @override
  String get igamingDemoLobbyTitle => 'iGaming Demo';

  @override
  String get igamingDemoBalanceLabel => 'Virtuelles Guthaben';

  @override
  String get igamingDemoPlayGame => 'Lucky Spin spielen';

  @override
  String get igamingDemoGameTitle => 'Lucky Spin';

  @override
  String get igamingDemoStakeLabel => 'Einsatz';

  @override
  String get igamingDemoPlayButton => 'Drehen';

  @override
  String get igamingDemoResultWin => 'Gewonnen!';

  @override
  String get igamingDemoResultLoss => 'Diesmal leider kein Gewinn.';

  @override
  String get igamingDemoPlayAgain => 'Nochmal spielen';

  @override
  String get igamingDemoBackToLobby => 'Zurück zur Lobby';

  @override
  String get igamingDemoErrorInsufficientBalance => 'Nicht genug Guthaben';

  @override
  String get igamingDemoErrorLoadBalance =>
      'Guthaben konnte nicht geladen werden';

  @override
  String get igamingDemoSymbolLegendTitle => 'Symbole';

  @override
  String get igamingDemoSymbolWinHint =>
      'Drei gleiche Symbole = Gewinn. Unterschiedliche Symbole = Kein Gewinn.';

  @override
  String get igamingDemoSymbol7 => 'Sieben';

  @override
  String get igamingDemoSymbolStar => 'Stern';

  @override
  String get igamingDemoSymbolDiamond => 'Raute';

  @override
  String get igamingDemoSymbolCircle => 'Kreis';

  @override
  String get igamingDemoSymbolTriangle => 'Dreieck';

  @override
  String get igamingDemoSymbolGem => 'Edelstein';

  @override
  String get exampleIgamingDemoButton => 'iGaming Demo';

  @override
  String get exampleFcmDemoButton => 'FCM Demo';

  @override
  String get exampleFirebaseFunctionsButton => 'Firebase Functions testen';

  @override
  String get firebaseFunctionsTestTitle => 'Firebase Functions';

  @override
  String get firebaseFunctionsCallButton => 'helloWorld aufrufen';

  @override
  String get firebaseFunctionsTokenCallButton =>
      'issueRenderChatDemoHfReadToken aufrufen';

  @override
  String get firebaseFunctionsAuthRequired =>
      'Melden Sie sich an, um die Token-Funktion aufzurufen.';

  @override
  String get firebaseFunctionsSafeError =>
      'Callable fehlgeschlagen (Details ausgeblendet).';

  @override
  String get firebaseFunctionsGenericError => 'Callable fehlgeschlagen.';

  @override
  String get firebaseFunctionsMalformedResponse =>
      'Callable lieferte eine unerwartete Nutzlast.';

  @override
  String get firebaseFunctionsResultLabel => 'Ergebnis';

  @override
  String get firebaseUnavailableMessage => 'Firebase ist nicht initialisiert.';

  @override
  String get fcmDemoPageTitle => 'FCM Demo';

  @override
  String get fcmDemoPermissionLabel => 'Permission';

  @override
  String get fcmDemoPermissionNotDetermined => 'Not determined';

  @override
  String get fcmDemoPermissionAuthorized => 'Granted';

  @override
  String get fcmDemoPermissionDenied => 'Denied';

  @override
  String get fcmDemoPermissionProvisional => 'Provisional';

  @override
  String get fcmDemoFcmTokenLabel => 'FCM token';

  @override
  String get fcmDemoApnsTokenLabel => 'APNs token';

  @override
  String get fcmDemoTokenNotAvailable => 'Not available';

  @override
  String get fcmDemoCopyToken => 'Copy';

  @override
  String get fcmDemoCopySuccess => 'Copied to clipboard';

  @override
  String get fcmDemoCopyFailure => 'Copy failed';

  @override
  String get fcmDemoLastMessageLabel => 'Last message';

  @override
  String get fcmDemoLastMessageNone => 'None yet';

  @override
  String get fcmDemoLastMessageReceived => 'Message received';

  @override
  String get fcmDemoScopeNoteIos =>
      'On iOS, background/terminated delivery requires APNs key in Firebase Console.';

  @override
  String get fcmDemoScopeNoteSimulator =>
      'On iOS Simulator use the .apns file (drag onto simulator or xcrun simctl push).';

  @override
  String get iotDemoPageTitle => 'IoT-Demo';

  @override
  String get iotDemoDeviceListEmpty => 'Keine Geräte gefunden';

  @override
  String get iotDemoConnect => 'Verbinden';

  @override
  String get iotDemoDisconnect => 'Trennen';

  @override
  String get iotDemoToggle => 'Umschalten';

  @override
  String get iotDemoSetValue => 'Wert setzen';

  @override
  String get iotDemoSetValueHint => 'Wert';

  @override
  String get iotDemoStatusDisconnected => 'Getrennt';

  @override
  String get iotDemoStatusConnecting => 'Verbinde';

  @override
  String get iotDemoStatusConnected => 'Verbunden';

  @override
  String get iotDemoDeviceTypeLight => 'Licht';

  @override
  String get iotDemoDeviceTypeThermostat => 'Thermostat';

  @override
  String get iotDemoDeviceTypePlug => 'Steckdose';

  @override
  String get iotDemoDeviceTypeSensor => 'Sensor';

  @override
  String get iotDemoDeviceTypeSwitch => 'Schalter';

  @override
  String get iotDemoErrorLoad => 'Geräte konnten nicht geladen werden';

  @override
  String get iotDemoErrorConnect => 'Verbindung fehlgeschlagen';

  @override
  String get iotDemoErrorDisconnect => 'Trennen fehlgeschlagen';

  @override
  String get iotDemoErrorCommand => 'Befehl konnte nicht gesendet werden';

  @override
  String get iotDemoStateOn => 'An';

  @override
  String get iotDemoStateOff => 'Aus';

  @override
  String iotDemoCurrentValue(String value) {
    return 'Aktueller Wert: $value';
  }

  @override
  String iotDemoSetValueOutOfRange(String min, String max) {
    return 'Wert muss zwischen $min und $max liegen';
  }

  @override
  String get iotDemoSetValueInvalidNumber => 'Geben Sie eine gültige Zahl ein';

  @override
  String get iotDemoAddDevice => 'Gerät hinzufügen';

  @override
  String get iotDemoAddDeviceNameHint => 'Gerätename';

  @override
  String get iotDemoAddDeviceNameRequired => 'Name ist erforderlich';

  @override
  String iotDemoAddDeviceNameTooLong(String max) {
    return 'Name darf maximal $max Zeichen haben';
  }

  @override
  String get iotDemoAddDeviceTypeHint => 'Gerätetyp';

  @override
  String iotDemoAddDeviceInitialValue(String value) {
    return 'Anfangswert: $value';
  }

  @override
  String get iotDemoAddDeviceTooltip => 'Gerät hinzufügen';

  @override
  String get iotDemoErrorAdd => 'Gerät konnte nicht hinzugefügt werden';

  @override
  String get iotDemoFilterAll => 'Alle';

  @override
  String get iotDemoFilterOnOnly => 'Nur eingeschaltet';

  @override
  String get iotDemoFilterOffOnly => 'Nur ausgeschaltet';

  @override
  String get iotDemoHubTabCloud => 'Cloud';

  @override
  String get iotDemoHubTabBle => 'BLE';

  @override
  String get iotBleStatusTitle => 'Bluetooth status';

  @override
  String get iotBleMockModeLabel => 'Mock';

  @override
  String get iotBleRealModeLabel => 'Real';

  @override
  String get iotBlePlatformMockOnly =>
      'Real BLE is only available on Android and iOS. Mock mode is used on this platform.';

  @override
  String get iotBleAdapterUnknown => 'Unknown';

  @override
  String get iotBleScanTitle => 'Scan';

  @override
  String get iotBleScanTimeout10 => '10 seconds';

  @override
  String get iotBleScanTimeout30 => '30 seconds';

  @override
  String get iotBleScanTimeout60 => '60 seconds';

  @override
  String get iotBleStartScan => 'Start scan';

  @override
  String get iotBleStopScan => 'Stop scan';

  @override
  String get iotBleNoDevices =>
      'No devices found. Start a scan to discover mock peripherals.';

  @override
  String get iotBleDeviceListTitle => 'Discovered devices';

  @override
  String get iotBleConnectedTitle => 'Connection';

  @override
  String get iotBleNoDeviceSelected => 'No device selected';

  @override
  String get iotBleConnect => 'Connect';

  @override
  String get iotBleDisconnect => 'Disconnect';

  @override
  String get iotBleReconnect => 'Reconnect';

  @override
  String get iotBleServicesTitle => 'GATT services';

  @override
  String get iotBleNoServices => 'No services discovered yet';

  @override
  String iotBleCharacteristicCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count characteristics',
      one: '1 characteristic',
      zero: 'No characteristics',
    );
    return '$_temp0';
  }

  @override
  String get iotBleCharacteristicsTitle => 'Characteristics';

  @override
  String get iotBleReadWriteTitle => 'Read / write';

  @override
  String get iotBleHexMode => 'Hex mode';

  @override
  String get iotBleLastValue => 'Last value';

  @override
  String get iotBleWriteHint => 'Value to write';

  @override
  String get iotBleRead => 'Read';

  @override
  String get iotBleWrite => 'Write';

  @override
  String get iotBleWriteNoResponse => 'Write (no response)';

  @override
  String get iotBleSubscribe => 'Subscribe';

  @override
  String get iotBleEventLogTitle => 'Event log';

  @override
  String get iotBleClearLog => 'Clear';

  @override
  String get iotBleLogEmpty => 'No events yet';

  @override
  String get iotBleClassicTitle => 'Bluetooth Classic (mock)';

  @override
  String get iotBleClassicLimitation =>
      'Real RFCOMM is deferred. This section demonstrates a mock paired-device chat on all platforms.';

  @override
  String get iotBleClassicMessageHint => 'Message';

  @override
  String get iotBleClassicSend => 'Send';

  @override
  String get iotBleErrorInitialize => 'Failed to initialize BLE';

  @override
  String get iotBleErrorPermissionDenied => 'Bluetooth permission denied';

  @override
  String get iotBleErrorBluetoothDisabled => 'Bluetooth is disabled';

  @override
  String get iotBleErrorScan => 'Scan failed';

  @override
  String get iotBleErrorConnect => 'Connection failed';

  @override
  String get iotBleErrorDisconnect => 'Disconnect failed';

  @override
  String get iotBleErrorDiscover => 'Service discovery failed';

  @override
  String get iotBleErrorRead => 'Read failed';

  @override
  String get iotBleErrorWrite => 'Write failed';

  @override
  String get iotBleErrorSubscribe => 'Subscribe failed';

  @override
  String get iotBleErrorUnsupportedPlatform =>
      'BLE not supported on this platform';

  @override
  String get iotBleErrorCharacteristicNotFound => 'Characteristic not found';

  @override
  String get openIotDemoTooltip => 'IoT-Demo öffnen';

  @override
  String get openRealtimeMarketTooltip => 'Realtime-Market-Demo öffnen';

  @override
  String get searchAllResultsSectionTitle => 'ALLE ERGEBNISSE';

  @override
  String get searchErrorLoadingResults => 'Fehler beim Laden der Ergebnisse';

  @override
  String get searchNoResultsFound => 'Keine Ergebnisse gefunden';

  @override
  String get profileSeeMore => 'MEHR ANZEIGEN';

  @override
  String get moreTooltip => 'Mehr';

  @override
  String get whiteboardPageTitle => 'Whiteboard';

  @override
  String get playlearnNoWords => 'Keine Wörter';

  @override
  String get playlearnNoTopics => 'Keine Themen';

  @override
  String get commonEmptyStateTryAgain => 'Erneut versuchen';

  @override
  String get profileNoCachedProfile => 'Kein zwischengespeichertes Profil';

  @override
  String get profileCachedProfileDetailsUnavailable =>
      'Profil zwischengespeichert (Details nicht verfügbar)';

  @override
  String get loggedOutPhotoLabel => 'Foto';

  @override
  String get sessionExpiredMessage =>
      'Deine Sitzung ist abgelaufen. Bitte melde dich erneut an.';

  @override
  String get supabaseAuthTitle => 'Supabase-Auth';

  @override
  String get supabaseAuthSignIn => 'Anmelden';

  @override
  String get supabaseAuthSignUp => 'Registrieren';

  @override
  String get supabaseAuthSignOut => 'Abmelden';

  @override
  String get supabaseAuthEmailLabel => 'E-Mail';

  @override
  String get supabaseAuthPasswordLabel => 'Passwort';

  @override
  String get supabaseAuthPasswordMinLength => 'Mindestens 6 Zeichen';

  @override
  String get supabaseAuthDisplayNameLabel => 'Anzeigename (optional)';

  @override
  String get supabaseAuthNotConfigured =>
      'Supabase ist nicht konfiguriert. SUPABASE_URL und SUPABASE_ANON_KEY in den Einstellungen oder der Umgebung hinzufügen.';

  @override
  String get supabaseAuthErrorInvalidCredentials =>
      'Ungültige E-Mail oder Passwort';

  @override
  String get supabaseAuthErrorInvalidEmail =>
      'Bitte geben Sie eine gültige E-Mail-Adresse ein.';

  @override
  String get supabaseAuthErrorNetwork => 'Netzwerkfehler. Verbindung prüfen.';

  @override
  String get supabaseAuthErrorWeakPassword =>
      'Das Passwort muss mindestens 6 Zeichen haben.';

  @override
  String get supabaseAuthErrorUserAlreadyExists =>
      'Ein Konto mit dieser E-Mail existiert bereits. Melden Sie sich an.';

  @override
  String supabaseAuthSignedInAs(String email) {
    return 'Angemeldet als $email';
  }

  @override
  String get settingsIntegrationsSection => 'Integrationen';

  @override
  String get settingsSupabaseAuth => 'Supabase Auth';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonNo => 'No';

  @override
  String get exampleIapDemoButton => 'In-app purchases (IAP) demo';

  @override
  String get iapDemoPageTitle => 'In-App Purchases';

  @override
  String get iapDemoDisclaimer =>
      'Store IAP demo. Real purchases require App Store / Play sandbox testing. For emulator/simulator, use the simulated flow.';

  @override
  String get iapDemoUseFakeRepoLabel => 'Use simulated purchases';

  @override
  String get iapDemoForceOutcomeLabel => 'Force outcome';

  @override
  String get iapDemoEntitlementsTitle => 'Entitlements';

  @override
  String get iapDemoCreditsLabel => 'Credits';

  @override
  String get iapDemoPremiumLabel => 'Premium owned';

  @override
  String get iapDemoSubscriptionLabel => 'Subscription active';

  @override
  String get iapDemoSubscriptionExpiryLabel => 'Subscription expiry';

  @override
  String get iapDemoRestoreButton => 'Restore purchases';

  @override
  String get iapDemoProductsTitle => 'Products';

  @override
  String get iapDemoConsumablesTitle => 'Consumables';

  @override
  String get iapDemoNonConsumablesTitle => 'Non-consumables';

  @override
  String get iapDemoSubscriptionsTitle => 'Subscriptions';

  @override
  String get iapDemoLastResultLabel => 'Last result';

  @override
  String get iapDemoBuyButton => 'Buy';

  @override
  String get iapDemoNoProductsFound => 'No products found.';

  @override
  String get exampleCaseStudyDemoButton => 'Fallstudie-Demo (Zahnarzt)';

  @override
  String get caseStudyDemoTitle => 'Fallstudien-Demo';

  @override
  String get caseStudyDemoNewCase => 'Neuer Fall';

  @override
  String get caseStudyDemoHistory => 'Verlauf';

  @override
  String get caseStudyDemoSettings => 'Einstellungen';

  @override
  String get caseStudyDemoMetadataTitle => 'Falldaten';

  @override
  String get caseStudyDoctorNameLabel => 'Name der Ärztin / des Arztes';

  @override
  String get caseStudyCaseTypeLabel => 'Falltyp';

  @override
  String get caseStudyNotesLabel => 'Notizen (optional)';

  @override
  String get caseStudyContinue => 'Weiter';

  @override
  String get caseStudyCaseTypeImplant => 'Implantat';

  @override
  String get caseStudyCaseTypeOrtho => 'Kieferorthopädie';

  @override
  String get caseStudyCaseTypeCosmetic => 'Ästhetik';

  @override
  String get caseStudyCaseTypeGeneral => 'Allgemein';

  @override
  String get caseStudyRecordTitle => 'Antworten aufnehmen';

  @override
  String caseStudyQuestionProgress(int current, int total) {
    return 'Frage $current von $total';
  }

  @override
  String get caseStudyPickVideoCamera => 'Video aufnehmen';

  @override
  String get caseStudyPickVideoGallery => 'Aus Mediathek wählen';

  @override
  String get caseStudyNext => 'Weiter';

  @override
  String get caseStudyGoToReview => 'Zur Überprüfung';

  @override
  String get caseStudyBack => 'Zurück';

  @override
  String get caseStudyReviewTitle => 'Überprüfen & senden';

  @override
  String get caseStudySubmit => 'Senden';

  @override
  String get caseStudyAbandon => 'Fall verwerfen';

  @override
  String get caseStudyAbandonConfirmBody =>
      'Diesen Fall verwerfen und alle Aufnahmen dazu löschen?';

  @override
  String get caseStudyDeleteDialogTitle => 'Fall löschen?';

  @override
  String get caseStudyDeleteDialogBody =>
      'Diesen Fall dauerhaft löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get caseStudyUploading => 'Wird hochgeladen…';

  @override
  String get caseStudyDataModeLocalOnly => 'Nur lokal';

  @override
  String get caseStudyDataModeSupabase => 'Supabase';

  @override
  String get caseStudyHistoryTitle => 'Eingereichte Fälle';

  @override
  String get caseStudyHistoryEmpty => 'Noch keine eingereichten Fälle.';

  @override
  String get caseStudyHistoryDetailTitle => 'Falldetails';

  @override
  String get caseStudySubmittedAt => 'Eingereicht';

  @override
  String get caseStudyVideoMissing => 'Videodatei fehlt';

  @override
  String get caseStudyErrorGeneric =>
      'Etwas ist schiefgelaufen. Bitte erneut versuchen.';

  @override
  String get caseStudyHistoryDetailNotFound =>
      'Dieser Fall wurde nicht gefunden. Er wurde möglicherweise entfernt oder Sie haben keinen Zugriff.';

  @override
  String get caseStudyHistoryDetailUnavailable =>
      'Dieser Fall konnte nicht geladen werden. Prüfen Sie die Verbindung und versuchen Sie es erneut.';

  @override
  String get caseStudySubmitLocalHistoryFailed =>
      'Der Fall wurde in der Cloud gespeichert, aber der lokale Verlauf auf diesem Gerät konnte nicht aktualisiert werden. Nutzen Sie unten „Erneut lokal speichern“ oder öffnen Sie den Verlauf für Cloud-Einträge.';

  @override
  String get caseStudyRetryLocalSave => 'Erneut lokal speichern';

  @override
  String get caseStudyRefreshDetailTooltip => 'Aktualisieren';

  @override
  String get caseStudySignedUrlsRefreshHint =>
      'Die Wiedergabe nutzt temporäre Links (ca. 24 Stunden). Zum Aktualisieren nach unten ziehen oder Aktualisieren tippen, falls ein Video nicht läuft.';

  @override
  String get caseStudyQuestion1 =>
      'Stellen Sie Patient:in und Hauptbeschwerde vor.';

  @override
  String get caseStudyQuestion2 => 'Beschreiben Sie die relevante Anamnese.';

  @override
  String get caseStudyQuestion3 =>
      'Zeigen Sie Befunde der extraoralen Untersuchung.';

  @override
  String get caseStudyQuestion4 =>
      'Zeigen Sie Befunde der intraoralen Untersuchung.';

  @override
  String get caseStudyQuestion5 => 'Erläutern Sie die bildgebenden Befunde.';

  @override
  String get caseStudyQuestion6 => 'Gehen Sie Diagnose und Problemliste durch.';

  @override
  String get caseStudyQuestion7 =>
      'Beschreiben Sie besprochene Behandlungsoptionen.';

  @override
  String get caseStudyQuestion8 =>
      'Detailieren Sie den gewählten Behandlungsplan.';

  @override
  String get caseStudyQuestion9 =>
      'Zeigen Sie den unmittelbaren postoperativen Status.';

  @override
  String get caseStudyQuestion10 =>
      'Fassen Sie Nachsorge und Prognose zusammen.';

  @override
  String staffDemoAdminFlagged(int count) {
    return 'Flagged ($count)';
  }

  @override
  String get staffDemoAdminNoFlagged => 'No flagged entries found.';

  @override
  String staffDemoAdminRecentEntries(int count) {
    return 'Recent time entries ($count)';
  }

  @override
  String get staffDemoAdminSeedingReminder =>
      'Seeding reminders: create staffDemoProfiles (user uid), staffDemoSites (site id), and staffDemoShifts (shift id) documents in Firestore for full demo coverage.';

  @override
  String get staffDemoAdminTitle => 'Admin';

  @override
  String get staffDemoAssignToStaffLabel => 'Assign to staff';

  @override
  String get staffDemoComposeDefaultShiftBody =>
      'Your shift starts at 10:00. Please meet at the warehouse.';

  @override
  String get staffDemoComposeRecipientUserId => 'Recipient userId';

  @override
  String get staffDemoComposeSendShiftAssignment => 'Send shift assignment';

  @override
  String get staffDemoComposeStaffListFailed => 'Failed to load staff list.';

  @override
  String staffDemoComposeStaffListFailedWithDetails(String details) {
    return 'Failed to load staff list.\n$details';
  }

  @override
  String get staffDemoComposeTitle => 'Send shift assignment';

  @override
  String get staffDemoContentCouldNotLoadUrl => 'Could not load file URL.';

  @override
  String get staffDemoContentEmpty => 'No content yet.';

  @override
  String get staffDemoContentFailedToOpenItem => 'Failed to load content.';

  @override
  String get staffDemoContentTitle => 'Content';

  @override
  String staffDemoDashboardHello(String name) {
    return 'Hello, $name';
  }

  @override
  String get staffDemoDashboardInactiveProfile =>
      'This staff demo profile is inactive.';

  @override
  String get staffDemoDashboardIntro =>
      'Use the bottom tabs to navigate the demo. Accounting flow starts with Timeclock.';

  @override
  String get staffDemoDashboardLoading => 'Loading…';

  @override
  String get staffDemoDashboardNoProfile =>
      'No staff demo profile found for this user. Seed a staffDemoProfiles document keyed by this user\'s Firebase Auth uid in Firestore.';

  @override
  String get staffDemoDashboardTitle => 'Staff demo';

  @override
  String get staffDemoFormsErrorSiteRequired => 'Site ID is required.';

  @override
  String get staffDemoFormsManagerReport => 'Manager report';

  @override
  String get staffDemoFormsNotesLabel => 'Notes';

  @override
  String get staffDemoFormsSubmitAvailability => 'Submit availability';

  @override
  String get staffDemoFormsSubmitReport => 'Submit report';

  @override
  String get staffDemoFormsSubmitted => 'Submitted.';

  @override
  String get staffDemoFormsSuccessAvailability => 'Availability submitted';

  @override
  String get staffDemoFormsSuccessManagerReport => 'Manager report submitted';

  @override
  String get staffDemoFormsTitle => 'Forms';

  @override
  String get staffDemoFormsWeeklyAvailability => 'Weekly availability';

  @override
  String get staffDemoMessagesEmpty => 'No messages yet.';

  @override
  String get staffDemoMessagesErrorInboxLoadFailed =>
      'Failed to load inbox updates.';

  @override
  String get staffDemoMessagesTitle => 'Messages';

  @override
  String get staffDemoNavAdmin => 'Admin';

  @override
  String get staffDemoNavContent => 'Content';

  @override
  String get staffDemoNavForms => 'Forms';

  @override
  String get staffDemoNavHome => 'Home';

  @override
  String get staffDemoNavMsgs => 'Msgs';

  @override
  String get staffDemoNavProof => 'Proof';

  @override
  String get staffDemoNavTime => 'Time';

  @override
  String get staffDemoNotSignedIn => 'Not signed in.';

  @override
  String get staffDemoProofFailed => 'Failed.';

  @override
  String get staffDemoProofOfflineQueued =>
      'Offline: queued for sync when online.';

  @override
  String get staffDemoProofPhotos => 'Photos';

  @override
  String get staffDemoProofPickPhoto => 'Pick';

  @override
  String get staffDemoProofShiftIdOptional => 'Shift ID (optional)';

  @override
  String get staffDemoProofSignatureClear => 'Clear';

  @override
  String get staffDemoProofSignatureLabel => 'Signature';

  @override
  String get staffDemoProofSignatureNotSaved => 'Not saved';

  @override
  String get staffDemoProofSignatureSave => 'Save signature';

  @override
  String get staffDemoProofSignatureSaved => 'Saved';

  @override
  String get staffDemoProofSignatureSaveBefore => 'Please sign before saving.';

  @override
  String get staffDemoProofSignatureSaveSuccess => 'Signature saved.';

  @override
  String get staffDemoProofSubmit => 'Submit';

  @override
  String get staffDemoProofSubmitProof => 'Submit proof';

  @override
  String get staffDemoProofSubmittedEmpty => 'Submitted proof';

  @override
  String staffDemoProofSubmittedWithId(String proofId) {
    return 'Submitted proof $proofId';
  }

  @override
  String get staffDemoProofTakePhoto => 'Take photo';

  @override
  String get staffDemoProofTitle => 'Proof';

  @override
  String get staffDemoSitePickerEmpty => 'No sites found in staffDemoSites.';

  @override
  String get staffDemoSitePickerFailed => 'Failed to load sites.';

  @override
  String get staffDemoSitePickerLoading => 'Loading sites...';

  @override
  String get staffDemoSitePickerLabel => 'Site';

  @override
  String get staffDemoSubmitting => 'Submitting…';

  @override
  String get staffDemoTimeclockClockIn => 'Clock in';

  @override
  String get staffDemoTimeclockClockOut => 'Clock out';

  @override
  String staffDemoTimeclockClockedInStatus(String entryId) {
    return 'Status: clocked in ($entryId)';
  }

  @override
  String get staffDemoTimeclockClockedOutStatus => 'Status: clocked out';

  @override
  String staffDemoTimeclockDistanceMeters(String distanceM, String radiusM) {
    return 'Distance: ${distanceM}m (radius ${radiusM}m)';
  }

  @override
  String get staffDemoTimeclockLastResultFlags => 'Last result flags:';

  @override
  String get staffDemoTimeclockTitle => 'Timeclock';

  @override
  String get staffDemoVideoPlayerError => 'Could not load this video.';

  @override
  String get staffDemoActionSend => 'Send';

  @override
  String get staffDemoComposeMessageBodyLabel => 'Message body';

  @override
  String get staffDemoComposeRecipientUserIdHelper =>
      'Enter a Firebase Auth uid.';

  @override
  String get staffDemoInboxMessageFallback => 'Message';

  @override
  String get staffDemoShiftConfirmAction => 'Confirm';

  @override
  String get staffDemoShiftConfirmed => 'Confirmed';

  @override
  String get exampleRealtimeMarketButton => 'Echtzeitmarkt-Demo';

  @override
  String get realtimeMarketTitle => 'Echtzeitmarkt-Demo';

  @override
  String get realtimeMarketRetryButton => 'Retry';

  @override
  String get realtimeMarketStaleDataLabel => 'Showing cached data';

  @override
  String get realtimeMarketConnectionLive => 'Live';

  @override
  String get realtimeMarketConnectionReconnecting => 'Reconnecting';

  @override
  String get realtimeMarketConnectionOffline => 'Offline';

  @override
  String get realtimeMarketSideBuy => 'Buy';

  @override
  String get realtimeMarketSideSell => 'Sell';

  @override
  String get realtimeMarketOrderBookTitle => 'Order book';

  @override
  String get realtimeMarketTradesTitle => 'Recent trades';

  @override
  String get realtimeMarketLastPrice => 'Last price';

  @override
  String get realtimeMarketChartTitle => 'Price';

  @override
  String get realtimeMarketStatsTitle => '24h stats';

  @override
  String get realtimeMarketStatsHigh24h => '24h high';

  @override
  String get realtimeMarketStatsLow24h => '24h low';

  @override
  String get realtimeMarketStatsVolume => 'Volume';

  @override
  String get realtimeMarketLoadError => 'Could not load market data.';

  @override
  String get realtimeMarketOrderBookColumnPrice => 'Preis';

  @override
  String get realtimeMarketOrderBookColumnAmount => 'Menge';

  @override
  String get realtimeMarketTradesEmpty => 'Noch keine Trades';

  @override
  String get realtimeMarketPullToRefreshHint =>
      'Zum Aktualisieren nach unten ziehen';

  @override
  String get realtimeMarketDisclaimer =>
      'Simulierte Daten nur für die UI-Demo — kein echtes Exchange.';

  @override
  String get certificatePinningDemoTitle => 'Certificate pinning demo';

  @override
  String certificatePinningDemoModeLabel(String mode) {
    return 'Active mode: $mode';
  }

  @override
  String get certificatePinningDemoDisabledHint =>
      'Pinning is disabled by default. Demo probes use a local mock validator and do not change Dio TLS. Enable globally with --dart-define=CERT_PINNING_MODE=mockSuccess|mockFailure|real.';

  @override
  String get certificatePinningDemoScenarioLabel => 'Mock scenario';

  @override
  String get certificatePinningDemoProbeButton => 'Trigger secure probe';

  @override
  String get certificatePinningDemoResetButton => 'Reset scenario';

  @override
  String get certificatePinningDemoClearLogsButton => 'Clear logs';

  @override
  String get certificatePinningDemoStatusInitial =>
      'Ready. Select a scenario and run a probe.';

  @override
  String get certificatePinningDemoStatusValidating => 'Validating pin…';

  @override
  String certificatePinningDemoStatusSuccess(String matchKind) {
    return 'Validation succeeded ($matchKind).';
  }

  @override
  String get certificatePinningDemoLogsTitle => 'Developer logs';

  @override
  String get certificatePinningDemoLogsEmpty => 'No log entries yet.';

  @override
  String get certificatePinningDemoFailurePinMismatch =>
      'Certificate pin did not match. Connection blocked.';

  @override
  String get certificatePinningDemoFailureMissingPin =>
      'No pin configured for this host.';

  @override
  String get certificatePinningDemoFailureUnsupportedHost =>
      'Host is not allowed for pinning.';

  @override
  String get certificatePinningDemoFailureExpired =>
      'Certificate appears expired.';

  @override
  String get certificatePinningDemoFailureTimeout =>
      'Certificate validation timed out.';

  @override
  String get certificatePinningDemoFailureMalformed =>
      'Certificate data was malformed.';

  @override
  String get certificatePinningDemoFailureNetworkUnavailable =>
      'Network unavailable during validation.';

  @override
  String get certificatePinningDemoFailureValidation =>
      'Certificate validation failed.';

  @override
  String get certificatePinningDemoFailureUnknown =>
      'Something went wrong during validation.';

  @override
  String get exampleCertificatePinningDemoButton => 'Certificate pinning demo';

  @override
  String get openCertificatePinningDemoTooltip =>
      'Open certificate pinning demo';

  @override
  String get settingsAnalyticsConsentSectionTitle => 'Datenschutz';

  @override
  String get settingsAnalyticsConsentTitle => 'Produktanalytik';

  @override
  String get settingsAnalyticsConsentExplanation =>
      'Wenn aktiviert, kann die App nach Opt-in niedrigkardinale Produkt-Events (mode, source, result, variant) senden. Tokens, Nachrichteninhalte und Kennungen werden nie einbezogen. Standard ist aus.';

  @override
  String get settingsAnalyticsUnavailable =>
      'Analytics-Einwilligung ist vorübergehend nicht verfügbar. Produkt-Analytics bleiben aus.';

  @override
  String get productionReadinessPageTitle => 'Produktionsbereitschaft';

  @override
  String get exampleProductionReadinessButton => 'Produktionsbereitschaft';

  @override
  String get productionReadinessModeLabel => 'Laufzeitmodus';

  @override
  String get productionReadinessModeLive => 'Live Firebase';

  @override
  String get productionReadinessModeSimulated => 'Simuliert';

  @override
  String get productionReadinessConsentLabel => 'Analytics-Zustimmung';

  @override
  String get productionReadinessConsentOn => 'Erfassung aktiv';

  @override
  String get productionReadinessConsentOff =>
      'Erfassung deaktiviert (Standard)';

  @override
  String get productionReadinessEventCountLabel => 'Lokale Event-Anzahl';

  @override
  String get productionReadinessReleaseFlagLabel => 'Release-Flag';

  @override
  String get productionReadinessReleaseFlagEnabled => 'Aktiviert';

  @override
  String get productionReadinessReleaseFlagDisabled =>
      'Deaktiviert (Kill-Switch)';

  @override
  String get productionReadinessVariantLabel => 'Variante';

  @override
  String get productionReadinessSourceLabel => 'Konfigurationsquelle';

  @override
  String get productionReadinessCrashlyticsLabel => 'Crashlytics';

  @override
  String get productionReadinessCrashlyticsActive =>
      'Verfügbar (Firebase initialisiert)';

  @override
  String get productionReadinessCrashlyticsUnavailable =>
      'Nicht verfügbar (simuliert / kein Firebase)';

  @override
  String get productionReadinessCrashlyticsEmitNonFatalButton =>
      'Test-Non-Fatal senden';

  @override
  String get productionReadinessCrashlyticsNonFatalStatusLabel =>
      'Test-Non-Fatal-Status';

  @override
  String get productionReadinessCrashlyticsNonFatalIdle => 'Bereit';

  @override
  String get productionReadinessCrashlyticsNonFatalRecording =>
      'Wird aufgezeichnet…';

  @override
  String get productionReadinessCrashlyticsNonFatalRecordedLocal =>
      'Lokal aufgezeichnet (simuliert)';

  @override
  String get productionReadinessCrashlyticsNonFatalRecordedFirebase =>
      'In Crashlytics aufgezeichnet';

  @override
  String get productionReadinessCrashlyticsNonFatalFailed =>
      'Aufzeichnung fehlgeschlagen';

  @override
  String get productionReadinessFcmLabel => 'Push-Benachrichtigungen (FCM)';

  @override
  String get productionReadinessFcmModeLabel => 'FCM-Modus';

  @override
  String get productionReadinessFcmModeLive => 'Live';

  @override
  String get productionReadinessFcmModeSimulated => 'Simuliert';

  @override
  String get productionReadinessFcmPermissionLabel => 'Berechtigung';

  @override
  String get productionReadinessFcmLastSource => 'Letzte Quelle';

  @override
  String get productionReadinessFcmHasTitle => 'Hat Titel';

  @override
  String get productionReadinessFcmHasBody => 'Hat Text';

  @override
  String get productionReadinessFcmDataKeys => 'Datenschlüssel';

  @override
  String get productionReadinessFcmNoMessage =>
      'Noch keine Nachricht empfangen';

  @override
  String get productionReadinessEmitSimulatedButton =>
      'Simulierte Benachrichtigung senden';

  @override
  String get productionReadinessFrameTimingLabel => 'Frame-Timing';

  @override
  String get productionReadinessFrameSampleCount => 'Stichproben';

  @override
  String get productionReadinessFrameP90 => 'P90';

  @override
  String get productionReadinessFrameP99 => 'P99';

  @override
  String get productionReadinessFrameMissed => '>16,7 ms verpasst';

  @override
  String get productionReadinessKillSwitchBanner =>
      'Release-Kill-Switch ist deaktiviert. Demo-Funktionen können in Produktion aus sein.';

  @override
  String get productionReadinessSettingsLink => 'Einstellungen öffnen';

  @override
  String get productionReadinessNativeShowcaseLink =>
      'Native-Plattform-Showcase';

  @override
  String get exampleSocialFeedDemoButton => 'Social feed demo';

  @override
  String get socialFeedDemoTitle => 'Social feed demo';

  @override
  String get socialFeedDemoEmpty => 'No posts yet';

  @override
  String get socialFeedDemoOffline => 'Simulated offline — no cache';

  @override
  String get socialFeedDemoMalformed => 'Malformed feed payload';

  @override
  String get socialFeedDemoPageError => 'Could not load more posts';

  @override
  String get socialFeedDemoRetry => 'Retry';

  @override
  String get socialFeedDemoUnknownError => 'Something went wrong';

  @override
  String get socialFeedDemoLiked => 'Liked';

  @override
  String get socialFeedDemoNotLiked => 'Not liked';

  @override
  String get socialFeedDemoComment => 'Comment';

  @override
  String get socialFeedDemoSubmitComment => 'Submit comment';

  @override
  String get socialFeedDemoCommentsHeading => 'Kommentare';

  @override
  String get socialFeedDemoNoComments => 'Noch keine Kommentare';

  @override
  String get socialFeedDemoPending => 'Pending';

  @override
  String get socialFeedDemoMutationRejected => 'Action rejected';

  @override
  String get socialFeedDemoSimulatedOffline => 'Simulated offline';

  @override
  String get socialFeedDemoSimulatedOnline => 'Simulated online';

  @override
  String socialFeedDemoStaleCache(int minutes) {
    return 'Cached data ($minutes min old)';
  }

  @override
  String socialFeedDemoPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending actions',
      one: '1 pending action',
    );
    return '$_temp0';
  }

  @override
  String socialFeedDemoNeedsAttentionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count need attention',
      one: '1 needs attention',
    );
    return '$_temp0';
  }

  @override
  String get socialFeedDemoReconnecting => 'Reconnecting realtime…';

  @override
  String socialFeedDemoNewPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new posts',
      one: '1 new post',
    );
    return '$_temp0';
  }

  @override
  String get socialFeedDemoScenarioTitle => 'Scenario controls (simulated)';

  @override
  String get socialFeedDemoEmitNewPosts => 'Emit 3 new posts';

  @override
  String get socialFeedDemoReset => 'Reset current viewer demo';

  @override
  String get socialFeedDemoResetTitle => 'Reset viewer demo?';

  @override
  String socialFeedDemoResetBody(String viewer) {
    return 'Clears cache and queue for $viewer only.';
  }

  @override
  String get socialFeedDemoCancel => 'Cancel';

  @override
  String get socialFeedDemoConfirm => 'Reset';

  @override
  String get exampleSecureMessagingDemoButton => 'Secure messaging demo';

  @override
  String get secureMessagingDemoTitle => 'Secure messaging demo';

  @override
  String get secureMessagingDemoSecurityWarning =>
      'Demo only: AES key is process-ephemeral. Ciphertext cannot be decrypted after restart. Not production messaging security.';

  @override
  String get secureMessagingDemoUnavailable =>
      'Native core unavailable on this platform';

  @override
  String secureMessagingDemoVersionLabel(String version) {
    return 'Core version: $version';
  }

  @override
  String get secureMessagingDemoPlaintextLabel => 'Message';

  @override
  String get secureMessagingDemoEncryptButton => 'Encrypt';

  @override
  String get secureMessagingDemoDecryptButton => 'Decrypt';

  @override
  String get secureMessagingDemoResetButton => 'Reset';

  @override
  String get secureMessagingDemoSuccessLabel => 'Round trip matched';

  @override
  String get secureMessagingDemoErrorInvalidInput =>
      'Enter a non-empty message';

  @override
  String get secureMessagingDemoErrorMalformed => 'Ciphertext is malformed';

  @override
  String get secureMessagingDemoErrorAuthFailed => 'Authentication failed';

  @override
  String get secureMessagingDemoErrorUnsupportedVersion =>
      'Unsupported envelope version';

  @override
  String get secureMessagingDemoErrorInternal => 'Native core error';

  @override
  String get secureMessagingDemoErrorMismatch =>
      'Recovered plaintext did not match';

  @override
  String get exampleWeatherDemoButton => 'Wetter-Demo';

  @override
  String get exampleNotesDemoButton => 'Notizen-Demo';

  @override
  String get weatherDemoTitle => 'Wetter';

  @override
  String get weatherDemoCityLabel => 'Stadt';

  @override
  String get weatherDemoCityHint => 'z. B. Berlin';

  @override
  String get weatherDemoSearchButton => 'Suchen';

  @override
  String get weatherDemoIdleHint => 'Stadt suchen für Live-Wetter.';

  @override
  String get weatherDemoRetryButton => 'Erneut';

  @override
  String weatherDemoWindLabel(String speed) {
    return 'Wind: $speed km/h';
  }

  @override
  String get weatherDemoHourlyTitle => 'Nächste Stunden';

  @override
  String get weatherDemoAttribution => 'Wetterdaten von Open-Meteo.com';

  @override
  String get notesDemoTitle => 'Notizen';

  @override
  String get notesDemoEmpty => 'Noch keine Notizen.';

  @override
  String get notesDemoCreateButton => 'Notiz erstellen';

  @override
  String get notesDemoCreateTitle => 'Neue Notiz';

  @override
  String get notesDemoEditTitle => 'Notiz bearbeiten';

  @override
  String get notesDemoTitleLabel => 'Titel';

  @override
  String get notesDemoBodyLabel => 'Inhalt';

  @override
  String get notesDemoCancelButton => 'Abbrechen';

  @override
  String get notesDemoSaveButton => 'Speichern';

  @override
  String get notesDemoNoBody => '(Kein Inhalt)';

  @override
  String get exampleAiDecisionDemoButton => 'AI Decision Workbench';

  @override
  String get exampleOnlineTherapyDemoButton => 'Online-Therapie-Demo';

  @override
  String get exampleStaffAppDemoButton => 'Staff-App-Demo';

  @override
  String get openOnlineTherapyDemoTooltip => 'Online-Therapie-Demo öffnen';

  @override
  String get onlineTherapyDemoTitle => 'Online-Therapie-Demo';

  @override
  String get onlineTherapyDemoChooseRole => 'Rolle wählen';

  @override
  String get onlineTherapyDemoClientFlow => 'Klient:innen-Flow';

  @override
  String get onlineTherapyDemoTherapistFlow => 'Therapeut:innen-Flow';

  @override
  String get onlineTherapyDemoAdminFlow => 'Admin-Flow';

  @override
  String get aiDecisionDemoTitle => 'AI Decision Workbench';

  @override
  String get exampleInterviewSpineSection => 'Hier starten';

  @override
  String get exampleDepthDemosSection => 'Weitere Demos';

  @override
  String get exampleArchiveDemosSection => 'Archiv';

  @override
  String get realtimeMarketSkeletonPairLabel => 'BTC/USDT';

  @override
  String get realtimeMarketSkeletonPricePlaceholder => '12.345,67';

  @override
  String get carrierLineTitle => 'Business phone line (demo)';

  @override
  String get carrierLineIntro =>
      'Synthetic activity and simulated connection only. Not carrier calling, SMS, provisioning, or push-backend registration. Cubit + local Hive; shared FcmMessagingService is composed for P1 push UI.';

  @override
  String get carrierLineSimulatedBadge => 'Simulated connection';

  @override
  String get carrierLineConnectionConnected => 'Realtime connected (demo)';

  @override
  String get carrierLineConnectionConnecting => 'Connecting (demo)…';

  @override
  String get carrierLineConnectionDisconnected => 'Realtime offline (demo)';

  @override
  String get carrierLineConnectionError => 'Realtime error (demo)';

  @override
  String get carrierLineConnectButton => 'Connect';

  @override
  String get carrierLineDisconnectButton => 'Disconnect';

  @override
  String get carrierLineStatusSection => 'Line status (fixture)';

  @override
  String get carrierLineEsimTitle => 'eSIM';

  @override
  String get carrierLinePortingTitle => 'Porting';

  @override
  String get carrierLineBillingTitle => 'Billing';

  @override
  String get carrierLineEsimDetailFallback =>
      'Fixture: eSIM installed · demo only';

  @override
  String get carrierLinePortingDetailFallback =>
      'Fixture: port-in pending · demo only';

  @override
  String get carrierLineBillingDetailFallback =>
      'Fixture: payment method needs attention · demo only';

  @override
  String get carrierLineStatusUnknown => 'unknown';

  @override
  String get carrierLineStatusPending => 'pending';

  @override
  String get carrierLineStatusActive => 'active';

  @override
  String get carrierLineStatusAttention => 'attention';

  @override
  String get carrierLineStatusBlocked => 'blocked';

  @override
  String get carrierLinePushComposedNote =>
      'Push: composes shared FcmMessagingService. Interactive registration deferred to P1.';

  @override
  String get carrierLineInboxSection => 'Activity (local-only)';

  @override
  String get carrierLineInboxEmpty =>
      'No local activity. Seed runs once on first open.';

  @override
  String get carrierLineInboxKindCall => 'Call';

  @override
  String get carrierLineInboxKindMessage => 'Message';

  @override
  String get carrierLineMarkReadTooltip => 'Mark read';
}
