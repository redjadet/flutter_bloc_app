import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('tr'),
  ];

  /// No description provided for @onlineTherapyAdminVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get onlineTherapyAdminVerified;

  /// No description provided for @onlineTherapyAdminUnverified.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get onlineTherapyAdminUnverified;

  /// No description provided for @onlineTherapyAdminVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get onlineTherapyAdminVerify;

  /// No description provided for @onlineTherapyAdminRevoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke verification'**
  String get onlineTherapyAdminRevoke;

  /// No description provided for @onlineTherapyAdminNoCandidates.
  ///
  /// In en, this message translates to:
  /// **'No therapists to review'**
  String get onlineTherapyAdminNoCandidates;

  /// No description provided for @onlineTherapyAdminNoEvents.
  ///
  /// In en, this message translates to:
  /// **'No audit events yet'**
  String get onlineTherapyAdminNoEvents;

  /// No description provided for @onlineTherapyAdminDenied.
  ///
  /// In en, this message translates to:
  /// **'Administrator access is required'**
  String get onlineTherapyAdminDenied;

  /// No description provided for @onlineTherapyAdminLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load or update the administrator view'**
  String get onlineTherapyAdminLoadFailed;

  /// No description provided for @onlineTherapyAdminAuditBookingCreated.
  ///
  /// In en, this message translates to:
  /// **'Appointment booked'**
  String get onlineTherapyAdminAuditBookingCreated;

  /// No description provided for @onlineTherapyAdminAuditBookingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Appointment cancelled'**
  String get onlineTherapyAdminAuditBookingCancelled;

  /// No description provided for @onlineTherapyAdminAuditVerificationChanged.
  ///
  /// In en, this message translates to:
  /// **'Therapist verification changed'**
  String get onlineTherapyAdminAuditVerificationChanged;

  /// No description provided for @onlineTherapyConnectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Connected booking demo'**
  String get onlineTherapyConnectedTitle;

  /// No description provided for @onlineTherapyConnectedUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Connected booking needs a configured demo backend and Supabase sign-in'**
  String get onlineTherapyConnectedUnavailable;

  /// No description provided for @onlineTherapyConnectedLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load or update bookings. Try again'**
  String get onlineTherapyConnectedLoadFailed;

  /// No description provided for @onlineTherapyConnectedDate.
  ///
  /// In en, this message translates to:
  /// **'Availability date (UTC)'**
  String get onlineTherapyConnectedDate;

  /// No description provided for @onlineTherapyConnectedNoSlots.
  ///
  /// In en, this message translates to:
  /// **'No available times for this date'**
  String get onlineTherapyConnectedNoSlots;

  /// No description provided for @onlineTherapyConnectedNoAppointments.
  ///
  /// In en, this message translates to:
  /// **'No appointments yet'**
  String get onlineTherapyConnectedNoAppointments;

  /// No description provided for @onlineTherapyConnectedMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get onlineTherapyConnectedMessages;

  /// No description provided for @onlineTherapyConnectedMessagesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No messages yet.'**
  String get onlineTherapyConnectedMessagesEmpty;

  /// No description provided for @onlineTherapyConnectedMessagesUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Messages for this appointment are unavailable.'**
  String get onlineTherapyConnectedMessagesUnavailable;

  /// No description provided for @onlineTherapyConnectedMessagesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t load messages. Try again.'**
  String get onlineTherapyConnectedMessagesLoadFailed;

  /// No description provided for @onlineTherapyConnectedMessageSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Sending couldn’t be confirmed. Try again.'**
  String get onlineTherapyConnectedMessageSendFailed;

  /// No description provided for @onlineTherapyConnectedMessageRejected.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t send the message. Check the text and try again.'**
  String get onlineTherapyConnectedMessageRejected;

  /// No description provided for @onlineTherapyConnectedMessageInput.
  ///
  /// In en, this message translates to:
  /// **'Write a message'**
  String get onlineTherapyConnectedMessageInput;

  /// No description provided for @onlineTherapyConnectedMessageOwn.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get onlineTherapyConnectedMessageOwn;

  /// No description provided for @onlineTherapyConnectedMessageDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard draft'**
  String get onlineTherapyConnectedMessageDiscard;

  /// No description provided for @onlineTherapyConnectedMessageSent.
  ///
  /// In en, this message translates to:
  /// **'Message sent.'**
  String get onlineTherapyConnectedMessageSent;

  /// Label for choosing automatic behaviour, such as using the system theme
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get autoLabel;

  /// Label displayed when an automatic process is temporarily stopped
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get pausedLabel;

  /// Countdown message that shows how many seconds remain before the counter auto-decrements
  ///
  /// In en, this message translates to:
  /// **'Next auto-decrement in: {s}s'**
  String nextAutoDecrementIn(int s);

  /// Warning text shown when the automatic decrement routine is paused
  ///
  /// In en, this message translates to:
  /// **'Auto-decrement paused'**
  String get autoDecrementPaused;

  /// Caption shown before the timestamp of the last counter update
  ///
  /// In en, this message translates to:
  /// **'Last changed:'**
  String get lastChangedLabel;

  /// Application title shown on the launcher and app switcher
  ///
  /// In en, this message translates to:
  /// **'Flutter BLoC App'**
  String get appTitle;

  /// Title for the home screen in the demo application
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// Label preceding the current count value
  ///
  /// In en, this message translates to:
  /// **'Current count:'**
  String get pushCountLabel;

  /// Tooltip for the button that increases the counter
  ///
  /// In en, this message translates to:
  /// **'Increment'**
  String get incrementTooltip;

  /// Tooltip for the button that decreases the counter
  ///
  /// In en, this message translates to:
  /// **'Decrement'**
  String get decrementTooltip;

  /// Error message shown when counter data cannot be loaded from storage
  ///
  /// In en, this message translates to:
  /// **'Failed to load saved counter'**
  String get loadErrorMessage;

  /// Error message shown when counter data cannot be saved to storage
  ///
  /// In en, this message translates to:
  /// **'Failed to save counter'**
  String get saveErrorMessage;

  /// Hint explaining how to start the automatic decrement feature
  ///
  /// In en, this message translates to:
  /// **'Tap + to start auto-decrement'**
  String get startAutoHint;

  /// Error message displayed when the user tries to decrement past zero
  ///
  /// In en, this message translates to:
  /// **'Count cannot go below 0'**
  String get cannotGoBelowZero;

  /// Tooltip for navigating to the example feature page
  ///
  /// In en, this message translates to:
  /// **'Open example page'**
  String get openExampleTooltip;

  /// Tooltip for opening the case study demo flow from the home screen
  ///
  /// In en, this message translates to:
  /// **'Open dentist case study demo'**
  String get openCaseStudyDemoTooltip;

  /// Tooltip for navigating to the payment calculator page
  ///
  /// In en, this message translates to:
  /// **'Open payment calculator'**
  String get openCalculatorTooltip;

  /// Title of the portfolio feature demo hub
  ///
  /// In en, this message translates to:
  /// **'Feature demos'**
  String get examplePageTitle;

  /// Introduction to the feature demos and suggested starting points
  ///
  /// In en, this message translates to:
  /// **'Explore core workflows, native integrations, and smaller feature demos. Start with Counter, Todo, Chat, and Settings.'**
  String get examplePageDescription;

  /// Label for the button that returns from the example page to the counter
  ///
  /// In en, this message translates to:
  /// **'Back to counter'**
  String get exampleBackButtonLabel;

  /// Button label that triggers fetching platform information via MethodChannel
  ///
  /// In en, this message translates to:
  /// **'Fetch native info'**
  String get exampleNativeInfoButton;

  /// Title displayed above the platform information section
  ///
  /// In en, this message translates to:
  /// **'Platform info'**
  String get exampleNativeInfoTitle;

  /// Error message shown when fetching native platform information fails
  ///
  /// In en, this message translates to:
  /// **'Unable to fetch native platform info.'**
  String get exampleNativeInfoError;

  /// Title shown in the adaptive dialog that displays native platform information
  ///
  /// In en, this message translates to:
  /// **'Platform details'**
  String get exampleNativeInfoDialogTitle;

  /// Label for the platform name inside the platform info dialog
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get exampleNativeInfoDialogPlatformLabel;

  /// Label for the platform version inside the platform info dialog
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get exampleNativeInfoDialogVersionLabel;

  /// Label for the platform manufacturer inside the platform info dialog
  ///
  /// In en, this message translates to:
  /// **'Manufacturer'**
  String get exampleNativeInfoDialogManufacturerLabel;

  /// Label for the platform model inside the platform info dialog
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get exampleNativeInfoDialogModelLabel;

  /// Label for the battery level row inside the platform info dialog
  ///
  /// In en, this message translates to:
  /// **'Battery level'**
  String get exampleNativeInfoDialogBatteryLabel;

  /// Label for the button that dismisses the platform info dialog
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get exampleDialogCloseButton;

  /// Button label to execute isolate demo functions
  ///
  /// In en, this message translates to:
  /// **'Run isolate samples'**
  String get exampleRunIsolatesButton;

  /// Status text shown while isolate tasks are in progress
  ///
  /// In en, this message translates to:
  /// **'Running parallel tasks...'**
  String get exampleIsolateParallelPending;

  /// Displays the fibonacci result returned from an isolate
  ///
  /// In en, this message translates to:
  /// **'Fibonacci({input}) = {value}'**
  String exampleIsolateFibonacciLabel(int input, int value);

  /// Shows the doubled list and elapsed time of the isolate demo
  ///
  /// In en, this message translates to:
  /// **'Parallel doubled values: {values} (completed in {milliseconds} ms)'**
  String exampleIsolateParallelComplete(String values, int milliseconds);

  /// Title for the payment calculator screen
  ///
  /// In en, this message translates to:
  /// **'Payment calculator'**
  String get calculatorTitle;

  /// Heading for the payment summary card
  ///
  /// In en, this message translates to:
  /// **'Payment summary'**
  String get calculatorSummaryHeader;

  /// Label for the committed calculation result
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get calculatorResultLabel;

  /// Label for the subtotal amount
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get calculatorSubtotalLabel;

  /// Label for the tax amount row
  ///
  /// In en, this message translates to:
  /// **'Tax ({rate})'**
  String calculatorTaxLabel(String rate);

  /// Label for the tip amount row
  ///
  /// In en, this message translates to:
  /// **'Tip ({rate})'**
  String calculatorTipLabel(String rate);

  /// Label for the final total amount
  ///
  /// In en, this message translates to:
  /// **'Amount to collect'**
  String get calculatorTotalLabel;

  /// Caption for the tax preset chips
  ///
  /// In en, this message translates to:
  /// **'Tax presets'**
  String get calculatorTaxPresetsLabel;

  /// Label for opening the custom tax dialog
  ///
  /// In en, this message translates to:
  /// **'Custom tax'**
  String get calculatorCustomTaxLabel;

  /// Dialog title asking for a custom tax percentage
  ///
  /// In en, this message translates to:
  /// **'Custom tax'**
  String get calculatorCustomTaxDialogTitle;

  /// Label for the custom tax text field
  ///
  /// In en, this message translates to:
  /// **'Tax percentage'**
  String get calculatorCustomTaxFieldLabel;

  /// Action label for clearing the configured tax
  ///
  /// In en, this message translates to:
  /// **'Reset tax'**
  String get calculatorResetTax;

  /// Caption for the tip preset chips
  ///
  /// In en, this message translates to:
  /// **'Tip presets'**
  String get calculatorTipRateLabel;

  /// Label for opening the custom tip dialog
  ///
  /// In en, this message translates to:
  /// **'Custom tip'**
  String get calculatorCustomTipLabel;

  /// Action label for clearing the selected tip
  ///
  /// In en, this message translates to:
  /// **'Clear tip'**
  String get calculatorResetTip;

  /// Dialog title asking for a custom tip percentage
  ///
  /// In en, this message translates to:
  /// **'Custom tip'**
  String get calculatorCustomTipDialogTitle;

  /// Label for the text field requesting a custom tip
  ///
  /// In en, this message translates to:
  /// **'Tip percentage'**
  String get calculatorCustomTipFieldLabel;

  /// Generic cancel button label
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get calculatorCancel;

  /// Label for applying a custom configuration
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get calculatorApply;

  /// Heading for the calculator keypad card
  ///
  /// In en, this message translates to:
  /// **'Keypad'**
  String get calculatorKeypadHeader;

  /// Button label that clears the calculator state
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get calculatorClearLabel;

  /// Button label that removes the last character
  ///
  /// In en, this message translates to:
  /// **'Backspace'**
  String get calculatorBackspace;

  /// Button label that applies the percentage operation
  ///
  /// In en, this message translates to:
  /// **'Percent'**
  String get calculatorPercentCommand;

  /// Button label that toggles the sign of the current value
  ///
  /// In en, this message translates to:
  /// **'Toggle sign'**
  String get calculatorToggleSign;

  /// Button label that inserts a decimal separator
  ///
  /// In en, this message translates to:
  /// **'Decimal point'**
  String get calculatorDecimalPointLabel;

  /// Title displayed when the calculator encounters an error
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get calculatorErrorTitle;

  /// Error message shown when attempting to divide by zero
  ///
  /// In en, this message translates to:
  /// **'Cannot divide by zero'**
  String get calculatorErrorDivisionByZero;

  /// Error message shown when an operation results in NaN or infinity
  ///
  /// In en, this message translates to:
  /// **'Result is not a valid number'**
  String get calculatorErrorInvalidResult;

  /// Error message shown when attempting to settle a payment with zero or negative amount
  ///
  /// In en, this message translates to:
  /// **'Total must be greater than zero'**
  String get calculatorErrorNonPositiveTotal;

  /// Label for the button finalising the calculation
  ///
  /// In en, this message translates to:
  /// **'Charge total'**
  String get calculatorEquals;

  /// Title for the payment breakdown screen
  ///
  /// In en, this message translates to:
  /// **'Payment summary'**
  String get calculatorPaymentTitle;

  /// Button label to return to the calculator
  ///
  /// In en, this message translates to:
  /// **'New calculation'**
  String get calculatorNewCalculation;

  /// Biometric prompt displayed before navigating to settings
  ///
  /// In en, this message translates to:
  /// **'Authenticate to open Settings'**
  String get settingsBiometricPrompt;

  /// Shown when biometric authentication fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t verify your identity.'**
  String get settingsBiometricFailed;

  /// Shown when biometrics are unavailable on the current platform (e.g. Flutter Web) and we still allow navigating to Settings
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication isn\'t available on web. Opening Settings anyway.'**
  String get settingsBiometricUnavailable;

  /// Tooltip for the action that opens the charts feature
  ///
  /// In en, this message translates to:
  /// **'Open charts'**
  String get openChartsTooltip;

  /// Tooltip for navigating to the GraphQL demo page
  ///
  /// In en, this message translates to:
  /// **'Explore GraphQL sample'**
  String get openGraphqlTooltip;

  /// Tooltip for navigating to the settings page
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettingsTooltip;

  /// Title for the settings screen
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsPageTitle;

  /// Dev-only button label to trigger a test exception for error handling
  ///
  /// In en, this message translates to:
  /// **'Throw Test Exception'**
  String get settingsThrowTestException;

  /// Heading for the account and authentication section
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountSectionTitle;

  /// Label showing the current authenticated user
  ///
  /// In en, this message translates to:
  /// **'Signed in as {name}'**
  String accountSignedInAs(String name);

  /// Label shown when the user has not authenticated
  ///
  /// In en, this message translates to:
  /// **'Not signed in.'**
  String get accountSignedOutLabel;

  /// Button label that navigates to the sign-in flow
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get accountSignInButton;

  /// Button label that opens the profile management page
  ///
  /// In en, this message translates to:
  /// **'Manage account'**
  String get accountManageButton;

  /// Label shown when the current user is anonymous
  ///
  /// In en, this message translates to:
  /// **'Using guest account'**
  String get accountGuestLabel;

  /// Helper text encouraging guest users to upgrade
  ///
  /// In en, this message translates to:
  /// **'You are signed in anonymously. Create an account to sync your data across devices.'**
  String get accountGuestDescription;

  /// Button label inviting anonymous users to upgrade
  ///
  /// In en, this message translates to:
  /// **'Create or link account'**
  String get accountUpgradeButton;

  /// Heading for the appearance/theme selection section
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeSectionTitle;

  /// Option label for matching the system theme
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get themeModeSystem;

  /// Option label for forcing light theme
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeModeLight;

  /// Option label for forcing dark theme
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeModeDark;

  /// Heading for the language selection section
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSectionTitle;

  /// Option label that follows the device language setting
  ///
  /// In en, this message translates to:
  /// **'Use device language'**
  String get languageSystemDefault;

  /// Language option for English
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Language option for Turkish
  ///
  /// In en, this message translates to:
  /// **'Türkçe'**
  String get languageTurkish;

  /// Language option for German
  ///
  /// In en, this message translates to:
  /// **'Deutsch'**
  String get languageGerman;

  /// Language option for French
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// Language option for Spanish
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// Language option for Arabic
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// Heading for the section that displays application metadata
  ///
  /// In en, this message translates to:
  /// **'App info'**
  String get appInfoSectionTitle;

  /// Heading for the developer-only section that surfaces remote config health
  ///
  /// In en, this message translates to:
  /// **'Remote config'**
  String get settingsRemoteConfigSectionTitle;

  /// Status label shown before any remote config fetch completes
  ///
  /// In en, this message translates to:
  /// **'Waiting for first fetch'**
  String get settingsRemoteConfigStatusIdle;

  /// Status label shown while remote config values are being fetched
  ///
  /// In en, this message translates to:
  /// **'Loading latest values...'**
  String get settingsRemoteConfigStatusLoading;

  /// Status label shown after values load successfully
  ///
  /// In en, this message translates to:
  /// **'Latest values loaded'**
  String get settingsRemoteConfigStatusLoaded;

  /// Status label shown when remote config fetch fails
  ///
  /// In en, this message translates to:
  /// **'Failed to load remote config'**
  String get settingsRemoteConfigStatusError;

  /// Label that prefixes the most recent remote config error message
  ///
  /// In en, this message translates to:
  /// **'Last error'**
  String get settingsRemoteConfigErrorLabel;

  /// Message shown when the awesome feature flag is enabled
  ///
  /// In en, this message translates to:
  /// **'Awesome feature is enabled'**
  String get remoteConfigAwesomeFeatureEnabled;

  /// Label that displays the current awesome feature flag value
  ///
  /// In en, this message translates to:
  /// **'Awesome feature flag'**
  String get settingsRemoteConfigFlagLabel;

  /// Text shown when a boolean flag is enabled
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get settingsRemoteConfigFlagEnabled;

  /// Text shown when a boolean flag is disabled
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get settingsRemoteConfigFlagDisabled;

  /// Label that displays the current remote config test value
  ///
  /// In en, this message translates to:
  /// **'Test value'**
  String get settingsRemoteConfigTestValueLabel;

  /// Placeholder shown when the test value string is empty
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get settingsRemoteConfigTestValueEmpty;

  /// Button label that retries the remote config fetch
  ///
  /// In en, this message translates to:
  /// **'Retry fetch'**
  String get settingsRemoteConfigRetryButton;

  /// Button label that clears the locally cached Remote Config values
  ///
  /// In en, this message translates to:
  /// **'Clear config cache'**
  String get settingsRemoteConfigClearCacheButton;

  /// Heading for the developer-only sync diagnostics section
  ///
  /// In en, this message translates to:
  /// **'Sync diagnostics'**
  String get settingsSyncDiagnosticsTitle;

  /// Placeholder copy when no sync cycle summary exists
  ///
  /// In en, this message translates to:
  /// **'No sync runs recorded yet.'**
  String get settingsSyncDiagnosticsEmpty;

  /// Label showing the last sync timestamp
  ///
  /// In en, this message translates to:
  /// **'Last run: {timestamp}'**
  String settingsSyncLastRunLabel(String timestamp);

  /// Label showing operations processed/failed during last sync
  ///
  /// In en, this message translates to:
  /// **'Ops: {processed} processed, {failed} failed'**
  String settingsSyncOperationsLabel(int processed, int failed);

  /// Label showing pending operations count at the start of last sync
  ///
  /// In en, this message translates to:
  /// **'Pending at start: {count}'**
  String settingsSyncPendingLabel(int count);

  /// Label showing how many queued operations were pruned after sync
  ///
  /// In en, this message translates to:
  /// **'Pruned: {count}'**
  String settingsSyncPrunedLabel(int count);

  /// Label showing last sync duration in milliseconds
  ///
  /// In en, this message translates to:
  /// **'Duration: {ms}ms'**
  String settingsSyncDurationLabel(int ms);

  /// Heading for the sync history list in diagnostics
  ///
  /// In en, this message translates to:
  /// **'Recent sync runs'**
  String get settingsSyncHistoryTitle;

  /// Heading for the developer-only section that clears the GraphQL demo cache
  ///
  /// In en, this message translates to:
  /// **'GraphQL cache'**
  String get settingsGraphqlCacheSectionTitle;

  /// Helper text describing what the GraphQL demo cache does
  ///
  /// In en, this message translates to:
  /// **'Clear the cached countries/continents used by the GraphQL demo. Fresh data will be fetched on next load.'**
  String get settingsGraphqlCacheDescription;

  /// Button label that clears the cached GraphQL demo data
  ///
  /// In en, this message translates to:
  /// **'Clear GraphQL cache'**
  String get settingsGraphqlCacheClearButton;

  /// Confirmation snackbar message displayed after clearing the GraphQL cache
  ///
  /// In en, this message translates to:
  /// **'GraphQL cache cleared'**
  String get settingsGraphqlCacheClearedMessage;

  /// Error snackbar message displayed if clearing the GraphQL cache fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t clear GraphQL cache'**
  String get settingsGraphqlCacheErrorMessage;

  /// Heading for the developer-only section that manages the profile cache
  ///
  /// In en, this message translates to:
  /// **'Profile cache'**
  String get settingsProfileCacheSectionTitle;

  /// Helper text describing what the profile cache does
  ///
  /// In en, this message translates to:
  /// **'Clear the locally cached profile snapshot used to render the profile screen offline.'**
  String get settingsProfileCacheDescription;

  /// Button label that clears the cached profile snapshot
  ///
  /// In en, this message translates to:
  /// **'Clear profile cache'**
  String get settingsProfileCacheClearButton;

  /// Confirmation snackbar message displayed after clearing the profile cache
  ///
  /// In en, this message translates to:
  /// **'Profile cache cleared'**
  String get settingsProfileCacheClearedMessage;

  /// Error snackbar message displayed if clearing the profile cache fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t clear profile cache'**
  String get settingsProfileCacheErrorMessage;

  /// Diagnostics line showing when data was last synced; date and time are preformatted for the locale
  ///
  /// In en, this message translates to:
  /// **'Last synced: {formattedDate} {formattedTime}'**
  String settingsDiagnosticsLastSyncedAt(
    String formattedDate,
    String formattedTime,
  );

  /// Diagnostics line for approximate local cache size in kilobytes
  ///
  /// In en, this message translates to:
  /// **'Cache size: {kilobytes} KB'**
  String settingsDiagnosticsCacheSizeKb(int kilobytes);

  /// Diagnostics line naming the configuration data source
  ///
  /// In en, this message translates to:
  /// **'Source: {name}'**
  String settingsDiagnosticsDataSource(String name);

  /// Short snackbar message shown while the app is automatically retrying a network request
  ///
  /// In en, this message translates to:
  /// **'Retrying…'**
  String get networkRetryingSnackBarMessage;

  /// Label shown before the application version string
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get appInfoVersionLabel;

  /// Label shown before the build number string
  ///
  /// In en, this message translates to:
  /// **'Build number'**
  String get appInfoBuildNumberLabel;

  /// Status text shown while the app info is loading
  ///
  /// In en, this message translates to:
  /// **'Loading app info...'**
  String get appInfoLoadingLabel;

  /// Error message shown when app info fails to load
  ///
  /// In en, this message translates to:
  /// **'Failed to load app info.'**
  String get appInfoLoadErrorLabel;

  /// Button label to retry loading the app info
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get appInfoRetryButtonLabel;

  /// Tooltip for navigating to the AI chat feature
  ///
  /// In en, this message translates to:
  /// **'Chat with AI'**
  String get openChatTooltip;

  /// Tooltip for navigating to the GenUI demo feature
  ///
  /// In en, this message translates to:
  /// **'GenUI Demo'**
  String get openGenuiDemoTooltip;

  /// Tooltip for navigating to the Google/Apple Maps sample page
  ///
  /// In en, this message translates to:
  /// **'Open Google/Apple Maps demo'**
  String get openGoogleMapsTooltip;

  /// Tooltip for navigating to the Whiteboard feature
  ///
  /// In en, this message translates to:
  /// **'Open Whiteboard'**
  String get openWhiteboardTooltip;

  /// Tooltip for navigating to the Markdown Editor feature
  ///
  /// In en, this message translates to:
  /// **'Open Markdown Editor'**
  String get openMarkdownEditorTooltip;

  /// Tooltip for navigating to the Todo List feature
  ///
  /// In en, this message translates to:
  /// **'Open Todo List'**
  String get openTodoTooltip;

  /// Tooltip for navigating to the WalletConnect Auth feature
  ///
  /// In en, this message translates to:
  /// **'Connect Wallet'**
  String get openWalletconnectAuthTooltip;

  /// Title for the AI chat page
  ///
  /// In en, this message translates to:
  /// **'AI Chat'**
  String get chatPageTitle;

  /// Chip label when chat completions use the Supabase Edge proxy
  ///
  /// In en, this message translates to:
  /// **'Supabase'**
  String get chatTransportSupabase;

  /// Chip label when chat calls Hugging Face from the app (direct)
  ///
  /// In en, this message translates to:
  /// **'Direct'**
  String get chatTransportDirect;

  /// Screen reader and tooltip for the chat transport chip when using the Edge proxy
  ///
  /// In en, this message translates to:
  /// **'Supabase. Chat replies use the Supabase Edge proxy; Hugging Face runs on the server.'**
  String get chatTransportSupabaseSemanticsLabel;

  /// Screen reader and tooltip for the chat transport chip when using direct Hugging Face
  ///
  /// In en, this message translates to:
  /// **'Direct. This app calls Hugging Face directly for chat replies.'**
  String get chatTransportDirectSemanticsLabel;

  /// Chip label when chat completions use the FastAPI Cloud orchestration demo
  ///
  /// In en, this message translates to:
  /// **'Orchestration'**
  String get chatTransportRenderOrchestration;

  /// Screen reader and tooltip for the FastAPI Cloud orchestration transport chip
  ///
  /// In en, this message translates to:
  /// **'Orchestration. Chat replies use your FastAPI Cloud service, which routes to Hugging Face.'**
  String get chatTransportRenderOrchestrationSemanticsLabel;

  /// Chip label shown when orchestration is hosted on FastAPI Cloud
  ///
  /// In en, this message translates to:
  /// **'FastAPI Cloud'**
  String get chatFastApiCloudBadgeLabel;

  /// Screen reader and tooltip for the FastAPI Cloud hosting badge
  ///
  /// In en, this message translates to:
  /// **'FastAPI Cloud. Orchestration is running on FastAPI Cloud.'**
  String get chatFastApiCloudBadgeSemanticsLabel;

  /// Chat model picker entry that lets the server choose mini vs full model
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get chatModelAuto;

  /// Shown when CHAT_RENDER_DEMO_STRICT prevents falling back to Supabase/direct
  ///
  /// In en, this message translates to:
  /// **'FastAPI Cloud demo strict mode is on; fallthrough is disabled.'**
  String get chatRenderStrictMode;

  /// User-visible copy when caller auth must be refreshed for the orchestration path
  ///
  /// In en, this message translates to:
  /// **'Sign in again to continue using the FastAPI Cloud chat demo.'**
  String get chatAuthRefreshRequired;

  /// Shown when the signed-in session no longer supports the orchestration demo path
  ///
  /// In en, this message translates to:
  /// **'Your session ended. Start a new chat after signing in.'**
  String get chatSessionEnded;

  /// Hint when a different Firebase user is required before sending
  ///
  /// In en, this message translates to:
  /// **'Switch account to refresh credentials for the FastAPI Cloud chat demo.'**
  String get chatSwitchAccount;

  /// Shown when the HF read token is unavailable for the Render path
  ///
  /// In en, this message translates to:
  /// **'Hugging Face token is missing. Check your connection and try again.'**
  String get chatTokenMissing;

  /// Optional tooltip explaining orchestration when Auto is selected
  ///
  /// In en, this message translates to:
  /// **'Uses server-side routing between models when Auto is selected.'**
  String get chatOrchestrationTooltip;

  /// Chip label when the device has no network route (chat transport chip hidden)
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get chatOfflineBadgeLabel;

  /// Screen reader and tooltip text for the chat offline connectivity chip
  ///
  /// In en, this message translates to:
  /// **'Offline. Messages will sync when you\'re back online.'**
  String get chatOfflineBadgeSemanticsLabel;

  /// Placeholder text shown in the chat input field
  ///
  /// In en, this message translates to:
  /// **'Ask the assistant anything...'**
  String get chatInputHint;

  /// Placeholder text shown in search input fields
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get searchHint;

  /// Label for retry button in error views
  ///
  /// In en, this message translates to:
  /// **'TRY AGAIN'**
  String get retryButtonLabel;

  /// Shown when a deferred feature fails to load
  ///
  /// In en, this message translates to:
  /// **'Unable to load this feature. Please try again.'**
  String get featureLoadError;

  /// Tooltip and accessibility label for the button that sends a chat message
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get chatSendButton;

  /// Empty-state message displayed before any chat messages exist
  ///
  /// In en, this message translates to:
  /// **'Start the conversation by sending a message.'**
  String get chatEmptyState;

  /// Label shown before the chat model dropdown
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get chatModelLabel;

  /// Display name for the GPT-OSS-20B chat model
  ///
  /// In en, this message translates to:
  /// **'GPT-OSS-20B'**
  String get chatModelGptOss20b;

  /// Display name for the GPT-OSS-120B chat model
  ///
  /// In en, this message translates to:
  /// **'GPT-OSS-120B'**
  String get chatModelGptOss120b;

  /// Tooltip for the action that opens the chat history
  ///
  /// In en, this message translates to:
  /// **'Show history'**
  String get chatHistoryShowTooltip;

  /// Tooltip for the action that closes the chat history
  ///
  /// In en, this message translates to:
  /// **'Hide history'**
  String get chatHistoryHideTooltip;

  /// Heading for the chat history panel
  ///
  /// In en, this message translates to:
  /// **'Conversation history'**
  String get chatHistoryPanelTitle;

  /// Button label for creating a new chat conversation
  ///
  /// In en, this message translates to:
  /// **'Start new conversation'**
  String get chatHistoryStartNew;

  /// Button label for clearing all stored chat conversations
  ///
  /// In en, this message translates to:
  /// **'Delete history'**
  String get chatHistoryClearAll;

  /// Tooltip for removing a single conversation from history
  ///
  /// In en, this message translates to:
  /// **'Delete conversation'**
  String get chatHistoryDeleteConversation;

  /// Warning message shown before clearing all chat history
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete all stored conversations.'**
  String get chatHistoryClearAllWarning;

  /// Status label shown under a user message that has not been synchronized yet
  ///
  /// In en, this message translates to:
  /// **'Pending sync'**
  String get chatMessageStatusPending;

  /// Status label shown while a pending message is being synchronized
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get chatMessageStatusSyncing;

  /// Status label shown when offline to indicate the message will sync later
  ///
  /// In en, this message translates to:
  /// **'Offline — will send when connected'**
  String get chatMessageStatusOffline;

  /// Title for the registration form page
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get registerTitle;

  /// Label for the full name text field on the registration form
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get registerFullNameLabel;

  /// Placeholder example shown in the full name field
  ///
  /// In en, this message translates to:
  /// **'Jane Doe'**
  String get registerFullNameHint;

  /// Label for the email text field on the registration form
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get registerEmailLabel;

  /// Placeholder example shown in the email field
  ///
  /// In en, this message translates to:
  /// **'jane.doe@example.com'**
  String get registerEmailHint;

  /// Label for the phone number text field on the registration form
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get registerPhoneLabel;

  /// Placeholder example shown in the phone number field
  ///
  /// In en, this message translates to:
  /// **'5551234567'**
  String get registerPhoneHint;

  /// Title for the country selection sheet on the register page
  ///
  /// In en, this message translates to:
  /// **'Choose your country code'**
  String get registerCountryPickerTitle;

  /// Label for the password text field on the registration form
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get registerPasswordLabel;

  /// Placeholder example shown in the password field
  ///
  /// In en, this message translates to:
  /// **'Create password'**
  String get registerPasswordHint;

  /// Label for the confirm password text field on the registration form
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get registerConfirmPasswordLabel;

  /// Placeholder example shown in the confirm password field
  ///
  /// In en, this message translates to:
  /// **'Re-enter password'**
  String get registerConfirmPasswordHint;

  /// Label for the button that submits the registration form
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get registerSubmitButton;

  /// Title shown in the success dialog after registration
  ///
  /// In en, this message translates to:
  /// **'Registration complete'**
  String get registerDialogTitle;

  /// Success message shown after the registration form is submitted
  ///
  /// In en, this message translates to:
  /// **'Welcome aboard, {name}!'**
  String registerDialogMessage(String name);

  /// Label for the button that closes the registration success dialog
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get registerDialogOk;

  /// Validation error shown when the full name field is empty
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get registerFullNameEmptyError;

  /// Validation error shown when the full name is shorter than two characters
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 characters'**
  String get registerFullNameTooShortError;

  /// Validation error shown when the email field is empty
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get registerEmailEmptyError;

  /// Validation error shown when the email field is not a valid address
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get registerEmailInvalidError;

  /// Validation error shown when the password field is empty
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get registerPasswordEmptyError;

  /// Validation error shown when the password is too short
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get registerPasswordTooShortError;

  /// Validation error shown when the password does not contain both letters and numbers
  ///
  /// In en, this message translates to:
  /// **'Use letters and numbers'**
  String get registerPasswordLettersAndNumbersError;

  /// Validation error shown when the password includes whitespace characters
  ///
  /// In en, this message translates to:
  /// **'Password can’t contain spaces'**
  String get registerPasswordWhitespaceError;

  /// Prefix text before the terms and conditions link in the checkbox label
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the '**
  String get registerTermsCheckboxPrefix;

  /// Suffix text shown after the terms and conditions link
  ///
  /// In en, this message translates to:
  /// **'.'**
  String get registerTermsCheckboxSuffix;

  /// Label for the link that opens the terms and conditions dialog
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get registerTermsLinkLabel;

  /// Validation error shown when the user has not accepted the terms
  ///
  /// In en, this message translates to:
  /// **'Please accept the terms to continue'**
  String get registerTermsError;

  /// Title for the dialog that displays the terms and conditions
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get registerTermsDialogTitle;

  /// Body text shown in the terms and conditions dialog
  ///
  /// In en, this message translates to:
  /// **'By creating an account, you agree to use this app responsibly, respect other users, and comply with all applicable laws. You consent to our privacy policy, acknowledge that service availability may change, and accept that your account may be suspended for misuse or violations of these terms.'**
  String get registerTermsDialogBody;

  /// Button label to accept the terms in the dialog
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get registerTermsAcceptButton;

  /// Button label to dismiss the terms dialog without accepting
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get registerTermsRejectButton;

  /// Instructional text shown above the terms controls
  ///
  /// In en, this message translates to:
  /// **'Please review and accept the terms before continuing.'**
  String get registerTermsPrompt;

  /// Button label that opens the terms and conditions sheet
  ///
  /// In en, this message translates to:
  /// **'Read terms & conditions'**
  String get registerTermsButtonLabel;

  /// Title for the terms and conditions sheet
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get registerTermsSheetTitle;

  /// Body copy shown inside the terms sheet
  ///
  /// In en, this message translates to:
  /// **'These terms outline the acceptable use of this demo application. By continuing, you agree to handle your account responsibly, protect your credentials, and comply with any applicable laws. The content provided is illustrative only and may change without notice. If you do not agree to these terms, please discontinue the registration process.'**
  String get registerTermsSheetBody;

  /// Button label inside the terms sheet to confirm the user has read the content
  ///
  /// In en, this message translates to:
  /// **'I have read the terms'**
  String get registerTermsDialogAcknowledge;

  /// Checkbox label for accepting the terms
  ///
  /// In en, this message translates to:
  /// **'I accept the Terms & Conditions'**
  String get registerTermsCheckboxLabel;

  /// Helper text shown when the checkbox is disabled because the terms haven’t been viewed
  ///
  /// In en, this message translates to:
  /// **'Read the terms before accepting them.'**
  String get registerTermsCheckboxDisabledHint;

  /// Error shown when the form is submitted without accepting the terms
  ///
  /// In en, this message translates to:
  /// **'You must accept the terms to continue.'**
  String get registerTermsNotAcceptedError;

  /// Validation error shown when the confirm password field is empty
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get registerConfirmPasswordEmptyError;

  /// Validation error shown when the password and confirmation do not match
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get registerConfirmPasswordMismatchError;

  /// Validation error shown when the phone number field is empty
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get registerPhoneEmptyError;

  /// Validation error shown when the phone number is outside the accepted digit range
  ///
  /// In en, this message translates to:
  /// **'Enter 6-15 digits'**
  String get registerPhoneInvalidError;

  /// Title for the account profile management page
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profilePageTitle;

  /// Button label for anonymous sign-in
  ///
  /// In en, this message translates to:
  /// **'Continue as guest'**
  String get anonymousSignInButton;

  /// Helper text explaining anonymous sign-in
  ///
  /// In en, this message translates to:
  /// **'You can explore the app without creating an account. You can upgrade later from Settings.'**
  String get anonymousSignInDescription;

  /// Snackbar message shown if anonymous sign-in fails
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start guest session. Please try again.'**
  String get anonymousSignInFailed;

  /// Informational text for anonymous users upgrading
  ///
  /// In en, this message translates to:
  /// **'You\'re currently using a guest session. Sign in to keep your data across installs and devices.'**
  String get anonymousUpgradeHint;

  /// Error shown when the email is invalid
  ///
  /// In en, this message translates to:
  /// **'The email address appears to be malformed.'**
  String get authErrorInvalidEmail;

  /// Error when the Firebase user is disabled
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled. Contact support for help.'**
  String get authErrorUserDisabled;

  /// Error when the user does not exist
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find an account with those details.'**
  String get authErrorUserNotFound;

  /// Error when password is wrong
  ///
  /// In en, this message translates to:
  /// **'The password is incorrect. Check it and try again.'**
  String get authErrorWrongPassword;

  /// Error when email already in use
  ///
  /// In en, this message translates to:
  /// **'That email is already linked to another account.'**
  String get authErrorEmailInUse;

  /// Error when provider is not enabled
  ///
  /// In en, this message translates to:
  /// **'This sign-in method is currently disabled. Please try a different option.'**
  String get authErrorOperationNotAllowed;

  /// Error for weak password
  ///
  /// In en, this message translates to:
  /// **'Choose a stronger password before continuing.'**
  String get authErrorWeakPassword;

  /// Error when recent login is required
  ///
  /// In en, this message translates to:
  /// **'Please sign in again to complete this action.'**
  String get authErrorRequiresRecentLogin;

  /// Error when credential already in use
  ///
  /// In en, this message translates to:
  /// **'Those credentials are already associated with another account.'**
  String get authErrorCredentialInUse;

  /// Error when credential invalid
  ///
  /// In en, this message translates to:
  /// **'The provided credentials are invalid or expired.'**
  String get authErrorInvalidCredential;

  /// Fallback error message for authentication
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t complete the request. Please try again.'**
  String get authErrorGeneric;

  /// Firebase auth error when network request fails
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get authErrorNetworkRequestFailed;

  /// Firebase auth rate limit error
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait before trying again.'**
  String get authErrorTooManyRequests;

  /// Warning displayed before deleting a specific conversation
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\"?'**
  String chatHistoryDeleteConversationWarning(String title);

  /// Generic cancel button label
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButtonLabel;

  /// Generic confirmation button label
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get okButtonLabel;

  /// Generic done button label
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneButtonLabel;

  /// Generic logout button label
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutButtonLabel;

  /// Generic send button label
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendButtonLabel;

  /// Short retry button label (not uppercase)
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryButtonShortLabel;

  /// Hint label for selecting a conversation
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get conversationHintLabel;

  /// Hint label for selecting an appointment
  ///
  /// In en, this message translates to:
  /// **'Select appointment'**
  String get selectAppointmentHintLabel;

  /// Generic label for camera
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get cameraLabel;

  /// Generic label for microphone
  ///
  /// In en, this message translates to:
  /// **'Microphone'**
  String get microphoneLabel;

  /// Checkbox label indicating camera permission granted
  ///
  /// In en, this message translates to:
  /// **'Camera permission granted'**
  String get cameraPermissionGrantedLabel;

  /// Checkbox label indicating microphone permission granted
  ///
  /// In en, this message translates to:
  /// **'Microphone permission granted'**
  String get microphonePermissionGrantedLabel;

  /// Button label for creating a session
  ///
  /// In en, this message translates to:
  /// **'Create session'**
  String get createSessionButtonLabel;

  /// Button label for joining a session
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get joinButtonLabel;

  /// Generic approve button label
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approveButtonLabel;

  /// Generic book button label
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get bookButtonLabel;

  /// Status label indicating something is already booked
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get bookedLabel;

  /// Status label indicating something is cancelled
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelledLabel;

  /// Hint text for message composer
  ///
  /// In en, this message translates to:
  /// **'Type a message…'**
  String get typeMessageHint;

  /// Title for the online therapy demo controls page
  ///
  /// In en, this message translates to:
  /// **'Demo controls'**
  String get onlineTherapyDemoControlsTitle;

  /// Intro text on the online therapy demo controls page
  ///
  /// In en, this message translates to:
  /// **'Failure injection (demo-friendly). Changes affect the fake API behavior.'**
  String get onlineTherapyDemoControlsIntro;

  /// Dropdown item label prefix for network mode
  ///
  /// In en, this message translates to:
  /// **'Mode: {mode}'**
  String onlineTherapyDemoControlsModeLabel(String mode);

  /// Explanation for normal network mode in the online therapy demo
  ///
  /// In en, this message translates to:
  /// **'Baseline success.'**
  String get onlineTherapyDemoControlsExplainNormal;

  /// Explanation for slow network mode in the online therapy demo
  ///
  /// In en, this message translates to:
  /// **'Adds delay so loading states are visible.'**
  String get onlineTherapyDemoControlsExplainSlow;

  /// Explanation for offline network mode in the online therapy demo
  ///
  /// In en, this message translates to:
  /// **'Throws Offline errors for failure UX.'**
  String get onlineTherapyDemoControlsExplainOffline;

  /// Explanation for message failure mode in the online therapy demo
  ///
  /// In en, this message translates to:
  /// **'First message send fails (failed), retry succeeds (sent).'**
  String get onlineTherapyDemoControlsExplainMessageFailure;

  /// Explanation for call failure mode in the online therapy demo
  ///
  /// In en, this message translates to:
  /// **'Video join fails and shows fallback state.'**
  String get onlineTherapyDemoControlsExplainCallFailure;

  /// Title shown in online therapy demo when user is logged out
  ///
  /// In en, this message translates to:
  /// **'You are logged out.'**
  String get onlineTherapyDemoLoggedOutTitle;

  /// Prompt shown in online therapy demo when user is logged out
  ///
  /// In en, this message translates to:
  /// **'Go back to the landing screen to sign in.'**
  String get onlineTherapyDemoLoggedOutMessage;

  /// Button label to navigate back to the online therapy demo landing page
  ///
  /// In en, this message translates to:
  /// **'Go to landing'**
  String get onlineTherapyDemoGoToLandingButton;

  /// Page title for the online therapy demo client hub
  ///
  /// In en, this message translates to:
  /// **'Client — Therapy demo'**
  String get onlineTherapyDemoClientHubTitle;

  /// Page title for the online therapy demo therapist hub
  ///
  /// In en, this message translates to:
  /// **'Therapist — Therapy demo'**
  String get onlineTherapyDemoTherapistHubTitle;

  /// Page title for the online therapy demo admin hub
  ///
  /// In en, this message translates to:
  /// **'Admin — Therapy demo'**
  String get onlineTherapyDemoAdminHubTitle;

  /// Navigation label for therapists list in online therapy demo
  ///
  /// In en, this message translates to:
  /// **'Therapists'**
  String get onlineTherapyDemoNavTherapists;

  /// Navigation label for appointments list in online therapy demo client flow
  ///
  /// In en, this message translates to:
  /// **'My appointments'**
  String get onlineTherapyDemoNavMyAppointments;

  /// Navigation label for appointments in online therapy demo therapist flow
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get onlineTherapyDemoNavAppointments;

  /// Navigation label for messaging in online therapy demo
  ///
  /// In en, this message translates to:
  /// **'Messaging'**
  String get onlineTherapyDemoNavMessaging;

  /// Navigation label for call in online therapy demo
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get onlineTherapyDemoNavCall;

  /// Navigation label for controls in online therapy demo
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get onlineTherapyDemoNavControls;

  /// Navigation label for the controls entry on the online therapy demo landing page
  ///
  /// In en, this message translates to:
  /// **'Controls (network/failure injection)'**
  String get onlineTherapyDemoControlsNavTitle;

  /// Navigation label for therapist verification in online therapy demo admin flow
  ///
  /// In en, this message translates to:
  /// **'Therapist verification'**
  String get onlineTherapyDemoNavTherapistVerification;

  /// Navigation label for audit feed in online therapy demo admin flow
  ///
  /// In en, this message translates to:
  /// **'Audit feed'**
  String get onlineTherapyDemoNavAuditFeed;

  /// Generic delete button label
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButtonLabel;

  /// Message shown when no stored chat history is available
  ///
  /// In en, this message translates to:
  /// **'No past conversations yet.'**
  String get chatHistoryEmpty;

  /// Generated title for a conversation in the history list
  ///
  /// In en, this message translates to:
  /// **'Conversation {index}'**
  String chatHistoryConversationTitle(int index);

  /// Indicates when a conversation in the history was last updated
  ///
  /// In en, this message translates to:
  /// **'Updated {timestamp}'**
  String chatHistoryUpdatedAt(String timestamp);

  /// Title for the cryptocurrency chart page
  ///
  /// In en, this message translates to:
  /// **'Bitcoin Price (USD)'**
  String get chartPageTitle;

  /// Description text explaining what data the chart represents
  ///
  /// In en, this message translates to:
  /// **'Closing price over the past 7 days (powered by CoinGecko)'**
  String get chartPageDescription;

  /// Error message shown when fetching chart data fails
  ///
  /// In en, this message translates to:
  /// **'Unable to load chart data.'**
  String get chartPageError;

  /// Message displayed when there is no chart data to show
  ///
  /// In en, this message translates to:
  /// **'No chart data available yet.'**
  String get chartPageEmpty;

  /// Toggle label for enabling pinch-to-zoom on the chart
  ///
  /// In en, this message translates to:
  /// **'Enable pinch zoom'**
  String get chartZoomToggleLabel;

  /// Chart data source badge when data is from local cache
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get chartDataSourceCache;

  /// Chart data source badge when data is from Supabase Edge Function
  ///
  /// In en, this message translates to:
  /// **'Supabase (Edge)'**
  String get chartDataSourceSupabaseEdge;

  /// Chart data source badge when data is from Supabase table fallback
  ///
  /// In en, this message translates to:
  /// **'Supabase (Tables)'**
  String get chartDataSourceSupabaseTables;

  /// Chart data source badge when data is from Firebase Cloud Function
  ///
  /// In en, this message translates to:
  /// **'Firebase (Cloud)'**
  String get chartDataSourceFirebaseCloud;

  /// Chart data source badge when data is from Firebase Firestore fallback
  ///
  /// In en, this message translates to:
  /// **'Firebase (Firestore)'**
  String get chartDataSourceFirebaseFirestore;

  /// Chart data source badge when data is from direct remote API
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get chartDataSourceRemote;

  /// App bar title for the GraphQL demo page
  ///
  /// In en, this message translates to:
  /// **'GraphQL Countries'**
  String get graphqlSampleTitle;

  /// Label shown above the continent filter control
  ///
  /// In en, this message translates to:
  /// **'Filter by continent'**
  String get graphqlSampleFilterLabel;

  /// Dropdown option that clears the continent filter
  ///
  /// In en, this message translates to:
  /// **'All continents'**
  String get graphqlSampleAllContinents;

  /// Headline shown when the GraphQL request fails
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get graphqlSampleErrorTitle;

  /// Fallback error text used when no specific message is available
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load countries right now.'**
  String get graphqlSampleGenericError;

  /// Button label for retrying the GraphQL request
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get graphqlSampleRetryButton;

  /// Message shown when the query returns zero countries
  ///
  /// In en, this message translates to:
  /// **'No countries matched the selected filters.'**
  String get graphqlSampleEmpty;

  /// Label used before the capital city name
  ///
  /// In en, this message translates to:
  /// **'Capital'**
  String get graphqlSampleCapitalLabel;

  /// Label used before the currency code
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get graphqlSampleCurrencyLabel;

  /// Shown when the GraphQL call fails due to connectivity
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your connection and try again.'**
  String get graphqlSampleNetworkError;

  /// Shown when the GraphQL endpoint rejects the query
  ///
  /// In en, this message translates to:
  /// **'The request was rejected. Try a different filter.'**
  String get graphqlSampleInvalidRequestError;

  /// Shown when the GraphQL endpoint returns a server error
  ///
  /// In en, this message translates to:
  /// **'The service is unavailable right now. Please try again later.'**
  String get graphqlSampleServerError;

  /// Shown when the GraphQL response is malformed or missing data
  ///
  /// In en, this message translates to:
  /// **'We received an unexpected response. Please try again.'**
  String get graphqlSampleDataError;

  /// Badge label when GraphQL data is from local cache
  ///
  /// In en, this message translates to:
  /// **'Cache'**
  String get graphqlSampleDataSourceCache;

  /// Badge label when GraphQL data is returned by Supabase Edge Function
  ///
  /// In en, this message translates to:
  /// **'Supabase (Edge)'**
  String get graphqlSampleDataSourceSupabaseEdge;

  /// Badge label when GraphQL data is read from Supabase tables
  ///
  /// In en, this message translates to:
  /// **'Supabase (Tables)'**
  String get graphqlSampleDataSourceSupabaseTables;

  /// Badge label when GraphQL data is from remote server
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get graphqlSampleDataSourceRemote;

  /// Button label that navigates to the WebSocket demo page
  ///
  /// In en, this message translates to:
  /// **'Open WebSocket demo'**
  String get exampleWebsocketButton;

  /// Button label that navigates to the Event Bus pattern demo page
  ///
  /// In en, this message translates to:
  /// **'Open Event Bus demo'**
  String get exampleEventBusDemoButton;

  /// Button label that navigates to the native platform showcase demo
  ///
  /// In en, this message translates to:
  /// **'Open Native Platform showcase'**
  String get exampleNativePlatformShowcaseButton;

  /// Title for the native platform showcase demo page
  ///
  /// In en, this message translates to:
  /// **'Native platform showcase'**
  String get nativePlatformShowcaseTitle;

  /// Intro paragraph on the native platform showcase page
  ///
  /// In en, this message translates to:
  /// **'Flutter runs on many platforms. This page calls Swift, Kotlin, and C/C++ from Dart so you can see how non-Dart code fits behind repositories and channels.'**
  String get nativePlatformShowcaseIntro;

  /// Section title for live Swift, Kotlin, and C/C++ calls
  ///
  /// In en, this message translates to:
  /// **'Live native interop'**
  String get nativePlatformShowcaseInteropTitle;

  /// Section subtitle explaining live interop demos
  ///
  /// In en, this message translates to:
  /// **'Each row is a real call from Dart into host or native code on this device.'**
  String get nativePlatformShowcaseInteropSubtitle;

  /// Label for Swift interop demo row
  ///
  /// In en, this message translates to:
  /// **'Dart → Swift (MethodChannel)'**
  String get nativePlatformShowcaseInteropSwiftLabel;

  /// Label for Kotlin interop demo row
  ///
  /// In en, this message translates to:
  /// **'Dart → Kotlin (MethodChannel)'**
  String get nativePlatformShowcaseInteropKotlinLabel;

  /// Label for C/C++ FFI demo row
  ///
  /// In en, this message translates to:
  /// **'Dart → C/C++ (FFI)'**
  String get nativePlatformShowcaseInteropCppLabel;

  /// Status label when a native interop call succeeds
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get nativePlatformShowcaseInteropStatusSuccess;

  /// Status label when a native interop bridge is not supported on the current platform
  ///
  /// In en, this message translates to:
  /// **'Unavailable on this platform'**
  String get nativePlatformShowcaseInteropStatusUnavailable;

  /// Status label when a native interop call throws or returns an error
  ///
  /// In en, this message translates to:
  /// **'Call failed'**
  String get nativePlatformShowcaseInteropStatusFailed;

  /// Label for detected runtime platform in summary card
  ///
  /// In en, this message translates to:
  /// **'Runtime platform'**
  String get nativePlatformShowcaseRuntimePlatformLabel;

  /// Label for adaptive UI family in summary card
  ///
  /// In en, this message translates to:
  /// **'UI family'**
  String get nativePlatformShowcaseUiFamilyLabel;

  /// Cupertino UI family label
  ///
  /// In en, this message translates to:
  /// **'Cupertino'**
  String get nativePlatformShowcaseUiCupertino;

  /// Material UI family label
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get nativePlatformShowcaseUiMaterial;

  /// Android platform label in native platform showcase
  ///
  /// In en, this message translates to:
  /// **'Android'**
  String get nativePlatformShowcasePlatformAndroid;

  /// iOS platform label in native platform showcase
  ///
  /// In en, this message translates to:
  /// **'iOS'**
  String get nativePlatformShowcasePlatformIos;

  /// macOS platform label in native platform showcase
  ///
  /// In en, this message translates to:
  /// **'macOS'**
  String get nativePlatformShowcasePlatformMacos;

  /// Windows platform label in native platform showcase
  ///
  /// In en, this message translates to:
  /// **'Windows'**
  String get nativePlatformShowcasePlatformWindows;

  /// Linux platform label in native platform showcase
  ///
  /// In en, this message translates to:
  /// **'Linux'**
  String get nativePlatformShowcasePlatformLinux;

  /// Web platform label in native platform showcase
  ///
  /// In en, this message translates to:
  /// **'Web'**
  String get nativePlatformShowcasePlatformWeb;

  /// Title for native view embedding capability card
  ///
  /// In en, this message translates to:
  /// **'Native view embedding'**
  String get nativePlatformShowcaseCapabilityNativeViewEmbeddingTitle;

  /// Summary for native view embedding capability card
  ///
  /// In en, this message translates to:
  /// **'Embed native UI surfaces inside Flutter layouts when widgets are not enough.'**
  String get nativePlatformShowcaseCapabilityNativeViewEmbeddingSummary;

  /// Title for platform packaging capability card
  ///
  /// In en, this message translates to:
  /// **'Platform packaging'**
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerTitle;

  /// Summary for platform packaging capability card
  ///
  /// In en, this message translates to:
  /// **'Ship and update platform packages alongside the Flutter bundle.'**
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerSummary;

  /// Title for native code interop capability card
  ///
  /// In en, this message translates to:
  /// **'Native code interop'**
  String get nativePlatformShowcaseCapabilityNativeCodeInteropTitle;

  /// Summary for native code interop capability card
  ///
  /// In en, this message translates to:
  /// **'Call platform languages behind repositories and platform channels.'**
  String get nativePlatformShowcaseCapabilityNativeCodeInteropSummary;

  /// Title for low-level graphics capability card
  ///
  /// In en, this message translates to:
  /// **'Low-level graphics'**
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsTitle;

  /// Summary for low-level graphics capability card
  ///
  /// In en, this message translates to:
  /// **'Reach GPU-backed APIs when Flutter\'s canvas layer needs a boost.'**
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsSummary;

  /// Title for adaptive gestures capability card
  ///
  /// In en, this message translates to:
  /// **'Adaptive gestures'**
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesTitle;

  /// Summary for adaptive gestures capability card
  ///
  /// In en, this message translates to:
  /// **'Tune motion, haptics, and navigation to each platform\'s expectations.'**
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesSummary;

  /// Title for native platform showcase lesson 1
  ///
  /// In en, this message translates to:
  /// **'Compose, don\'t replace'**
  String get nativePlatformShowcaseLesson1Title;

  /// Body for native platform showcase lesson 1
  ///
  /// In en, this message translates to:
  /// **'Flutter can integrate with native platform views instead of replacing them.'**
  String get nativePlatformShowcaseLesson1Body;

  /// Title for native platform showcase lesson 2
  ///
  /// In en, this message translates to:
  /// **'Decouple design systems'**
  String get nativePlatformShowcaseLesson2Title;

  /// Body for native platform showcase lesson 2
  ///
  /// In en, this message translates to:
  /// **'Design systems should be decoupled from core app logic.'**
  String get nativePlatformShowcaseLesson2Body;

  /// Title for native platform showcase lesson 3
  ///
  /// In en, this message translates to:
  /// **'Isolate platform behavior'**
  String get nativePlatformShowcaseLesson3Title;

  /// Body for native platform showcase lesson 3
  ///
  /// In en, this message translates to:
  /// **'Platform-specific behaviour should be isolated, not scattered across widgets.'**
  String get nativePlatformShowcaseLesson3Body;

  /// Title for native platform showcase lesson 4
  ///
  /// In en, this message translates to:
  /// **'Abstract native interop'**
  String get nativePlatformShowcaseLesson4Title;

  /// Body for native platform showcase lesson 4
  ///
  /// In en, this message translates to:
  /// **'Native interop should sit behind abstractions so the app remains testable.'**
  String get nativePlatformShowcaseLesson4Body;

  /// Error message when showcase repository load fails
  ///
  /// In en, this message translates to:
  /// **'Could not load platform showcase data.'**
  String get nativePlatformShowcaseLoadError;

  /// Retry button on native platform showcase error state
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get nativePlatformShowcaseRetry;

  /// Title for the EventChannel telemetry demo section
  ///
  /// In en, this message translates to:
  /// **'Native telemetry stream'**
  String get nativePlatformShowcaseTelemetryTitle;

  /// Subtitle explaining the telemetry EventChannel demo
  ///
  /// In en, this message translates to:
  /// **'High-frequency native samples are aggregated off the main thread and delivered as bounded EventChannel events.'**
  String get nativePlatformShowcaseTelemetrySubtitle;

  /// Shown before the first telemetry snapshot arrives
  ///
  /// In en, this message translates to:
  /// **'Waiting for native telemetry…'**
  String get nativePlatformShowcaseTelemetryWaiting;

  /// Shown when EventChannel telemetry is not supported
  ///
  /// In en, this message translates to:
  /// **'Native telemetry stream unavailable on this platform.'**
  String get nativePlatformShowcaseTelemetryUnavailable;

  /// Fallback error when telemetry stream fails without a message
  ///
  /// In en, this message translates to:
  /// **'Native telemetry stream failed.'**
  String get nativePlatformShowcaseTelemetryFailed;

  /// Label for native source sample rate
  ///
  /// In en, this message translates to:
  /// **'Source rate'**
  String get nativePlatformShowcaseTelemetrySourceRateLabel;

  /// Label for Flutter delivery rate
  ///
  /// In en, this message translates to:
  /// **'Delivered rate'**
  String get nativePlatformShowcaseTelemetryDeliveredRateLabel;

  /// Label for aggregated sample count
  ///
  /// In en, this message translates to:
  /// **'Samples per event'**
  String get nativePlatformShowcaseTelemetrySampleCountLabel;

  /// Label for filtered/dropped sample count
  ///
  /// In en, this message translates to:
  /// **'Dropped samples'**
  String get nativePlatformShowcaseTelemetryDroppedCountLabel;

  /// Label for latest aggregate average value
  ///
  /// In en, this message translates to:
  /// **'Latest average'**
  String get nativePlatformShowcaseTelemetryAverageValueLabel;

  /// Label for monotonic age of the displayed telemetry value
  ///
  /// In en, this message translates to:
  /// **'Value age'**
  String get nativePlatformShowcaseTelemetryValueAgeLabel;

  /// Label for monotonic age since Dart last heard from the host
  ///
  /// In en, this message translates to:
  /// **'Receipt age'**
  String get nativePlatformShowcaseTelemetryReceiptAgeLabel;

  /// Status when the displayed telemetry value exceeded its freshness deadline
  ///
  /// In en, this message translates to:
  /// **'Displayed value is stale'**
  String get nativePlatformShowcaseTelemetryValueStale;

  /// Status when the displayed telemetry value is within its freshness deadline
  ///
  /// In en, this message translates to:
  /// **'Displayed value is fresh'**
  String get nativePlatformShowcaseTelemetryValueFresh;

  /// Status when host liveness receipts are within the liveness deadline
  ///
  /// In en, this message translates to:
  /// **'Source is live'**
  String get nativePlatformShowcaseTelemetrySourceLive;

  /// Status when Dart has not heard from the host within the liveness deadline
  ///
  /// In en, this message translates to:
  /// **'Source receipt timed out'**
  String get nativePlatformShowcaseTelemetrySourceQuiet;

  /// Formats a monotonic age in milliseconds
  ///
  /// In en, this message translates to:
  /// **'{milliseconds} ms'**
  String nativePlatformShowcaseTelemetryAgeValue(int milliseconds);

  /// Formats a telemetry rate in hertz
  ///
  /// In en, this message translates to:
  /// **'{rate} Hz'**
  String nativePlatformShowcaseTelemetryRateValue(int rate);

  /// Title for the live PlatformView banner section
  ///
  /// In en, this message translates to:
  /// **'Native platform view'**
  String get nativePlatformShowcasePlatformViewTitle;

  /// Explains the live PlatformView demo
  ///
  /// In en, this message translates to:
  /// **'This banner is a real UiKitView or AndroidView hosted by custom Swift/Kotlin factories.'**
  String get nativePlatformShowcasePlatformViewBody;

  /// Placeholder when PlatformView is not supported
  ///
  /// In en, this message translates to:
  /// **'Native platform view embedding is available on iOS and Android devices.'**
  String get nativePlatformShowcasePlatformViewUnavailable;

  /// Title for haptic and share action controls
  ///
  /// In en, this message translates to:
  /// **'Native actions'**
  String get nativePlatformShowcaseActionsTitle;

  /// Subtitle for haptic and share actions
  ///
  /// In en, this message translates to:
  /// **'Call host MethodChannel commands for haptics and the system share sheet.'**
  String get nativePlatformShowcaseActionsSubtitle;

  /// Button that triggers native haptic feedback
  ///
  /// In en, this message translates to:
  /// **'Trigger haptic'**
  String get nativePlatformShowcaseHapticButton;

  /// Button that opens the system share sheet
  ///
  /// In en, this message translates to:
  /// **'Share demo text'**
  String get nativePlatformShowcaseShareButton;

  /// Frozen text payload shared via the native share sheet
  ///
  /// In en, this message translates to:
  /// **'Hello from Flutter native platform showcase'**
  String get nativePlatformShowcaseShareDemoText;

  /// Status label for a successful native action
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get nativePlatformShowcaseActionSuccess;

  /// Status label for a failed native action
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get nativePlatformShowcaseActionFailed;

  /// Status label when a native action is unavailable
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get nativePlatformShowcaseActionUnavailable;

  /// Fallback label for the last native action result
  ///
  /// In en, this message translates to:
  /// **'Last action'**
  String get nativePlatformShowcaseLastActionLabel;

  /// Title of the native security showcase section
  ///
  /// In en, this message translates to:
  /// **'Native security'**
  String get nativeSecurityShowcaseSectionTitle;

  /// Subtitle explaining the native security showcase section
  ///
  /// In en, this message translates to:
  /// **'Live crypto, secure storage, and attestation calls into Android Keystore / biometrics and iOS CryptoKit / Keychain / Secure Enclave. Only status, reason codes, and counts ever reach Dart.'**
  String get nativeSecurityShowcaseSectionSubtitle;

  /// Title of the native crypto card
  ///
  /// In en, this message translates to:
  /// **'Native crypto'**
  String get nativeSecurityCardCryptoTitle;

  /// Description of the native crypto card
  ///
  /// In en, this message translates to:
  /// **'P-256 keys use Secure Enclave or Android Keystore when available; AES-GCM key residency is shown per device.'**
  String get nativeSecurityCardCryptoDescription;

  /// Button label to run the P-256 sign/verify operation
  ///
  /// In en, this message translates to:
  /// **'Run P-256 sign/verify'**
  String get nativeSecurityRunP256Label;

  /// Button label to run the AES-GCM round trip operation
  ///
  /// In en, this message translates to:
  /// **'Run AES-GCM round trip'**
  String get nativeSecurityRunAesLabel;

  /// Title of the certificate pinning policy card
  ///
  /// In en, this message translates to:
  /// **'Certificate pinning policy'**
  String get nativeSecurityCardCertificateTitle;

  /// Description of the certificate pinning policy card
  ///
  /// In en, this message translates to:
  /// **'Summary of the app\'s configured TLS/SPKI pin policy. Pins themselves are never shown.'**
  String get nativeSecurityCardCertificateDescription;

  /// Label for the certificate pinning mode row
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get nativeSecurityCertificateModeLabel;

  /// Label for the certificate pin hash kind row
  ///
  /// In en, this message translates to:
  /// **'Pin hash kind'**
  String get nativeSecurityCertificatePinHashLabel;

  /// Label for the configured host count row
  ///
  /// In en, this message translates to:
  /// **'Configured hosts'**
  String get nativeSecurityCertificateHostCountLabel;

  /// Label for the configured pin count row
  ///
  /// In en, this message translates to:
  /// **'Configured pins'**
  String get nativeSecurityCertificatePrimaryPinCountLabel;

  /// Label for the backup pin count row
  ///
  /// In en, this message translates to:
  /// **'Backup pins'**
  String get nativeSecurityCertificateBackupPinCountLabel;

  /// Button label to open the certificate pinning demo route
  ///
  /// In en, this message translates to:
  /// **'Open mutable pin demo'**
  String get nativeSecurityOpenCertificateDemoLabel;

  /// Shown instead of the open-demo button in release/prod builds
  ///
  /// In en, this message translates to:
  /// **'Mutable demo unavailable in this build.'**
  String get nativeSecurityCertificateMutableDemoUnavailable;

  /// Title of the secure storage lifecycle card
  ///
  /// In en, this message translates to:
  /// **'Secure storage lifecycle'**
  String get nativeSecurityCardStorageTitle;

  /// Description of the secure storage lifecycle card
  ///
  /// In en, this message translates to:
  /// **'Writes, reads back, and deletes a sentinel value from Keystore/Keychain-backed storage. The value itself is never logged or shown.'**
  String get nativeSecurityCardStorageDescription;

  /// Button label to run the secure storage lifecycle operation
  ///
  /// In en, this message translates to:
  /// **'Run storage lifecycle'**
  String get nativeSecurityRunStorageLabel;

  /// Title of the App Check attestation card
  ///
  /// In en, this message translates to:
  /// **'App Check attestation'**
  String get nativeSecurityCardAppCheckTitle;

  /// Description of the App Check attestation card
  ///
  /// In en, this message translates to:
  /// **'Checks whether a cached Firebase App Check token is obtainable. Until providers are registered in Firebase Console, this probe reports setup needed — that is expected.'**
  String get nativeSecurityCardAppCheckDescription;

  /// Disclaimer clarifying App Check token is never displayed
  ///
  /// In en, this message translates to:
  /// **'The token itself is never shown or stored. Console registration is a separate Follow-up step and is not required for the other security cards.'**
  String get nativeSecurityAppCheckDisclaimer;

  /// Button label to probe the cached App Check token
  ///
  /// In en, this message translates to:
  /// **'Probe App Check token'**
  String get nativeSecurityRunAppCheckLabel;

  /// Pre-run hint that missing Console registration is expected
  ///
  /// In en, this message translates to:
  /// **'If Firebase Console App Check registration is still pending, the result will say setup needed. That is normal for this demo.'**
  String get nativeSecurityAppCheckIdleHint;

  /// Friendly status label when App Check has no cached token yet
  ///
  /// In en, this message translates to:
  /// **'Setup needed'**
  String get nativeSecurityAppCheckStatusSetupNeeded;

  /// Guidance shown when App Check is not configured or token is null
  ///
  /// In en, this message translates to:
  /// **'Register App Check providers in Firebase Console (Debug for local builds; Play Integrity on Android and App Attest on iOS for release), rebuild the app, then probe again. Other native security cards do not depend on this step.'**
  String get nativeSecurityAppCheckSetupGuidance;

  /// Guidance shown when App Check probe throws or fails
  ///
  /// In en, this message translates to:
  /// **'Attestation failed on this device. If Console registration is still unfinished, complete provider setup and retry. Token material is never shown.'**
  String get nativeSecurityAppCheckErrorGuidance;

  /// Success detail for App Check probe including allowlisted provider label
  ///
  /// In en, this message translates to:
  /// **'Cached token obtainable (configured provider: {provider}). Token material is never shown.'**
  String nativeSecurityAppCheckIssuedDetail(String provider);

  /// Title of the biometric protected operation card
  ///
  /// In en, this message translates to:
  /// **'Biometric protected operation'**
  String get nativeSecurityCardBiometricTitle;

  /// Description of the biometric protected operation card
  ///
  /// In en, this message translates to:
  /// **'Runs a small crypto operation gated behind a biometric-strong prompt tied to a hardware-backed key.'**
  String get nativeSecurityCardBiometricDescription;

  /// Button label to run the biometric protected operation
  ///
  /// In en, this message translates to:
  /// **'Run biometric operation'**
  String get nativeSecurityRunBiometricLabel;

  /// Shown before a native security card has been run
  ///
  /// In en, this message translates to:
  /// **'Not run yet'**
  String get nativeSecurityOutcomeIdle;

  /// Native security outcome status: success
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get nativeSecurityStatusSuccess;

  /// Native security outcome status: unavailable
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get nativeSecurityStatusUnavailable;

  /// Native security outcome status: denied
  ///
  /// In en, this message translates to:
  /// **'Denied'**
  String get nativeSecurityStatusDenied;

  /// Native security outcome status: failed
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get nativeSecurityStatusFailed;

  /// Native security reason when the operation completed successfully
  ///
  /// In en, this message translates to:
  /// **'Completed on-device.'**
  String get nativeSecurityReasonOk;

  /// Native security reason when feature is mobile-only
  ///
  /// In en, this message translates to:
  /// **'Available on iOS and Android only.'**
  String get nativeSecurityReasonMobileOnly;

  /// Native security reason when the platform plugin is missing
  ///
  /// In en, this message translates to:
  /// **'Native handler is not registered on this build.'**
  String get nativeSecurityReasonMissingPlugin;

  /// Native security reason when the platform call times out
  ///
  /// In en, this message translates to:
  /// **'Native call timed out.'**
  String get nativeSecurityReasonTimeout;

  /// Native security reason when the platform reply is malformed
  ///
  /// In en, this message translates to:
  /// **'Native reply was malformed.'**
  String get nativeSecurityReasonMalformedReply;

  /// Native security reason for a generic platform error
  ///
  /// In en, this message translates to:
  /// **'Native platform call failed.'**
  String get nativeSecurityReasonPlatformError;

  /// Native security reason when Secure Enclave is unavailable
  ///
  /// In en, this message translates to:
  /// **'Secure Enclave unavailable on this device.'**
  String get nativeSecurityReasonSecureEnclaveUnavailable;

  /// Native security reason when Android Keystore is unavailable
  ///
  /// In en, this message translates to:
  /// **'Android Keystore could not create a key.'**
  String get nativeSecurityReasonKeystoreUnavailable;

  /// Native security reason when no biometrics are enrolled
  ///
  /// In en, this message translates to:
  /// **'No biometrics enrolled on this device.'**
  String get nativeSecurityReasonBiometricNotEnrolled;

  /// Native security reason when biometrics are locked out
  ///
  /// In en, this message translates to:
  /// **'Biometric sensor is temporarily locked out.'**
  String get nativeSecurityReasonBiometricLockout;

  /// Native security reason when the biometric prompt is canceled
  ///
  /// In en, this message translates to:
  /// **'Biometric prompt was canceled.'**
  String get nativeSecurityReasonBiometricCanceled;

  /// Native security reason when biometric hardware is unsupported
  ///
  /// In en, this message translates to:
  /// **'Biometric hardware unsupported on this device.'**
  String get nativeSecurityReasonBiometricUnsupported;

  /// Native security reason when another biometric prompt is active
  ///
  /// In en, this message translates to:
  /// **'Another biometric prompt is already active.'**
  String get nativeSecurityReasonConcurrentPrompt;

  /// Native security reason when App Check is not configured or token is null
  ///
  /// In en, this message translates to:
  /// **'No App Check token yet — Firebase Console registration is still pending.'**
  String get nativeSecurityReasonNotConfiguredOrTokenNull;

  /// Native security reason when App Check attestation fails
  ///
  /// In en, this message translates to:
  /// **'App Check attestation failed.'**
  String get nativeSecurityReasonAppCheckError;

  /// Title for the Event Bus pattern interactive demo
  ///
  /// In en, this message translates to:
  /// **'Event Bus demo'**
  String get eventBusDemoTitle;

  /// Intro text on the Event Bus demo explaining the pattern
  ///
  /// In en, this message translates to:
  /// **'Simulates decoupled communication: the login panel fires events; home and notification panels listen without referencing each other. Use Event Bus sparingly for app-wide signals — keep screen state in Cubit/BLoC.'**
  String get eventBusDemoIntro;

  /// Card title for the login publisher panel in Event Bus demo
  ///
  /// In en, this message translates to:
  /// **'Login screen (publisher)'**
  String get eventBusDemoLoginPanelTitle;

  /// Card title for the home listener panel in Event Bus demo
  ///
  /// In en, this message translates to:
  /// **'Home screen (listener)'**
  String get eventBusDemoHomePanelTitle;

  /// Card title for the notification listener panel in Event Bus demo
  ///
  /// In en, this message translates to:
  /// **'Notification service (listener)'**
  String get eventBusDemoNotificationPanelTitle;

  /// Label for user id text field in Event Bus demo
  ///
  /// In en, this message translates to:
  /// **'User ID'**
  String get eventBusDemoUserIdLabel;

  /// Button that publishes a login event on the demo bus
  ///
  /// In en, this message translates to:
  /// **'Fire UserLoggedInEvent'**
  String get eventBusDemoLoginButton;

  /// Button that publishes a logout event on the demo bus
  ///
  /// In en, this message translates to:
  /// **'Fire UserLoggedOutEvent'**
  String get eventBusDemoLogoutButton;

  /// Home listener idle state in Event Bus demo
  ///
  /// In en, this message translates to:
  /// **'Waiting for UserLoggedInEvent…'**
  String get eventBusDemoHomeWaiting;

  /// Home listener state after login events
  ///
  /// In en, this message translates to:
  /// **'User {userId} is active. Home refreshed {count} time(s).'**
  String eventBusDemoHomeActive(String userId, int count);

  /// Notification listener idle state in Event Bus demo
  ///
  /// In en, this message translates to:
  /// **'Push channel idle.'**
  String get eventBusDemoNotificationIdle;

  /// Notification listener state after login event
  ///
  /// In en, this message translates to:
  /// **'Push connected for user {userId}.'**
  String eventBusDemoNotificationConnected(String userId);

  /// Footer guidance on when to use Event Bus vs state management
  ///
  /// In en, this message translates to:
  /// **'Good fits: analytics, toasts, loose module hooks. Avoid: primary UI state and business flows — use Cubit/BLoC instead. Always cancel stream subscriptions in dispose().'**
  String get eventBusDemoGuidance;

  /// Button label that navigates to the Google/Apple Maps sample page
  ///
  /// In en, this message translates to:
  /// **'Open Google/Apple Maps demo'**
  String get exampleGoogleMapsButton;

  /// Label showing the battery level returned from the native platform
  ///
  /// In en, this message translates to:
  /// **'Battery level: {percent}%'**
  String exampleNativeBatteryLabel(int percent);

  /// Title for the WebSocket demonstration page
  ///
  /// In en, this message translates to:
  /// **'WebSocket demo'**
  String get websocketDemoTitle;

  /// Message shown when the WebSocket demo is opened on the web platform
  ///
  /// In en, this message translates to:
  /// **'The WebSocket demo isn\'t available on web builds yet.'**
  String get websocketDemoWebUnsupported;

  /// Tooltip for the reconnect icon button in the WebSocket demo
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get websocketReconnectTooltip;

  /// Empty state text when no WebSocket messages have been exchanged
  ///
  /// In en, this message translates to:
  /// **'No messages yet. Send a message to get started.'**
  String get websocketEmptyState;

  /// Placeholder text for the WebSocket message input
  ///
  /// In en, this message translates to:
  /// **'Type a message'**
  String get websocketMessageHint;

  /// Label for the button that sends a WebSocket message
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get websocketSendButton;

  /// Status label shown when the WebSocket connection is established
  ///
  /// In en, this message translates to:
  /// **'Connected to {endpoint}'**
  String websocketStatusConnected(String endpoint);

  /// Status label shown while establishing the WebSocket connection
  ///
  /// In en, this message translates to:
  /// **'Connecting to {endpoint}...'**
  String websocketStatusConnecting(String endpoint);

  /// Error message shown when the WebSocket connection fails
  ///
  /// In en, this message translates to:
  /// **'WebSocket error: {error}'**
  String websocketErrorLabel(String error);

  /// Title for the Google Maps sample page
  ///
  /// In en, this message translates to:
  /// **'Maps demo'**
  String get googleMapsPageTitle;

  /// Fallback error message shown when the Google Maps sample fails to load
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load map data right now.'**
  String get googleMapsPageGenericError;

  /// Section title for the map interaction controls
  ///
  /// In en, this message translates to:
  /// **'Map controls'**
  String get googleMapsPageControlsHeading;

  /// Button label that switches the map back to the normal style
  ///
  /// In en, this message translates to:
  /// **'Show standard map'**
  String get googleMapsPageMapTypeNormal;

  /// Button label that switches the map to the hybrid style
  ///
  /// In en, this message translates to:
  /// **'Show hybrid map'**
  String get googleMapsPageMapTypeHybrid;

  /// Toggle label for enabling traffic overlays on the map
  ///
  /// In en, this message translates to:
  /// **'Show real-time traffic'**
  String get googleMapsPageTrafficToggle;

  /// Helper text reminding developers to configure API keys for the Google Maps demo
  ///
  /// In en, this message translates to:
  /// **'Add your Google Maps API keys to the native projects to see live tiles.'**
  String get googleMapsPageApiKeyHelp;

  /// Message shown when there are no sample map locations
  ///
  /// In en, this message translates to:
  /// **'No locations to display yet.'**
  String get googleMapsPageEmptyLocations;

  /// Heading displayed above the list of sample map locations
  ///
  /// In en, this message translates to:
  /// **'Featured locations'**
  String get googleMapsPageLocationsHeading;

  /// Button label that re-centres the map on a selected location
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get googleMapsPageFocusButton;

  /// Badge text shown next to the currently selected location
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get googleMapsPageSelectedBadge;

  /// Headline shown when no Google Maps API key is configured
  ///
  /// In en, this message translates to:
  /// **'Add a Google Maps API key'**
  String get googleMapsPageMissingKeyTitle;

  /// Helper text prompting developers to configure Google Maps keys
  ///
  /// In en, this message translates to:
  /// **'Update the platform projects with valid Google Maps API keys to use this demo.'**
  String get googleMapsPageMissingKeyDescription;

  /// Message shown when the Google Maps demo is opened on an unsupported platform
  ///
  /// In en, this message translates to:
  /// **'The Google Maps demo is only available on Android and iOS builds.'**
  String get googleMapsPageUnsupportedDescription;

  /// Title displayed when device is offline
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get syncStatusOfflineTitle;

  /// Explains queued sync while offline
  ///
  /// In en, this message translates to:
  /// **'We will sync {pendingCount, plural, =0 {your changes} one {# change} other {# changes}} once you\'re back online.'**
  String syncStatusOfflineMessage(int pendingCount);

  /// Title when sync is in progress
  ///
  /// In en, this message translates to:
  /// **'Syncing changes'**
  String get syncStatusSyncingTitle;

  /// Message when sync is running
  ///
  /// In en, this message translates to:
  /// **'{pendingCount, plural, =0 {Wrapping up your latest updates.} one {Syncing # change…} other {Syncing # changes…}}'**
  String syncStatusSyncingMessage(int pendingCount);

  /// Title when changes are still pending
  ///
  /// In en, this message translates to:
  /// **'Changes queued'**
  String get syncStatusPendingTitle;

  /// Message describing pending operations
  ///
  /// In en, this message translates to:
  /// **'{pendingCount, plural, one {# change waiting to sync.} other {# changes waiting to sync.}}'**
  String syncStatusPendingMessage(int pendingCount);

  /// Title shown when background sync enters a degraded state
  ///
  /// In en, this message translates to:
  /// **'Sync issues detected'**
  String get syncStatusDegradedTitle;

  /// Message shown when background sync is degraded and the user can retry
  ///
  /// In en, this message translates to:
  /// **'Some data may not be synced. Tap retry to attempt synchronization.'**
  String get syncStatusDegradedMessage;

  /// Title for banner shown when Firebase/Supabase is not configured on web builds
  ///
  /// In en, this message translates to:
  /// **'Backend disabled'**
  String get backendDisabledTitle;

  /// Body text for banner shown when Firebase/Supabase is not configured on web builds
  ///
  /// In en, this message translates to:
  /// **'Running in web no-backend mode. Firebase/Supabase not configured.'**
  String get backendDisabledMessage;

  /// Button label to trigger manual syncing of pending changes.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncStatusSyncNowButton;

  /// Label showing the last time the counter synced
  ///
  /// In en, this message translates to:
  /// **'Last synced: {timestamp}'**
  String counterLastSynced(Object timestamp);

  /// Label showing the last change id used for sync
  ///
  /// In en, this message translates to:
  /// **'Change ID: {changeId}'**
  String counterChangeId(Object changeId);

  /// Button label for opening the sync queue inspector
  ///
  /// In en, this message translates to:
  /// **'View sync queue'**
  String get syncQueueInspectorButton;

  /// Shown when inspector has no items
  ///
  /// In en, this message translates to:
  /// **'No pending operations.'**
  String get syncQueueInspectorEmpty;

  /// Title for the sync queue inspector sheet
  ///
  /// In en, this message translates to:
  /// **'Pending Sync Operations'**
  String get syncQueueInspectorTitle;

  /// Describes a pending operation
  ///
  /// In en, this message translates to:
  /// **'Entity: {entity}, attempts: {attempts}'**
  String syncQueueInspectorOperation(String entity, int attempts);

  /// Button label for opening the todo list demo
  ///
  /// In en, this message translates to:
  /// **'Todo List Demo'**
  String get exampleTodoListButton;

  /// Button label for opening the chat list demo
  ///
  /// In en, this message translates to:
  /// **'Chat List Demo'**
  String get exampleChatListButton;

  /// Button label for opening the search demo
  ///
  /// In en, this message translates to:
  /// **'Search Demo'**
  String get exampleSearchDemoButton;

  /// Button label for opening the profile demo
  ///
  /// In en, this message translates to:
  /// **'Profile Demo'**
  String get exampleProfileButton;

  /// Button label for opening the register demo
  ///
  /// In en, this message translates to:
  /// **'Register Demo'**
  String get exampleRegisterButton;

  /// Button label for opening the logged out demo
  ///
  /// In en, this message translates to:
  /// **'Logged Out Demo'**
  String get exampleLoggedOutButton;

  /// Button label for opening the library demo
  ///
  /// In en, this message translates to:
  /// **'Library Demo'**
  String get exampleLibraryDemoButton;

  /// Title for the library demo page
  ///
  /// In en, this message translates to:
  /// **'Library Demo'**
  String get libraryDemoPageTitle;

  /// Brand wordmark shown on the library demo page
  ///
  /// In en, this message translates to:
  /// **'Epoch'**
  String get libraryDemoBrandName;

  /// Title for the library panel section
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get libraryDemoPanelTitle;

  /// Hint text for the library search field
  ///
  /// In en, this message translates to:
  /// **'Search your library'**
  String get libraryDemoSearchHint;

  /// Label for the Scapes category
  ///
  /// In en, this message translates to:
  /// **'Scapes'**
  String get libraryDemoCategoryScapes;

  /// Label for the Packs category
  ///
  /// In en, this message translates to:
  /// **'Packs'**
  String get libraryDemoCategoryPacks;

  /// Heading for the assets list section
  ///
  /// In en, this message translates to:
  /// **'All Assets'**
  String get libraryDemoAssetsTitle;

  /// Placeholder asset name shown in the demo list
  ///
  /// In en, this message translates to:
  /// **'Asset Name'**
  String get libraryDemoAssetName;

  /// Label for object asset type
  ///
  /// In en, this message translates to:
  /// **'Object'**
  String get libraryDemoAssetTypeObject;

  /// Label for image asset type
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get libraryDemoAssetTypeImage;

  /// Label for sound asset type
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get libraryDemoAssetTypeSound;

  /// Label for footage asset type
  ///
  /// In en, this message translates to:
  /// **'Footage'**
  String get libraryDemoAssetTypeFootage;

  /// Placeholder duration for assets
  ///
  /// In en, this message translates to:
  /// **'00:00'**
  String get libraryDemoAssetDuration;

  /// Format label for OBJ assets
  ///
  /// In en, this message translates to:
  /// **'OBJ'**
  String get libraryDemoFormatObj;

  /// Format label for JPG assets
  ///
  /// In en, this message translates to:
  /// **'JPG'**
  String get libraryDemoFormatJpg;

  /// Format label for MP4 assets
  ///
  /// In en, this message translates to:
  /// **'MP4'**
  String get libraryDemoFormatMp4;

  /// Format label for MP3 assets
  ///
  /// In en, this message translates to:
  /// **'MP3'**
  String get libraryDemoFormatMp3;

  /// Accessibility label for the back button on the library demo page
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get libraryDemoBackButtonLabel;

  /// Accessibility label for the filter button on the library demo page
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get libraryDemoFilterButtonLabel;

  /// Title for the todo list page
  ///
  /// In en, this message translates to:
  /// **'Todo List'**
  String get todoListTitle;

  /// Error message shown when todos fail to load
  ///
  /// In en, this message translates to:
  /// **'Unable to load todos'**
  String get todoListLoadError;

  /// Primary action label for adding a todo
  ///
  /// In en, this message translates to:
  /// **'Add todo'**
  String get todoListAddAction;

  /// Label for saving a todo in the dialog
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get todoListSaveAction;

  /// Label for cancelling a todo dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get todoListCancelAction;

  /// Label for deleting a todo
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get todoListDeleteAction;

  /// Label for editing a todo
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get todoListEditAction;

  /// Label for completing a todo
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get todoListCompleteAction;

  /// Label for undoing completion and marking a todo active
  ///
  /// In en, this message translates to:
  /// **'Mark active'**
  String get todoListUndoAction;

  /// Title for the delete confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Delete todo?'**
  String get todoListDeleteDialogTitle;

  /// Confirmation message for deleting a todo
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\"? This cannot be undone.'**
  String todoListDeleteDialogMessage(String title);

  /// Hint text for the todo search field
  ///
  /// In en, this message translates to:
  /// **'Search todos...'**
  String get todoListSearchHint;

  /// Message shown when a todo is deleted
  ///
  /// In en, this message translates to:
  /// **'Todo deleted'**
  String get todoListDeleteUndone;

  /// Label for the sort action button
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get todoListSortAction;

  /// Sort option for date descending
  ///
  /// In en, this message translates to:
  /// **'Date (newest first)'**
  String get todoListSortDateDesc;

  /// Sort option for date ascending
  ///
  /// In en, this message translates to:
  /// **'Date (oldest first)'**
  String get todoListSortDateAsc;

  /// Sort option for title ascending
  ///
  /// In en, this message translates to:
  /// **'Title (A-Z)'**
  String get todoListSortTitleAsc;

  /// Sort option for title descending
  ///
  /// In en, this message translates to:
  /// **'Title (Z-A)'**
  String get todoListSortTitleDesc;

  /// Sort option for manual ordering
  ///
  /// In en, this message translates to:
  /// **'Manual (drag to reorder)'**
  String get todoListSortManual;

  /// Label for priority descending sort option
  ///
  /// In en, this message translates to:
  /// **'Priority (high to low)'**
  String get todoListSortPriorityDesc;

  /// Label for priority ascending sort option
  ///
  /// In en, this message translates to:
  /// **'Priority (low to high)'**
  String get todoListSortPriorityAsc;

  /// Label for due date ascending sort option
  ///
  /// In en, this message translates to:
  /// **'Due date (earliest first)'**
  String get todoListSortDueDateAsc;

  /// Label for due date descending sort option
  ///
  /// In en, this message translates to:
  /// **'Due date (latest first)'**
  String get todoListSortDueDateDesc;

  /// Label for no priority
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get todoListPriorityNone;

  /// Label for low priority
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get todoListPriorityLow;

  /// Label for medium priority
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get todoListPriorityMedium;

  /// Label for high priority
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get todoListPriorityHigh;

  /// Label for due date field
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get todoListDueDateLabel;

  /// Placeholder when no due date is selected
  ///
  /// In en, this message translates to:
  /// **'No due date'**
  String get todoListNoDueDate;

  /// Label for clearing the due date
  ///
  /// In en, this message translates to:
  /// **'Clear due date'**
  String get todoListClearDueDate;

  /// Label for priority field
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get todoListPriorityLabel;

  /// Label for select all action
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get todoListSelectAll;

  /// Label for clear selection action
  ///
  /// In en, this message translates to:
  /// **'Clear selection'**
  String get todoListClearSelection;

  /// Label for batch delete action
  ///
  /// In en, this message translates to:
  /// **'Delete selected'**
  String get todoListBatchDelete;

  /// Title for the batch delete confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Delete selected todos?'**
  String get todoListBatchDeleteDialogTitle;

  /// Confirmation message for batch deleting todos
  ///
  /// In en, this message translates to:
  /// **'Delete {count, plural, =1 {1 todo} other {{count} todos}}? This cannot be undone.'**
  String todoListBatchDeleteDialogMessage(int count);

  /// Label for batch complete action
  ///
  /// In en, this message translates to:
  /// **'Complete selected'**
  String get todoListBatchComplete;

  /// Label for batch uncomplete action
  ///
  /// In en, this message translates to:
  /// **'Uncomplete selected'**
  String get todoListBatchUncomplete;

  /// Label showing number of selected items
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String todoListItemsSelected(int count);

  /// Title for the add todo dialog
  ///
  /// In en, this message translates to:
  /// **'New todo'**
  String get todoListAddDialogTitle;

  /// Title for the edit todo dialog
  ///
  /// In en, this message translates to:
  /// **'Edit todo'**
  String get todoListEditDialogTitle;

  /// Placeholder for the todo title field
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get todoListTitlePlaceholder;

  /// Placeholder for the todo description field
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get todoListDescriptionPlaceholder;

  /// Title shown when the todo list is empty
  ///
  /// In en, this message translates to:
  /// **'No todos yet'**
  String get todoListEmptyTitle;

  /// Message shown when the todo list is empty
  ///
  /// In en, this message translates to:
  /// **'Add your first task to get started.'**
  String get todoListEmptyMessage;

  /// Filter label for all todos
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get todoListFilterAll;

  /// Filter label for active todos
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get todoListFilterActive;

  /// Filter label for completed todos
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get todoListFilterCompleted;

  /// Label for clear completed action
  ///
  /// In en, this message translates to:
  /// **'Clear completed'**
  String get todoListClearCompletedAction;

  /// Title for the clear completed confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Clear completed todos?'**
  String get todoListClearCompletedDialogTitle;

  /// Confirmation message for clearing completed todos
  ///
  /// In en, this message translates to:
  /// **'Delete {count, plural, =1 {1 completed todo} other {{count} completed todos}}? This cannot be undone.'**
  String todoListClearCompletedDialogMessage(int count);

  /// Button label for opening the scapes demo
  ///
  /// In en, this message translates to:
  /// **'Scapes Demo'**
  String get exampleScapesButton;

  /// Button label for opening the WalletConnect Auth demo from the example page
  ///
  /// In en, this message translates to:
  /// **'WalletConnect Auth (Demo)'**
  String get exampleWalletconnectAuthButton;

  /// Button label for opening the Camera & Gallery demo from the example page
  ///
  /// In en, this message translates to:
  /// **'Camera & Gallery Demo'**
  String get exampleCameraGalleryButton;

  /// Title of the Camera & Gallery demo page
  ///
  /// In en, this message translates to:
  /// **'Camera & Gallery'**
  String get cameraGalleryPageTitle;

  /// Button label to capture a photo with the camera
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get cameraGalleryTakePhoto;

  /// Button label to select an image from the photo library
  ///
  /// In en, this message translates to:
  /// **'Pick from gallery'**
  String get cameraGalleryPickFromGallery;

  /// Placeholder text when no image has been picked yet
  ///
  /// In en, this message translates to:
  /// **'No image selected'**
  String get cameraGalleryNoImage;

  /// Error message when the user denies camera or gallery permission
  ///
  /// In en, this message translates to:
  /// **'Camera or photo library access was denied.'**
  String get cameraGalleryPermissionDenied;

  /// Message when the user cancels the camera or gallery picker
  ///
  /// In en, this message translates to:
  /// **'Selection was cancelled.'**
  String get cameraGalleryCancelled;

  /// Generic error message for camera or gallery failures
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get cameraGalleryGenericError;

  /// Shown when a web gallery pick exceeds the size limit
  ///
  /// In en, this message translates to:
  /// **'This file is too large. Choose a smaller image.'**
  String get cameraGalleryFileTooLarge;

  /// Shown when camera cannot be used (e.g. iOS Simulator has no camera)
  ///
  /// In en, this message translates to:
  /// **'Camera is not available. Use a real device or pick from gallery.'**
  String get cameraGalleryCameraUnavailable;

  /// Label for on-device image processing section in camera/gallery demo
  ///
  /// In en, this message translates to:
  /// **'On-device processing'**
  String get cameraGalleryProcessingLabel;

  /// Camera/gallery filter chip: original
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get cameraGalleryFilterOriginal;

  /// Camera/gallery filter chip: grayscale
  ///
  /// In en, this message translates to:
  /// **'Grayscale'**
  String get cameraGalleryFilterGrayscale;

  /// Camera/gallery filter chip: sepia
  ///
  /// In en, this message translates to:
  /// **'Sepia'**
  String get cameraGalleryFilterSepia;

  /// Camera/gallery filter chip: invert
  ///
  /// In en, this message translates to:
  /// **'Invert'**
  String get cameraGalleryFilterInvert;

  /// Title for the scapes page
  ///
  /// In en, this message translates to:
  /// **'Library / Scapes'**
  String get scapesPageTitle;

  /// Label for scape name
  ///
  /// In en, this message translates to:
  /// **'Scape Name'**
  String get scapeNameLabel;

  /// Format for scape metadata showing duration and asset count
  ///
  /// In en, this message translates to:
  /// **'{duration} • {assetCount, plural, =1 {1 ASSET} other {{assetCount} ASSETS}}'**
  String scapeMetadataFormat(String duration, int assetCount);

  /// Tooltip for adding a scape to favorites
  ///
  /// In en, this message translates to:
  /// **'Add favorite'**
  String get scapeFavoriteAddTooltip;

  /// Tooltip for removing a scape from favorites
  ///
  /// In en, this message translates to:
  /// **'Remove favorite'**
  String get scapeFavoriteRemoveTooltip;

  /// Tooltip for scape item more options button
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get scapeMoreOptionsTooltip;

  /// Tooltip for grid view icon
  ///
  /// In en, this message translates to:
  /// **'Grid view'**
  String get scapesGridViewTooltip;

  /// Tooltip for list view icon
  ///
  /// In en, this message translates to:
  /// **'List view'**
  String get scapesListViewTooltip;

  /// Error when user tries to link wallet without being connected
  ///
  /// In en, this message translates to:
  /// **'No wallet connected. Please connect a wallet first.'**
  String get noWalletConnected;

  /// Error when user tries to relink without a linked wallet
  ///
  /// In en, this message translates to:
  /// **'No wallet linked. Connect and link first.'**
  String get noWalletLinked;

  /// Error when audio playback fails in Playlearn
  ///
  /// In en, this message translates to:
  /// **'Could not play audio'**
  String get couldNotPlayAudio;

  /// Generic error message on Scapes page
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get scapesErrorOccurred;

  /// Empty state when Scapes list is empty
  ///
  /// In en, this message translates to:
  /// **'No scapes available'**
  String get noScapesAvailable;

  /// Title for the GenUI demo page
  ///
  /// In en, this message translates to:
  /// **'GenUI Demo'**
  String get genuiDemoPageTitle;

  /// Placeholder text shown in the GenUI demo input field
  ///
  /// In en, this message translates to:
  /// **'Enter a message to generate UI...'**
  String get genuiDemoHintText;

  /// Label for the button that sends a message to generate UI
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get genuiDemoSendButton;

  /// Title displayed when an error occurs in the GenUI demo
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get genuiDemoErrorTitle;

  /// Error message shown when the Gemini API key is not configured
  ///
  /// In en, this message translates to:
  /// **'GEMINI_API_KEY not configured. Please add it to secrets.json or use --dart-define=GEMINI_API_KEY=...'**
  String get genuiDemoNoApiKey;

  /// Title for the WalletConnect authentication page
  ///
  /// In en, this message translates to:
  /// **'Connect Wallet'**
  String get walletconnectAuthTitle;

  /// Label for the button that initiates wallet connection
  ///
  /// In en, this message translates to:
  /// **'Connect Wallet'**
  String get connectWalletButton;

  /// Label for displaying the wallet address
  ///
  /// In en, this message translates to:
  /// **'Wallet Address'**
  String get walletAddress;

  /// Label for the button that links wallet to Firebase Auth account
  ///
  /// In en, this message translates to:
  /// **'Link to Account'**
  String get linkToFirebase;

  /// Label for the button that re-links the already linked wallet (e.g. refresh profile)
  ///
  /// In en, this message translates to:
  /// **'Re-link to Account'**
  String get relinkToAccount;

  /// Label for the button that disconnects the wallet
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnectWallet;

  /// Message shown when wallet is successfully connected
  ///
  /// In en, this message translates to:
  /// **'Wallet Connected'**
  String get walletConnected;

  /// Message shown when wallet is successfully linked to Firebase Auth account
  ///
  /// In en, this message translates to:
  /// **'Wallet Linked to Account'**
  String get walletLinked;

  /// Error message shown when wallet connection fails
  ///
  /// In en, this message translates to:
  /// **'Failed to connect wallet'**
  String get walletConnectError;

  /// Error message shown when linking wallet to account fails
  ///
  /// In en, this message translates to:
  /// **'Failed to link wallet to account'**
  String get walletLinkError;

  /// Section title for wallet user profile on connect wallet screen
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get walletProfileSection;

  /// Label for off-chain balance in wallet profile
  ///
  /// In en, this message translates to:
  /// **'Balance (off-chain)'**
  String get balanceOffChain;

  /// Label for on-chain balance in wallet profile
  ///
  /// In en, this message translates to:
  /// **'Balance (on-chain)'**
  String get balanceOnChain;

  /// Label for rewards in wallet profile
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get rewards;

  /// Label for last claim date in wallet profile
  ///
  /// In en, this message translates to:
  /// **'Last claim'**
  String get lastClaim;

  /// Shown when user has never claimed rewards
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get lastClaimNever;

  /// Label for NFTs in wallet profile
  ///
  /// In en, this message translates to:
  /// **'NFTs'**
  String get nfts;

  /// Number of NFTs in wallet profile
  ///
  /// In en, this message translates to:
  /// **'{count} NFT(s)'**
  String nftsCount(int count);

  /// Title for the kids vocabulary playlearn feature
  ///
  /// In en, this message translates to:
  /// **'Playlearn'**
  String get playlearnTitle;

  /// Topic name for animals vocabulary
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get playlearnTopicAnimals;

  /// Label for tap-to-hear button
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get playlearnListen;

  /// Accessibility hint for listen button
  ///
  /// In en, this message translates to:
  /// **'Tap to hear'**
  String get playlearnTapToListen;

  /// Back button label for playlearn pages
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get playlearnBack;

  /// Tooltip for Playlearn entry in app bar or menu
  ///
  /// In en, this message translates to:
  /// **'Open Playlearn'**
  String get openPlaylearnTooltip;

  /// Tooltip for iGaming play-for-fun demo in app bar or menu
  ///
  /// In en, this message translates to:
  /// **'iGaming Demo'**
  String get openIgamingDemoTooltip;

  /// Tooltip and dialog title for whiteboard pen color picker
  ///
  /// In en, this message translates to:
  /// **'Choose pen color'**
  String get whiteboardChoosePenColor;

  /// Heading in whiteboard color picker dialog
  ///
  /// In en, this message translates to:
  /// **'Pick a color'**
  String get whiteboardPickColor;

  /// Label for undo last stroke button
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get whiteboardUndo;

  /// Tooltip for whiteboard undo button
  ///
  /// In en, this message translates to:
  /// **'Undo last stroke'**
  String get whiteboardUndoLastStroke;

  /// Label for redo button
  ///
  /// In en, this message translates to:
  /// **'Redo'**
  String get whiteboardRedo;

  /// Tooltip for whiteboard redo button
  ///
  /// In en, this message translates to:
  /// **'Redo last undone stroke'**
  String get whiteboardRedoLastStroke;

  /// Label for clear all strokes button
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get whiteboardClear;

  /// Tooltip for whiteboard clear button
  ///
  /// In en, this message translates to:
  /// **'Clear all strokes'**
  String get whiteboardClearAllStrokes;

  /// Label for pen color control
  ///
  /// In en, this message translates to:
  /// **'Pen color'**
  String get whiteboardPenColor;

  /// Label for stroke width control
  ///
  /// In en, this message translates to:
  /// **'Stroke width'**
  String get whiteboardStrokeWidth;

  /// Whiteboard stroke width preset label
  ///
  /// In en, this message translates to:
  /// **'Thin'**
  String get whiteboardStrokeWidthThin;

  /// Whiteboard stroke width preset label
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get whiteboardStrokeWidthMedium;

  /// Whiteboard stroke width preset label
  ///
  /// In en, this message translates to:
  /// **'Thick'**
  String get whiteboardStrokeWidthThick;

  /// Whiteboard stroke width preset label
  ///
  /// In en, this message translates to:
  /// **'Extra'**
  String get whiteboardStrokeWidthExtra;

  /// Generic unknown error message
  ///
  /// In en, this message translates to:
  /// **'An unknown error occurred'**
  String get errorUnknown;

  /// Network/connection error message
  ///
  /// In en, this message translates to:
  /// **'Network connection error. Please check your internet connection.'**
  String get errorNetwork;

  /// Timeout error message
  ///
  /// In en, this message translates to:
  /// **'Request timed out. Please try again.'**
  String get errorTimeout;

  /// 401 unauthorized error message
  ///
  /// In en, this message translates to:
  /// **'Authentication required. Please sign in again.'**
  String get errorUnauthorized;

  /// 403 forbidden error message
  ///
  /// In en, this message translates to:
  /// **'Access denied. You don\'t have permission for this action.'**
  String get errorForbidden;

  /// 404 not found error message
  ///
  /// In en, this message translates to:
  /// **'The requested resource was not found.'**
  String get errorNotFound;

  /// 5xx server error message
  ///
  /// In en, this message translates to:
  /// **'Server error. Please try again later.'**
  String get errorServer;

  /// Generic fallback error message
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// 4xx client error message
  ///
  /// In en, this message translates to:
  /// **'Client error. Please check your request and try again.'**
  String get errorClient;

  /// 429 rate limit error message
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait before trying again.'**
  String get errorTooManyRequests;

  /// 503 service unavailable error message
  ///
  /// In en, this message translates to:
  /// **'Service temporarily unavailable. Please try again in a minute.'**
  String get errorServiceUnavailable;

  /// Title for the play-for-fun iGaming demo lobby
  ///
  /// In en, this message translates to:
  /// **'iGaming Demo'**
  String get igamingDemoLobbyTitle;

  /// Label for the virtual balance display
  ///
  /// In en, this message translates to:
  /// **'Virtual balance'**
  String get igamingDemoBalanceLabel;

  /// Button to open the demo game
  ///
  /// In en, this message translates to:
  /// **'Play Lucky Spin'**
  String get igamingDemoPlayGame;

  /// Title of the demo game screen
  ///
  /// In en, this message translates to:
  /// **'Lucky Spin'**
  String get igamingDemoGameTitle;

  /// Label for stake amount
  ///
  /// In en, this message translates to:
  /// **'Stake'**
  String get igamingDemoStakeLabel;

  /// Button to play one round
  ///
  /// In en, this message translates to:
  /// **'Spin'**
  String get igamingDemoPlayButton;

  /// Message when the player wins a round
  ///
  /// In en, this message translates to:
  /// **'You won!'**
  String get igamingDemoResultWin;

  /// Message when the player loses a round
  ///
  /// In en, this message translates to:
  /// **'No win this time.'**
  String get igamingDemoResultLoss;

  /// Button to play another round
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get igamingDemoPlayAgain;

  /// Button to return to the demo lobby
  ///
  /// In en, this message translates to:
  /// **'Back to lobby'**
  String get igamingDemoBackToLobby;

  /// Error when bet exceeds balance
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance'**
  String get igamingDemoErrorInsufficientBalance;

  /// Error when balance cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Failed to load balance'**
  String get igamingDemoErrorLoadBalance;

  /// Title for the reel symbols legend
  ///
  /// In en, this message translates to:
  /// **'Symbols'**
  String get igamingDemoSymbolLegendTitle;

  /// Clear rule: why the player won or lost based on the reels
  ///
  /// In en, this message translates to:
  /// **'Three matching symbols = Win. Different symbols = No win.'**
  String get igamingDemoSymbolWinHint;

  /// Reel symbol name: seven
  ///
  /// In en, this message translates to:
  /// **'Seven'**
  String get igamingDemoSymbol7;

  /// Reel symbol name: star
  ///
  /// In en, this message translates to:
  /// **'Star'**
  String get igamingDemoSymbolStar;

  /// Reel symbol name: diamond
  ///
  /// In en, this message translates to:
  /// **'Diamond'**
  String get igamingDemoSymbolDiamond;

  /// Reel symbol name: circle
  ///
  /// In en, this message translates to:
  /// **'Circle'**
  String get igamingDemoSymbolCircle;

  /// Reel symbol name: triangle
  ///
  /// In en, this message translates to:
  /// **'Triangle'**
  String get igamingDemoSymbolTriangle;

  /// Reel symbol name: gem
  ///
  /// In en, this message translates to:
  /// **'Gem'**
  String get igamingDemoSymbolGem;

  /// Button label for opening the iGaming play-for-fun demo
  ///
  /// In en, this message translates to:
  /// **'iGaming Demo'**
  String get exampleIgamingDemoButton;

  /// Button label for opening the Firebase Cloud Messaging demo
  ///
  /// In en, this message translates to:
  /// **'FCM Demo'**
  String get exampleFcmDemoButton;

  /// Button label for opening the Firebase Functions test page
  ///
  /// In en, this message translates to:
  /// **'Firebase Functions Test'**
  String get exampleFirebaseFunctionsButton;

  /// Title for the Firebase Functions test page
  ///
  /// In en, this message translates to:
  /// **'Firebase Functions'**
  String get firebaseFunctionsTestTitle;

  /// Button label that calls the helloWorld callable Cloud Function
  ///
  /// In en, this message translates to:
  /// **'Call helloWorld'**
  String get firebaseFunctionsCallButton;

  /// Button to invoke the auth-gated HF read token callable
  ///
  /// In en, this message translates to:
  /// **'Call issueRenderChatDemoHfReadToken'**
  String get firebaseFunctionsTokenCallButton;

  /// Shown when Firebase is ready but user is signed out
  ///
  /// In en, this message translates to:
  /// **'Sign in to call the token function.'**
  String get firebaseFunctionsAuthRequired;

  /// Safe localized label paired with Functions error code
  ///
  /// In en, this message translates to:
  /// **'Callable failed (details hidden).'**
  String get firebaseFunctionsSafeError;

  /// Generic Functions failure without exception text
  ///
  /// In en, this message translates to:
  /// **'Callable failed.'**
  String get firebaseFunctionsGenericError;

  /// Token callable response missing hf_read_token/token
  ///
  /// In en, this message translates to:
  /// **'Callable returned an unexpected payload.'**
  String get firebaseFunctionsMalformedResponse;

  /// Label for the result section on the Firebase Functions test page
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get firebaseFunctionsResultLabel;

  /// Shown when Firebase features are unavailable because initialization is incomplete
  ///
  /// In en, this message translates to:
  /// **'Firebase is not initialized.'**
  String get firebaseUnavailableMessage;

  /// Title for the Firebase Cloud Messaging demo page
  ///
  /// In en, this message translates to:
  /// **'FCM Demo'**
  String get fcmDemoPageTitle;

  /// Label for the notification permission status
  ///
  /// In en, this message translates to:
  /// **'Permission'**
  String get fcmDemoPermissionLabel;

  /// Permission status: not yet requested or determined
  ///
  /// In en, this message translates to:
  /// **'Not determined'**
  String get fcmDemoPermissionNotDetermined;

  /// Permission status: user granted notifications
  ///
  /// In en, this message translates to:
  /// **'Granted'**
  String get fcmDemoPermissionAuthorized;

  /// Permission status: user denied notifications
  ///
  /// In en, this message translates to:
  /// **'Denied'**
  String get fcmDemoPermissionDenied;

  /// Permission status: provisional (e.g. iOS quiet delivery)
  ///
  /// In en, this message translates to:
  /// **'Provisional'**
  String get fcmDemoPermissionProvisional;

  /// Label for the FCM device token field
  ///
  /// In en, this message translates to:
  /// **'FCM token'**
  String get fcmDemoFcmTokenLabel;

  /// Label for the APNs device token field (iOS)
  ///
  /// In en, this message translates to:
  /// **'APNs token'**
  String get fcmDemoApnsTokenLabel;

  /// Shown when FCM or APNs token is not yet available
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get fcmDemoTokenNotAvailable;

  /// Button to copy token to clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get fcmDemoCopyToken;

  /// Snackbar when token was copied successfully
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get fcmDemoCopySuccess;

  /// Snackbar when copying token failed
  ///
  /// In en, this message translates to:
  /// **'Copy failed'**
  String get fcmDemoCopyFailure;

  /// Label for the last received message section
  ///
  /// In en, this message translates to:
  /// **'Last message'**
  String get fcmDemoLastMessageLabel;

  /// Shown when no message has been received yet
  ///
  /// In en, this message translates to:
  /// **'None yet'**
  String get fcmDemoLastMessageNone;

  /// Header or status when a message was received
  ///
  /// In en, this message translates to:
  /// **'Message received'**
  String get fcmDemoLastMessageReceived;

  /// Note for iOS about APNs configuration for background FCM
  ///
  /// In en, this message translates to:
  /// **'On iOS, background/terminated delivery requires APNs key in Firebase Console.'**
  String get fcmDemoScopeNoteIos;

  /// Note for testing FCM on iOS Simulator with .apns file
  ///
  /// In en, this message translates to:
  /// **'On iOS Simulator use the .apns file (drag onto simulator or xcrun simctl push).'**
  String get fcmDemoScopeNoteSimulator;

  /// Title for the IoT-connected devices demo page
  ///
  /// In en, this message translates to:
  /// **'IoT Demo'**
  String get iotDemoPageTitle;

  /// Shown when the device list is empty
  ///
  /// In en, this message translates to:
  /// **'No devices found'**
  String get iotDemoDeviceListEmpty;

  /// Button to connect to a device
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get iotDemoConnect;

  /// Button to disconnect from a device
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get iotDemoDisconnect;

  /// Button to send a toggle command
  ///
  /// In en, this message translates to:
  /// **'Toggle'**
  String get iotDemoToggle;

  /// Button to set a numeric value
  ///
  /// In en, this message translates to:
  /// **'Set value'**
  String get iotDemoSetValue;

  /// Hint for the set-value input field
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get iotDemoSetValueHint;

  /// Device connection status
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get iotDemoStatusDisconnected;

  /// Device connection status
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get iotDemoStatusConnecting;

  /// Device connection status
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get iotDemoStatusConnected;

  /// IoT device type label
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get iotDemoDeviceTypeLight;

  /// IoT device type label
  ///
  /// In en, this message translates to:
  /// **'Thermostat'**
  String get iotDemoDeviceTypeThermostat;

  /// IoT device type label
  ///
  /// In en, this message translates to:
  /// **'Plug'**
  String get iotDemoDeviceTypePlug;

  /// IoT device type label
  ///
  /// In en, this message translates to:
  /// **'Sensor'**
  String get iotDemoDeviceTypeSensor;

  /// IoT device type label
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get iotDemoDeviceTypeSwitch;

  /// Error when loading the device list fails
  ///
  /// In en, this message translates to:
  /// **'Failed to load devices'**
  String get iotDemoErrorLoad;

  /// Error when connecting to a device fails
  ///
  /// In en, this message translates to:
  /// **'Failed to connect'**
  String get iotDemoErrorConnect;

  /// Error when disconnecting fails
  ///
  /// In en, this message translates to:
  /// **'Failed to disconnect'**
  String get iotDemoErrorDisconnect;

  /// Error when sending a command fails
  ///
  /// In en, this message translates to:
  /// **'Failed to send command'**
  String get iotDemoErrorCommand;

  /// Toggle state when device is on
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get iotDemoStateOn;

  /// Toggle state when device is off
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get iotDemoStateOff;

  /// Label for device numeric value (thermostat/sensor)
  ///
  /// In en, this message translates to:
  /// **'Current value: {value}'**
  String iotDemoCurrentValue(String value);

  /// Shown when user enters a value outside the allowed range
  ///
  /// In en, this message translates to:
  /// **'Value must be between {min} and {max}'**
  String iotDemoSetValueOutOfRange(String min, String max);

  /// Shown when the value field is not a valid number
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get iotDemoSetValueInvalidNumber;

  /// Title for the add device dialog
  ///
  /// In en, this message translates to:
  /// **'Add device'**
  String get iotDemoAddDevice;

  /// Hint for the device name field
  ///
  /// In en, this message translates to:
  /// **'Device name'**
  String get iotDemoAddDeviceNameHint;

  /// Error when name is empty
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get iotDemoAddDeviceNameRequired;

  /// Error when name exceeds max length
  ///
  /// In en, this message translates to:
  /// **'Name must be at most {max} characters'**
  String iotDemoAddDeviceNameTooLong(String max);

  /// Hint for the device type dropdown
  ///
  /// In en, this message translates to:
  /// **'Device type'**
  String get iotDemoAddDeviceTypeHint;

  /// Label for thermostat/sensor initial value
  ///
  /// In en, this message translates to:
  /// **'Initial value: {value}'**
  String iotDemoAddDeviceInitialValue(String value);

  /// Tooltip for the add device button
  ///
  /// In en, this message translates to:
  /// **'Add device'**
  String get iotDemoAddDeviceTooltip;

  /// Error when adding a device fails
  ///
  /// In en, this message translates to:
  /// **'Failed to add device'**
  String get iotDemoErrorAdd;

  /// Filter option to show all devices
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get iotDemoFilterAll;

  /// Filter option to show only devices with toggle on
  ///
  /// In en, this message translates to:
  /// **'On only'**
  String get iotDemoFilterOnOnly;

  /// Filter option to show only devices with toggle off
  ///
  /// In en, this message translates to:
  /// **'Off only'**
  String get iotDemoFilterOffOnly;

  /// IoT demo hub Cloud tab label
  ///
  /// In en, this message translates to:
  /// **'Cloud'**
  String get iotDemoHubTabCloud;

  /// IoT demo hub BLE tab label
  ///
  /// In en, this message translates to:
  /// **'BLE'**
  String get iotDemoHubTabBle;

  /// BLE status card title
  ///
  /// In en, this message translates to:
  /// **'Bluetooth status'**
  String get iotBleStatusTitle;

  /// BLE mock mode toggle label
  ///
  /// In en, this message translates to:
  /// **'Mock'**
  String get iotBleMockModeLabel;

  /// BLE real mode toggle label
  ///
  /// In en, this message translates to:
  /// **'Real'**
  String get iotBleRealModeLabel;

  /// Banner when platform cannot use real BLE
  ///
  /// In en, this message translates to:
  /// **'Real BLE is only available on Android and iOS. Mock mode is used on this platform.'**
  String get iotBlePlatformMockOnly;

  /// BLE adapter state unknown
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get iotBleAdapterUnknown;

  /// BLE scan section title
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get iotBleScanTitle;

  /// BLE scan timeout option
  ///
  /// In en, this message translates to:
  /// **'10 seconds'**
  String get iotBleScanTimeout10;

  /// BLE scan timeout option
  ///
  /// In en, this message translates to:
  /// **'30 seconds'**
  String get iotBleScanTimeout30;

  /// BLE scan timeout option
  ///
  /// In en, this message translates to:
  /// **'60 seconds'**
  String get iotBleScanTimeout60;

  /// Start BLE scan button
  ///
  /// In en, this message translates to:
  /// **'Start scan'**
  String get iotBleStartScan;

  /// Stop BLE scan button
  ///
  /// In en, this message translates to:
  /// **'Stop scan'**
  String get iotBleStopScan;

  /// Empty BLE device list
  ///
  /// In en, this message translates to:
  /// **'No devices found. Start a scan to discover mock peripherals.'**
  String get iotBleNoDevices;

  /// BLE device list title
  ///
  /// In en, this message translates to:
  /// **'Discovered devices'**
  String get iotBleDeviceListTitle;

  /// BLE connected panel title
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get iotBleConnectedTitle;

  /// When no BLE device is selected
  ///
  /// In en, this message translates to:
  /// **'No device selected'**
  String get iotBleNoDeviceSelected;

  /// Connect to BLE device
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get iotBleConnect;

  /// Disconnect BLE device
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get iotBleDisconnect;

  /// Reconnect BLE device
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get iotBleReconnect;

  /// BLE services explorer title
  ///
  /// In en, this message translates to:
  /// **'GATT services'**
  String get iotBleServicesTitle;

  /// Empty services list
  ///
  /// In en, this message translates to:
  /// **'No services discovered yet'**
  String get iotBleNoServices;

  /// Characteristic count subtitle
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No characteristics} =1{1 characteristic} other{{count} characteristics}}'**
  String iotBleCharacteristicCount(int count);

  /// BLE characteristics explorer title
  ///
  /// In en, this message translates to:
  /// **'Characteristics'**
  String get iotBleCharacteristicsTitle;

  /// BLE read write panel title
  ///
  /// In en, this message translates to:
  /// **'Read / write'**
  String get iotBleReadWriteTitle;

  /// Toggle hex encoding for BLE writes
  ///
  /// In en, this message translates to:
  /// **'Hex mode'**
  String get iotBleHexMode;

  /// Last read BLE value label
  ///
  /// In en, this message translates to:
  /// **'Last value'**
  String get iotBleLastValue;

  /// BLE write field hint
  ///
  /// In en, this message translates to:
  /// **'Value to write'**
  String get iotBleWriteHint;

  /// Read characteristic button
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get iotBleRead;

  /// Write characteristic button
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get iotBleWrite;

  /// Write without response button
  ///
  /// In en, this message translates to:
  /// **'Write (no response)'**
  String get iotBleWriteNoResponse;

  /// Subscribe to notifications
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get iotBleSubscribe;

  /// BLE event log title
  ///
  /// In en, this message translates to:
  /// **'Event log'**
  String get iotBleEventLogTitle;

  /// Clear BLE event log
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get iotBleClearLog;

  /// Empty BLE log
  ///
  /// In en, this message translates to:
  /// **'No events yet'**
  String get iotBleLogEmpty;

  /// Classic Bluetooth section title
  ///
  /// In en, this message translates to:
  /// **'Bluetooth Classic (mock)'**
  String get iotBleClassicTitle;

  /// Classic BT limitation copy
  ///
  /// In en, this message translates to:
  /// **'Real RFCOMM is deferred. This section demonstrates a mock paired-device chat on all platforms.'**
  String get iotBleClassicLimitation;

  /// Classic BT message field
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get iotBleClassicMessageHint;

  /// Send classic BT message
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get iotBleClassicSend;

  /// BLE initialize error
  ///
  /// In en, this message translates to:
  /// **'Failed to initialize BLE'**
  String get iotBleErrorInitialize;

  /// BLE permission error
  ///
  /// In en, this message translates to:
  /// **'Bluetooth permission denied'**
  String get iotBleErrorPermissionDenied;

  /// BLE disabled error
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is disabled'**
  String get iotBleErrorBluetoothDisabled;

  /// BLE scan error
  ///
  /// In en, this message translates to:
  /// **'Scan failed'**
  String get iotBleErrorScan;

  /// BLE connect error
  ///
  /// In en, this message translates to:
  /// **'Connection failed'**
  String get iotBleErrorConnect;

  /// BLE disconnect error
  ///
  /// In en, this message translates to:
  /// **'Disconnect failed'**
  String get iotBleErrorDisconnect;

  /// BLE discover error
  ///
  /// In en, this message translates to:
  /// **'Service discovery failed'**
  String get iotBleErrorDiscover;

  /// BLE read error
  ///
  /// In en, this message translates to:
  /// **'Read failed'**
  String get iotBleErrorRead;

  /// BLE write error
  ///
  /// In en, this message translates to:
  /// **'Write failed'**
  String get iotBleErrorWrite;

  /// BLE subscribe error
  ///
  /// In en, this message translates to:
  /// **'Subscribe failed'**
  String get iotBleErrorSubscribe;

  /// BLE unsupported platform error
  ///
  /// In en, this message translates to:
  /// **'BLE not supported on this platform'**
  String get iotBleErrorUnsupportedPlatform;

  /// BLE characteristic not found error
  ///
  /// In en, this message translates to:
  /// **'Characteristic not found'**
  String get iotBleErrorCharacteristicNotFound;

  /// Tooltip for navigating to the IoT demo page
  ///
  /// In en, this message translates to:
  /// **'Open IoT Demo'**
  String get openIotDemoTooltip;

  /// Tooltip for navigating to the simulated realtime market demo
  ///
  /// In en, this message translates to:
  /// **'Open realtime market demo'**
  String get openRealtimeMarketTooltip;

  /// Section title for all search results
  ///
  /// In en, this message translates to:
  /// **'ALL RESULTS'**
  String get searchAllResultsSectionTitle;

  /// Error message when search results fail to load
  ///
  /// In en, this message translates to:
  /// **'Error loading results'**
  String get searchErrorLoadingResults;

  /// Message when search returns no results
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get searchNoResultsFound;

  /// Button label to see more profile content
  ///
  /// In en, this message translates to:
  /// **'SEE MORE'**
  String get profileSeeMore;

  /// Tooltip for more options
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreTooltip;

  /// Title of the whiteboard page
  ///
  /// In en, this message translates to:
  /// **'Whiteboard'**
  String get whiteboardPageTitle;

  /// Empty state when a topic has no vocabulary words
  ///
  /// In en, this message translates to:
  /// **'No words'**
  String get playlearnNoWords;

  /// Empty state when there are no playlearn topics
  ///
  /// In en, this message translates to:
  /// **'No topics'**
  String get playlearnNoTopics;

  /// Default label for retry button in empty state
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get commonEmptyStateTryAgain;

  /// Shown when there is no cached profile data
  ///
  /// In en, this message translates to:
  /// **'No cached profile'**
  String get profileNoCachedProfile;

  /// Profile is cached but sync time and size cannot be shown (missing or invalid metadata)
  ///
  /// In en, this message translates to:
  /// **'Cached profile (details unavailable)'**
  String get profileCachedProfileDetailsUnavailable;

  /// Label for photo in logged-out header
  ///
  /// In en, this message translates to:
  /// **'photo'**
  String get loggedOutPhotoLabel;

  /// Snackbar shown when Firebase session is invalidated after token refresh failure
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please sign in again.'**
  String get sessionExpiredMessage;

  /// Title for the Supabase authentication page
  ///
  /// In en, this message translates to:
  /// **'Supabase Auth'**
  String get supabaseAuthTitle;

  /// Sign in button on Supabase auth page
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get supabaseAuthSignIn;

  /// Sign up button on Supabase auth page
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get supabaseAuthSignUp;

  /// Sign out button on Supabase auth page
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get supabaseAuthSignOut;

  /// Email field label on Supabase auth page
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get supabaseAuthEmailLabel;

  /// Password field label on Supabase auth page
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get supabaseAuthPasswordLabel;

  /// Hint for minimum password length on Supabase auth page
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get supabaseAuthPasswordMinLength;

  /// Display name field label on Supabase sign up form
  ///
  /// In en, this message translates to:
  /// **'Display name (optional)'**
  String get supabaseAuthDisplayNameLabel;

  /// Message when Supabase URL or anon key is missing
  ///
  /// In en, this message translates to:
  /// **'Supabase is not configured. Add SUPABASE_URL and SUPABASE_ANON_KEY to secrets or environment.'**
  String get supabaseAuthNotConfigured;

  /// Error when sign in fails due to invalid credentials
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password'**
  String get supabaseAuthErrorInvalidCredentials;

  /// Error when email format is invalid (e.g. sign up validation)
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get supabaseAuthErrorInvalidEmail;

  /// Error when a network failure occurs during auth
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your connection.'**
  String get supabaseAuthErrorNetwork;

  /// Error when sign up fails due to password too short
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get supabaseAuthErrorWeakPassword;

  /// Error when sign up fails because email is already registered
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists. Try signing in.'**
  String get supabaseAuthErrorUserAlreadyExists;

  /// Shown when user is signed in with Supabase
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String supabaseAuthSignedInAs(String email);

  /// Settings section title for integrations (e.g. Supabase)
  ///
  /// In en, this message translates to:
  /// **'Integrations'**
  String get settingsIntegrationsSection;

  /// Settings link label to open Supabase auth page
  ///
  /// In en, this message translates to:
  /// **'Supabase Auth'**
  String get settingsSupabaseAuth;

  /// Common affirmative label
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYes;

  /// Common negative label
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNo;

  /// Button label on Example page to open the IAP demo
  ///
  /// In en, this message translates to:
  /// **'In-app purchases (IAP) demo'**
  String get exampleIapDemoButton;

  /// Title for the IAP demo page
  ///
  /// In en, this message translates to:
  /// **'In-App Purchases'**
  String get iapDemoPageTitle;

  /// Disclaimer text shown on the IAP demo page
  ///
  /// In en, this message translates to:
  /// **'Store IAP demo. Real purchases require App Store / Play sandbox testing. For emulator/simulator, use the simulated flow.'**
  String get iapDemoDisclaimer;

  /// Label for toggling between fake and real store repositories
  ///
  /// In en, this message translates to:
  /// **'Use simulated purchases'**
  String get iapDemoUseFakeRepoLabel;

  /// Label for the forced outcome demo control
  ///
  /// In en, this message translates to:
  /// **'Force outcome'**
  String get iapDemoForceOutcomeLabel;

  /// Section title for entitlements summary
  ///
  /// In en, this message translates to:
  /// **'Entitlements'**
  String get iapDemoEntitlementsTitle;

  /// Label for consumable credits balance
  ///
  /// In en, this message translates to:
  /// **'Credits'**
  String get iapDemoCreditsLabel;

  /// Label for non-consumable entitlement
  ///
  /// In en, this message translates to:
  /// **'Premium owned'**
  String get iapDemoPremiumLabel;

  /// Label for subscription entitlement
  ///
  /// In en, this message translates to:
  /// **'Subscription active'**
  String get iapDemoSubscriptionLabel;

  /// Label for subscription expiry value
  ///
  /// In en, this message translates to:
  /// **'Subscription expiry'**
  String get iapDemoSubscriptionExpiryLabel;

  /// Button label to restore purchases
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get iapDemoRestoreButton;

  /// Section title for the product list
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get iapDemoProductsTitle;

  /// Title for consumable products section
  ///
  /// In en, this message translates to:
  /// **'Consumables'**
  String get iapDemoConsumablesTitle;

  /// Title for non-consumable products section
  ///
  /// In en, this message translates to:
  /// **'Non-consumables'**
  String get iapDemoNonConsumablesTitle;

  /// Title for subscription products section
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get iapDemoSubscriptionsTitle;

  /// Label for displaying the last purchase result
  ///
  /// In en, this message translates to:
  /// **'Last result'**
  String get iapDemoLastResultLabel;

  /// Buy button label prefix
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get iapDemoBuyButton;

  /// Shown when no products are available
  ///
  /// In en, this message translates to:
  /// **'No products found.'**
  String get iapDemoNoProductsFound;

  /// Example page entry to the dentist case study demo
  ///
  /// In en, this message translates to:
  /// **'Case study demo (dentist)'**
  String get exampleCaseStudyDemoButton;

  /// No description provided for @caseStudyDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Case study demo'**
  String get caseStudyDemoTitle;

  /// No description provided for @caseStudyDemoNewCase.
  ///
  /// In en, this message translates to:
  /// **'New case'**
  String get caseStudyDemoNewCase;

  /// No description provided for @caseStudyDemoHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get caseStudyDemoHistory;

  /// No description provided for @caseStudyDemoSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get caseStudyDemoSettings;

  /// No description provided for @caseStudyDemoMetadataTitle.
  ///
  /// In en, this message translates to:
  /// **'Case details'**
  String get caseStudyDemoMetadataTitle;

  /// No description provided for @caseStudyDoctorNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Doctor name'**
  String get caseStudyDoctorNameLabel;

  /// No description provided for @caseStudyCaseTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Case type'**
  String get caseStudyCaseTypeLabel;

  /// No description provided for @caseStudyNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get caseStudyNotesLabel;

  /// No description provided for @caseStudyContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get caseStudyContinue;

  /// No description provided for @caseStudyCaseTypeImplant.
  ///
  /// In en, this message translates to:
  /// **'Implant'**
  String get caseStudyCaseTypeImplant;

  /// No description provided for @caseStudyCaseTypeOrtho.
  ///
  /// In en, this message translates to:
  /// **'Orthodontics'**
  String get caseStudyCaseTypeOrtho;

  /// No description provided for @caseStudyCaseTypeCosmetic.
  ///
  /// In en, this message translates to:
  /// **'Cosmetic'**
  String get caseStudyCaseTypeCosmetic;

  /// No description provided for @caseStudyCaseTypeGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get caseStudyCaseTypeGeneral;

  /// No description provided for @caseStudyRecordTitle.
  ///
  /// In en, this message translates to:
  /// **'Record responses'**
  String get caseStudyRecordTitle;

  /// No description provided for @caseStudyQuestionProgress.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String caseStudyQuestionProgress(int current, int total);

  /// No description provided for @caseStudyPickVideoCamera.
  ///
  /// In en, this message translates to:
  /// **'Record video'**
  String get caseStudyPickVideoCamera;

  /// No description provided for @caseStudyPickVideoGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get caseStudyPickVideoGallery;

  /// No description provided for @caseStudyNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get caseStudyNext;

  /// No description provided for @caseStudyGoToReview.
  ///
  /// In en, this message translates to:
  /// **'Continue to review'**
  String get caseStudyGoToReview;

  /// No description provided for @caseStudyBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get caseStudyBack;

  /// No description provided for @caseStudyReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review & submit'**
  String get caseStudyReviewTitle;

  /// No description provided for @caseStudySubmit.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get caseStudySubmit;

  /// No description provided for @caseStudyAbandon.
  ///
  /// In en, this message translates to:
  /// **'Abandon case'**
  String get caseStudyAbandon;

  /// No description provided for @caseStudyAbandonConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Discard this case and delete any recorded clips for it?'**
  String get caseStudyAbandonConfirmBody;

  /// No description provided for @caseStudyDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete case?'**
  String get caseStudyDeleteDialogTitle;

  /// No description provided for @caseStudyDeleteDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Delete this case permanently? This cannot be undone.'**
  String get caseStudyDeleteDialogBody;

  /// No description provided for @caseStudyUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading…'**
  String get caseStudyUploading;

  /// No description provided for @caseStudyDataModeLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'Local only'**
  String get caseStudyDataModeLocalOnly;

  /// No description provided for @caseStudyDataModeSupabase.
  ///
  /// In en, this message translates to:
  /// **'Supabase'**
  String get caseStudyDataModeSupabase;

  /// No description provided for @caseStudyHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Submitted cases'**
  String get caseStudyHistoryTitle;

  /// No description provided for @caseStudyHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No submitted cases yet.'**
  String get caseStudyHistoryEmpty;

  /// No description provided for @caseStudyHistoryDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Case detail'**
  String get caseStudyHistoryDetailTitle;

  /// No description provided for @caseStudySubmittedAt.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get caseStudySubmittedAt;

  /// No description provided for @caseStudyVideoMissing.
  ///
  /// In en, this message translates to:
  /// **'Video file missing'**
  String get caseStudyVideoMissing;

  /// No description provided for @caseStudyErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get caseStudyErrorGeneric;

  /// No description provided for @caseStudyHistoryDetailNotFound.
  ///
  /// In en, this message translates to:
  /// **'This case was not found. It may have been removed or you may not have access.'**
  String get caseStudyHistoryDetailNotFound;

  /// No description provided for @caseStudyHistoryDetailUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not load this case. Check your connection and try again.'**
  String get caseStudyHistoryDetailUnavailable;

  /// No description provided for @caseStudySubmitLocalHistoryFailed.
  ///
  /// In en, this message translates to:
  /// **'Your case was saved in the cloud, but this device could not update local history. Use “Retry saving on this device” below, or open History to see cloud submissions.'**
  String get caseStudySubmitLocalHistoryFailed;

  /// No description provided for @caseStudyRetryLocalSave.
  ///
  /// In en, this message translates to:
  /// **'Retry saving on this device'**
  String get caseStudyRetryLocalSave;

  /// No description provided for @caseStudyRefreshDetailTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get caseStudyRefreshDetailTooltip;

  /// No description provided for @caseStudySignedUrlsRefreshHint.
  ///
  /// In en, this message translates to:
  /// **'Clip playback uses temporary links (about 24 hours). Pull down or tap refresh if a video stops working.'**
  String get caseStudySignedUrlsRefreshHint;

  /// No description provided for @caseStudyQuestion1.
  ///
  /// In en, this message translates to:
  /// **'Introduce the patient and chief complaint.'**
  String get caseStudyQuestion1;

  /// No description provided for @caseStudyQuestion2.
  ///
  /// In en, this message translates to:
  /// **'Describe relevant medical history.'**
  String get caseStudyQuestion2;

  /// No description provided for @caseStudyQuestion3.
  ///
  /// In en, this message translates to:
  /// **'Show extra-oral examination findings.'**
  String get caseStudyQuestion3;

  /// No description provided for @caseStudyQuestion4.
  ///
  /// In en, this message translates to:
  /// **'Show intra-oral examination findings.'**
  String get caseStudyQuestion4;

  /// No description provided for @caseStudyQuestion5.
  ///
  /// In en, this message translates to:
  /// **'Explain radiographic findings.'**
  String get caseStudyQuestion5;

  /// No description provided for @caseStudyQuestion6.
  ///
  /// In en, this message translates to:
  /// **'Walk through diagnosis and problem list.'**
  String get caseStudyQuestion6;

  /// No description provided for @caseStudyQuestion7.
  ///
  /// In en, this message translates to:
  /// **'Describe treatment options discussed.'**
  String get caseStudyQuestion7;

  /// No description provided for @caseStudyQuestion8.
  ///
  /// In en, this message translates to:
  /// **'Detail the chosen treatment plan.'**
  String get caseStudyQuestion8;

  /// No description provided for @caseStudyQuestion9.
  ///
  /// In en, this message translates to:
  /// **'Show immediate post-operative status.'**
  String get caseStudyQuestion9;

  /// No description provided for @caseStudyQuestion10.
  ///
  /// In en, this message translates to:
  /// **'Summarize follow-up and prognosis.'**
  String get caseStudyQuestion10;

  /// Staff demo admin section title for flagged entries count
  ///
  /// In en, this message translates to:
  /// **'Flagged ({count})'**
  String staffDemoAdminFlagged(int count);

  /// Staff demo admin when no flagged time entries exist
  ///
  /// In en, this message translates to:
  /// **'No flagged entries found.'**
  String get staffDemoAdminNoFlagged;

  /// Staff demo admin heading for recent time entries list
  ///
  /// In en, this message translates to:
  /// **'Recent time entries ({count})'**
  String staffDemoAdminRecentEntries(int count);

  /// Staff demo admin helper text for Firestore seed documents
  ///
  /// In en, this message translates to:
  /// **'Seeding reminders: create staffDemoProfiles (user uid), staffDemoSites (site id), and staffDemoShifts (shift id) documents in Firestore for full demo coverage.'**
  String get staffDemoAdminSeedingReminder;

  /// Title for the staff app demo admin page
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get staffDemoAdminTitle;

  /// Label for selecting assignable staff in staff demo messaging
  ///
  /// In en, this message translates to:
  /// **'Assign to staff'**
  String get staffDemoAssignToStaffLabel;

  /// Default body text for composing a shift assignment message in staff demo
  ///
  /// In en, this message translates to:
  /// **'Your shift starts at 10:00. Please meet at the warehouse.'**
  String get staffDemoComposeDefaultShiftBody;

  /// Label for manual recipient user id field in staff demo compose dialog
  ///
  /// In en, this message translates to:
  /// **'Recipient userId'**
  String get staffDemoComposeRecipientUserId;

  /// Primary action to open compose flow for shift assignment in staff demo
  ///
  /// In en, this message translates to:
  /// **'Send shift assignment'**
  String get staffDemoComposeSendShiftAssignment;

  /// Error when staff assignee list fails to load in staff demo compose dialog
  ///
  /// In en, this message translates to:
  /// **'Failed to load staff list.'**
  String get staffDemoComposeStaffListFailed;

  /// Error when staff list fails with exception details in staff demo compose dialog
  ///
  /// In en, this message translates to:
  /// **'Failed to load staff list.\n{details}'**
  String staffDemoComposeStaffListFailedWithDetails(String details);

  /// Title of the staff demo shift assignment compose dialog
  ///
  /// In en, this message translates to:
  /// **'Send shift assignment'**
  String get staffDemoComposeTitle;

  /// Snack bar when staff demo content download URL cannot be resolved
  ///
  /// In en, this message translates to:
  /// **'Could not load file URL.'**
  String get staffDemoContentCouldNotLoadUrl;

  /// Empty state for staff demo published content list
  ///
  /// In en, this message translates to:
  /// **'No content yet.'**
  String get staffDemoContentEmpty;

  /// Error text when staff demo content list fails to load
  ///
  /// In en, this message translates to:
  /// **'Failed to load content.'**
  String get staffDemoContentFailedToOpenItem;

  /// Title for the staff app demo content page
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get staffDemoContentTitle;

  /// Greeting on staff demo dashboard with display name
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String staffDemoDashboardHello(String name);

  /// Message when staff demo profile exists but is inactive
  ///
  /// In en, this message translates to:
  /// **'This staff demo profile is inactive.'**
  String get staffDemoDashboardInactiveProfile;

  /// Intro copy on staff demo home tab
  ///
  /// In en, this message translates to:
  /// **'Use the bottom tabs to navigate the demo. Accounting flow starts with Timeclock.'**
  String get staffDemoDashboardIntro;

  /// Placeholder while staff demo profile is loading
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get staffDemoDashboardLoading;

  /// Message when no staff demo profile document exists for the signed-in user
  ///
  /// In en, this message translates to:
  /// **'No staff demo profile found for this user. Seed a staffDemoProfiles document keyed by this user\'s Firebase Auth uid in Firestore.'**
  String get staffDemoDashboardNoProfile;

  /// Title for the staff app demo dashboard (home) tab
  ///
  /// In en, this message translates to:
  /// **'Staff demo'**
  String get staffDemoDashboardTitle;

  /// Validation error when site is missing on staff demo manager report form
  ///
  /// In en, this message translates to:
  /// **'Site ID is required.'**
  String get staffDemoFormsErrorSiteRequired;

  /// Section title for manager report form in staff demo
  ///
  /// In en, this message translates to:
  /// **'Manager report'**
  String get staffDemoFormsManagerReport;

  /// Label for notes field on staff demo manager report form
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get staffDemoFormsNotesLabel;

  /// Button to submit weekly availability in staff demo forms
  ///
  /// In en, this message translates to:
  /// **'Submit availability'**
  String get staffDemoFormsSubmitAvailability;

  /// Button to submit manager report in staff demo forms
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get staffDemoFormsSubmitReport;

  /// Generic success banner after staff demo form submit when kind is unknown
  ///
  /// In en, this message translates to:
  /// **'Submitted.'**
  String get staffDemoFormsSubmitted;

  /// Success banner after availability submit in staff demo forms
  ///
  /// In en, this message translates to:
  /// **'Availability submitted'**
  String get staffDemoFormsSuccessAvailability;

  /// Success banner after manager report submit in staff demo forms
  ///
  /// In en, this message translates to:
  /// **'Manager report submitted'**
  String get staffDemoFormsSuccessManagerReport;

  /// Title for the staff app demo forms page
  ///
  /// In en, this message translates to:
  /// **'Forms'**
  String get staffDemoFormsTitle;

  /// Section title for weekly availability in staff demo forms
  ///
  /// In en, this message translates to:
  /// **'Weekly availability'**
  String get staffDemoFormsWeeklyAvailability;

  /// Empty inbox state in staff demo messages tab
  ///
  /// In en, this message translates to:
  /// **'No messages yet.'**
  String get staffDemoMessagesEmpty;

  /// Error when Firestore inbox subscription fails in staff demo messages
  ///
  /// In en, this message translates to:
  /// **'Failed to load inbox updates.'**
  String get staffDemoMessagesErrorInboxLoadFailed;

  /// Title for the staff app demo messages page
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get staffDemoMessagesTitle;

  /// Bottom navigation label for staff demo admin tab
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get staffDemoNavAdmin;

  /// Bottom navigation label for staff demo content tab
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get staffDemoNavContent;

  /// Bottom navigation label for staff demo forms tab
  ///
  /// In en, this message translates to:
  /// **'Forms'**
  String get staffDemoNavForms;

  /// Bottom navigation label for staff demo home tab
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get staffDemoNavHome;

  /// Bottom navigation label for staff demo messages tab
  ///
  /// In en, this message translates to:
  /// **'Msgs'**
  String get staffDemoNavMsgs;

  /// Bottom navigation label for staff demo proof tab
  ///
  /// In en, this message translates to:
  /// **'Proof'**
  String get staffDemoNavProof;

  /// Bottom navigation label for staff demo timeclock tab
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get staffDemoNavTime;

  /// Error when staff demo action requires auth but user id is missing
  ///
  /// In en, this message translates to:
  /// **'Not signed in.'**
  String get staffDemoNotSignedIn;

  /// Generic failure label in staff demo proof status banner
  ///
  /// In en, this message translates to:
  /// **'Failed.'**
  String get staffDemoProofFailed;

  /// Staff demo proof submitted while offline and queued for sync
  ///
  /// In en, this message translates to:
  /// **'Offline: queued for sync when online.'**
  String get staffDemoProofOfflineQueued;

  /// Section title for photo attachments on staff demo proof page
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get staffDemoProofPhotos;

  /// Button to pick a photo from gallery on staff demo proof page
  ///
  /// In en, this message translates to:
  /// **'Pick'**
  String get staffDemoProofPickPhoto;

  /// Label for optional shift id field on staff demo proof submit card
  ///
  /// In en, this message translates to:
  /// **'Shift ID (optional)'**
  String get staffDemoProofShiftIdOptional;

  /// Button to clear signature pad in staff demo proof flow
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get staffDemoProofSignatureClear;

  /// Heading for signature section in staff demo proof flow
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get staffDemoProofSignatureLabel;

  /// Label when signature file has not been saved yet
  ///
  /// In en, this message translates to:
  /// **'Not saved'**
  String get staffDemoProofSignatureNotSaved;

  /// Button to persist signature PNG in staff demo proof flow
  ///
  /// In en, this message translates to:
  /// **'Save signature'**
  String get staffDemoProofSignatureSave;

  /// Label when signature file path is saved in staff demo proof flow
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get staffDemoProofSignatureSaved;

  /// Snack bar when user saves signature without drawing
  ///
  /// In en, this message translates to:
  /// **'Please sign before saving.'**
  String get staffDemoProofSignatureSaveBefore;

  /// Snack bar when signature bytes are saved successfully
  ///
  /// In en, this message translates to:
  /// **'Signature saved.'**
  String get staffDemoProofSignatureSaveSuccess;

  /// Button to submit proof bundle in staff demo
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get staffDemoProofSubmit;

  /// Section title for proof submission card in staff demo
  ///
  /// In en, this message translates to:
  /// **'Submit proof'**
  String get staffDemoProofSubmitProof;

  /// Success banner when proof id is not shown in staff demo
  ///
  /// In en, this message translates to:
  /// **'Submitted proof'**
  String get staffDemoProofSubmittedEmpty;

  /// Success banner including proof document id in staff demo
  ///
  /// In en, this message translates to:
  /// **'Submitted proof {proofId}'**
  String staffDemoProofSubmittedWithId(String proofId);

  /// Button to capture a photo with camera on staff demo proof page
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get staffDemoProofTakePhoto;

  /// Title for the staff app demo proof page
  ///
  /// In en, this message translates to:
  /// **'Proof'**
  String get staffDemoProofTitle;

  /// Helper when staff demo site picker has no Firestore sites
  ///
  /// In en, this message translates to:
  /// **'No sites found in staffDemoSites.'**
  String get staffDemoSitePickerEmpty;

  /// Helper when staff demo site list fails to load
  ///
  /// In en, this message translates to:
  /// **'Failed to load sites.'**
  String get staffDemoSitePickerFailed;

  /// Helper while staff demo site list is loading
  ///
  /// In en, this message translates to:
  /// **'Loading sites...'**
  String get staffDemoSitePickerLoading;

  /// Label for site dropdown in staff demo forms and proof
  ///
  /// In en, this message translates to:
  /// **'Site'**
  String get staffDemoSitePickerLabel;

  /// Generic submitting status used in staff demo proof and forms banners
  ///
  /// In en, this message translates to:
  /// **'Submitting…'**
  String get staffDemoSubmitting;

  /// Button to clock in on staff demo timeclock page
  ///
  /// In en, this message translates to:
  /// **'Clock in'**
  String get staffDemoTimeclockClockIn;

  /// Button to clock out on staff demo timeclock page
  ///
  /// In en, this message translates to:
  /// **'Clock out'**
  String get staffDemoTimeclockClockOut;

  /// Status line when user is clocked in with open entry id
  ///
  /// In en, this message translates to:
  /// **'Status: clocked in ({entryId})'**
  String staffDemoTimeclockClockedInStatus(String entryId);

  /// Status line when user is not clocked in
  ///
  /// In en, this message translates to:
  /// **'Status: clocked out'**
  String get staffDemoTimeclockClockedOutStatus;

  /// Geofence distance readout on staff demo timeclock page
  ///
  /// In en, this message translates to:
  /// **'Distance: {distanceM}m (radius {radiusM}m)'**
  String staffDemoTimeclockDistanceMeters(String distanceM, String radiusM);

  /// Label before JSON flags from last clock action in staff demo timeclock
  ///
  /// In en, this message translates to:
  /// **'Last result flags:'**
  String get staffDemoTimeclockLastResultFlags;

  /// Title for the staff app demo timeclock page
  ///
  /// In en, this message translates to:
  /// **'Timeclock'**
  String get staffDemoTimeclockTitle;

  /// Error body when staff demo content video fails to initialize
  ///
  /// In en, this message translates to:
  /// **'Could not load this video.'**
  String get staffDemoVideoPlayerError;

  /// Primary send action in staff demo dialogs (e.g. shift assignment)
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get staffDemoActionSend;

  /// Label for shift assignment message body field in staff demo
  ///
  /// In en, this message translates to:
  /// **'Message body'**
  String get staffDemoComposeMessageBodyLabel;

  /// Helper text for manual recipient user id in staff demo compose dialog
  ///
  /// In en, this message translates to:
  /// **'Enter a Firebase Auth uid.'**
  String get staffDemoComposeRecipientUserIdHelper;

  /// Inbox list title when message type is empty in staff demo
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get staffDemoInboxMessageFallback;

  /// Button to confirm a shift assignment from inbox in staff demo
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get staffDemoShiftConfirmAction;

  /// Label when shift assignment is already confirmed in staff demo inbox
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get staffDemoShiftConfirmed;

  /// Example hub entry that opens the simulated realtime market demo
  ///
  /// In en, this message translates to:
  /// **'Realtime market demo'**
  String get exampleRealtimeMarketButton;

  /// App bar title for the simulated realtime market demo page
  ///
  /// In en, this message translates to:
  /// **'Realtime market demo'**
  String get realtimeMarketTitle;

  /// Button to reconnect the simulated market feed after an error
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get realtimeMarketRetryButton;

  /// Banner when the UI displays a snapshot loaded from Hive before live updates
  ///
  /// In en, this message translates to:
  /// **'Showing cached data'**
  String get realtimeMarketStaleDataLabel;

  /// Connection pill when the simulated feed is streaming
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get realtimeMarketConnectionLive;

  /// Connection pill while reconnecting the simulated feed
  ///
  /// In en, this message translates to:
  /// **'Reconnecting'**
  String get realtimeMarketConnectionReconnecting;

  /// Connection pill when the feed is offline or errored
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get realtimeMarketConnectionOffline;

  /// Demo-only buy side tab label (no trading)
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get realtimeMarketSideBuy;

  /// Demo-only sell side tab label (no trading)
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get realtimeMarketSideSell;

  /// Section title for bid/ask depth in the realtime market demo
  ///
  /// In en, this message translates to:
  /// **'Order book'**
  String get realtimeMarketOrderBookTitle;

  /// Section title for recent trades list in the realtime market demo
  ///
  /// In en, this message translates to:
  /// **'Recent trades'**
  String get realtimeMarketTradesTitle;

  /// Label before last traded price in the realtime market demo
  ///
  /// In en, this message translates to:
  /// **'Last price'**
  String get realtimeMarketLastPrice;

  /// Section title for the mini price chart in the realtime market demo
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get realtimeMarketChartTitle;

  /// Section title for high/low/volume strip in the realtime market demo
  ///
  /// In en, this message translates to:
  /// **'24h stats'**
  String get realtimeMarketStatsTitle;

  /// Label for the 24 hour high price in the realtime market stats strip
  ///
  /// In en, this message translates to:
  /// **'24h high'**
  String get realtimeMarketStatsHigh24h;

  /// Label for the 24 hour low price in the realtime market stats strip
  ///
  /// In en, this message translates to:
  /// **'24h low'**
  String get realtimeMarketStatsLow24h;

  /// Label for the 24 hour volume in the realtime market stats strip
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get realtimeMarketStatsVolume;

  /// Error message when the realtime market demo fails to initialize
  ///
  /// In en, this message translates to:
  /// **'Could not load market data.'**
  String get realtimeMarketLoadError;

  /// Column header for order book price column
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get realtimeMarketOrderBookColumnPrice;

  /// Column header for order book size/quantity column
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get realtimeMarketOrderBookColumnAmount;

  /// Placeholder when the simulated feed has not produced trades
  ///
  /// In en, this message translates to:
  /// **'No trades yet'**
  String get realtimeMarketTradesEmpty;

  /// Hint under error or empty state for RefreshIndicator affordance
  ///
  /// In en, this message translates to:
  /// **'Pull down to refresh the feed'**
  String get realtimeMarketPullToRefreshHint;

  /// Short disclaimer under the market header
  ///
  /// In en, this message translates to:
  /// **'Simulated data for UI demo only — not a real exchange.'**
  String get realtimeMarketDisclaimer;

  /// App bar title for the certificate pinning developer demo
  ///
  /// In en, this message translates to:
  /// **'Certificate pinning demo'**
  String get certificatePinningDemoTitle;

  /// Shows the configured certificate pinning mode
  ///
  /// In en, this message translates to:
  /// **'Active mode: {mode}'**
  String certificatePinningDemoModeLabel(String mode);

  /// Explains default-disabled pinning and how to enable modes
  ///
  /// In en, this message translates to:
  /// **'Pinning is disabled by default. Demo probes use a local mock validator and do not change Dio TLS. Enable globally with --dart-define=CERT_PINNING_MODE=mockSuccess|mockFailure|real.'**
  String get certificatePinningDemoDisabledHint;

  /// Label above mock scenario dropdown
  ///
  /// In en, this message translates to:
  /// **'Mock scenario'**
  String get certificatePinningDemoScenarioLabel;

  /// Button to run a certificate pin validation probe
  ///
  /// In en, this message translates to:
  /// **'Trigger secure probe'**
  String get certificatePinningDemoProbeButton;

  /// Button to reset mock scenario to validPrimaryPin
  ///
  /// In en, this message translates to:
  /// **'Reset scenario'**
  String get certificatePinningDemoResetButton;

  /// Button to clear developer pinning logs
  ///
  /// In en, this message translates to:
  /// **'Clear logs'**
  String get certificatePinningDemoClearLogsButton;

  /// Initial status before any probe
  ///
  /// In en, this message translates to:
  /// **'Ready. Select a scenario and run a probe.'**
  String get certificatePinningDemoStatusInitial;

  /// Status while pin validation is in progress
  ///
  /// In en, this message translates to:
  /// **'Validating pin…'**
  String get certificatePinningDemoStatusValidating;

  /// Success status including primary or backup match
  ///
  /// In en, this message translates to:
  /// **'Validation succeeded ({matchKind}).'**
  String certificatePinningDemoStatusSuccess(String matchKind);

  /// Section title for pinning log lines
  ///
  /// In en, this message translates to:
  /// **'Developer logs'**
  String get certificatePinningDemoLogsTitle;

  /// Empty state for pinning logs
  ///
  /// In en, this message translates to:
  /// **'No log entries yet.'**
  String get certificatePinningDemoLogsEmpty;

  /// Safe user message for pin mismatch
  ///
  /// In en, this message translates to:
  /// **'Certificate pin did not match. Connection blocked.'**
  String get certificatePinningDemoFailurePinMismatch;

  /// Safe user message for missing pin
  ///
  /// In en, this message translates to:
  /// **'No pin configured for this host.'**
  String get certificatePinningDemoFailureMissingPin;

  /// Safe user message for unsupported host
  ///
  /// In en, this message translates to:
  /// **'Host is not allowed for pinning.'**
  String get certificatePinningDemoFailureUnsupportedHost;

  /// Safe user message for expired certificate scenario
  ///
  /// In en, this message translates to:
  /// **'Certificate appears expired.'**
  String get certificatePinningDemoFailureExpired;

  /// Safe user message for validation timeout
  ///
  /// In en, this message translates to:
  /// **'Certificate validation timed out.'**
  String get certificatePinningDemoFailureTimeout;

  /// Safe user message for malformed certificate
  ///
  /// In en, this message translates to:
  /// **'Certificate data was malformed.'**
  String get certificatePinningDemoFailureMalformed;

  /// Safe user message for network unavailable scenario
  ///
  /// In en, this message translates to:
  /// **'Network unavailable during validation.'**
  String get certificatePinningDemoFailureNetworkUnavailable;

  /// Safe generic validation failure message
  ///
  /// In en, this message translates to:
  /// **'Certificate validation failed.'**
  String get certificatePinningDemoFailureValidation;

  /// Safe unknown failure message
  ///
  /// In en, this message translates to:
  /// **'Something went wrong during validation.'**
  String get certificatePinningDemoFailureUnknown;

  /// Example hub button for certificate pinning demo
  ///
  /// In en, this message translates to:
  /// **'Certificate pinning demo'**
  String get exampleCertificatePinningDemoButton;

  /// Counter overflow tooltip for certificate pinning demo
  ///
  /// In en, this message translates to:
  /// **'Open certificate pinning demo'**
  String get openCertificatePinningDemoTooltip;

  /// Settings section title for analytics consent
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsAnalyticsConsentSectionTitle;

  /// Toggle title for analytics collection consent
  ///
  /// In en, this message translates to:
  /// **'Product analytics'**
  String get settingsAnalyticsConsentTitle;

  /// Explanation under analytics consent toggle
  ///
  /// In en, this message translates to:
  /// **'When enabled, the app may send low-cardinality product events (mode, source, result, variant) after you opt in. Tokens, message content, and identifiers are never included. Default is off.'**
  String get settingsAnalyticsConsentExplanation;

  /// Shown in release builds when analytics DI failed to register
  ///
  /// In en, this message translates to:
  /// **'Analytics consent is temporarily unavailable. Product analytics stay off.'**
  String get settingsAnalyticsUnavailable;

  /// Title for production readiness demo page
  ///
  /// In en, this message translates to:
  /// **'Production readiness'**
  String get productionReadinessPageTitle;

  /// Example hub button for production readiness
  ///
  /// In en, this message translates to:
  /// **'Production readiness'**
  String get exampleProductionReadinessButton;

  /// Label for live vs simulated mode card
  ///
  /// In en, this message translates to:
  /// **'Runtime mode'**
  String get productionReadinessModeLabel;

  /// Live mode badge
  ///
  /// In en, this message translates to:
  /// **'Live Firebase'**
  String get productionReadinessModeLive;

  /// Simulated mode badge
  ///
  /// In en, this message translates to:
  /// **'Simulated'**
  String get productionReadinessModeSimulated;

  /// Consent status card label
  ///
  /// In en, this message translates to:
  /// **'Analytics consent'**
  String get productionReadinessConsentLabel;

  /// Consent enabled status
  ///
  /// In en, this message translates to:
  /// **'Collection enabled'**
  String get productionReadinessConsentOn;

  /// Consent disabled status
  ///
  /// In en, this message translates to:
  /// **'Collection disabled (default)'**
  String get productionReadinessConsentOff;

  /// In-memory analytics event count label
  ///
  /// In en, this message translates to:
  /// **'Local event count'**
  String get productionReadinessEventCountLabel;

  /// Remote Config kill-switch card label
  ///
  /// In en, this message translates to:
  /// **'Release flag'**
  String get productionReadinessReleaseFlagLabel;

  /// Release flag enabled
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get productionReadinessReleaseFlagEnabled;

  /// Release flag disabled
  ///
  /// In en, this message translates to:
  /// **'Disabled (kill-switch)'**
  String get productionReadinessReleaseFlagDisabled;

  /// RC variant label
  ///
  /// In en, this message translates to:
  /// **'Variant'**
  String get productionReadinessVariantLabel;

  /// RC cache vs remote source label
  ///
  /// In en, this message translates to:
  /// **'Config source'**
  String get productionReadinessSourceLabel;

  /// Crashlytics status card label
  ///
  /// In en, this message translates to:
  /// **'Crashlytics'**
  String get productionReadinessCrashlyticsLabel;

  /// Crashlytics available when Firebase is live
  ///
  /// In en, this message translates to:
  /// **'Available (Firebase initialized)'**
  String get productionReadinessCrashlyticsActive;

  /// Crashlytics unavailable status
  ///
  /// In en, this message translates to:
  /// **'Unavailable (simulated / no Firebase)'**
  String get productionReadinessCrashlyticsUnavailable;

  /// Button to emit a sanitized Crashlytics non-fatal test event
  ///
  /// In en, this message translates to:
  /// **'Emit test non-fatal'**
  String get productionReadinessCrashlyticsEmitNonFatalButton;

  /// Label for Crashlytics test non-fatal status
  ///
  /// In en, this message translates to:
  /// **'Test non-fatal status'**
  String get productionReadinessCrashlyticsNonFatalStatusLabel;

  /// No test non-fatal emitted yet
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get productionReadinessCrashlyticsNonFatalIdle;

  /// Test non-fatal in progress
  ///
  /// In en, this message translates to:
  /// **'Recording…'**
  String get productionReadinessCrashlyticsNonFatalRecording;

  /// Simulated mode recorded non-fatal locally
  ///
  /// In en, this message translates to:
  /// **'Recorded locally (simulated)'**
  String get productionReadinessCrashlyticsNonFatalRecordedLocal;

  /// Live mode recorded non-fatal to Crashlytics
  ///
  /// In en, this message translates to:
  /// **'Recorded to Crashlytics'**
  String get productionReadinessCrashlyticsNonFatalRecordedFirebase;

  /// Test non-fatal recording failed
  ///
  /// In en, this message translates to:
  /// **'Recording failed'**
  String get productionReadinessCrashlyticsNonFatalFailed;

  /// FCM diagnostics card title
  ///
  /// In en, this message translates to:
  /// **'Push notifications (FCM)'**
  String get productionReadinessFcmLabel;

  /// Live vs simulated FCM mode label
  ///
  /// In en, this message translates to:
  /// **'FCM mode'**
  String get productionReadinessFcmModeLabel;

  /// Live FCM mode badge
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get productionReadinessFcmModeLive;

  /// Simulated FCM mode badge
  ///
  /// In en, this message translates to:
  /// **'Simulated'**
  String get productionReadinessFcmModeSimulated;

  /// FCM permission status label
  ///
  /// In en, this message translates to:
  /// **'Permission'**
  String get productionReadinessFcmPermissionLabel;

  /// Redacted last message source label
  ///
  /// In en, this message translates to:
  /// **'Last source'**
  String get productionReadinessFcmLastSource;

  /// Whether last message had a title (redacted)
  ///
  /// In en, this message translates to:
  /// **'Has title'**
  String get productionReadinessFcmHasTitle;

  /// Whether last message had a body (redacted)
  ///
  /// In en, this message translates to:
  /// **'Has body'**
  String get productionReadinessFcmHasBody;

  /// Count of data keys on last message
  ///
  /// In en, this message translates to:
  /// **'Data keys'**
  String get productionReadinessFcmDataKeys;

  /// FCM summary when no message yet
  ///
  /// In en, this message translates to:
  /// **'No message received yet'**
  String get productionReadinessFcmNoMessage;

  /// Button to emit simulated FCM payload
  ///
  /// In en, this message translates to:
  /// **'Emit simulated notification'**
  String get productionReadinessEmitSimulatedButton;

  /// Frame timing diagnostics card title
  ///
  /// In en, this message translates to:
  /// **'Frame timing'**
  String get productionReadinessFrameTimingLabel;

  /// Frame timing sample count label
  ///
  /// In en, this message translates to:
  /// **'Samples'**
  String get productionReadinessFrameSampleCount;

  /// 90th percentile frame time label
  ///
  /// In en, this message translates to:
  /// **'P90'**
  String get productionReadinessFrameP90;

  /// 99th percentile frame time label
  ///
  /// In en, this message translates to:
  /// **'P99'**
  String get productionReadinessFrameP99;

  /// Frames slower than one 60fps frame
  ///
  /// In en, this message translates to:
  /// **'Missed >16.7ms'**
  String get productionReadinessFrameMissed;

  /// Banner when remote config kill-switch is off
  ///
  /// In en, this message translates to:
  /// **'Release kill-switch is disabled. Demo features may be off in production.'**
  String get productionReadinessKillSwitchBanner;

  /// Link to settings for sync diagnostics
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get productionReadinessSettingsLink;

  /// Link to native platform showcase demo
  ///
  /// In en, this message translates to:
  /// **'Native platform showcase'**
  String get productionReadinessNativeShowcaseLink;

  /// Example hub button for social feed Flutter judgment guidance demo
  ///
  /// In en, this message translates to:
  /// **'Social feed demo'**
  String get exampleSocialFeedDemoButton;

  /// Social feed demo page title
  ///
  /// In en, this message translates to:
  /// **'Social feed demo'**
  String get socialFeedDemoTitle;

  /// No description provided for @socialFeedDemoEmpty.
  ///
  /// In en, this message translates to:
  /// **'No posts yet'**
  String get socialFeedDemoEmpty;

  /// No description provided for @socialFeedDemoOffline.
  ///
  /// In en, this message translates to:
  /// **'Simulated offline — no cache'**
  String get socialFeedDemoOffline;

  /// No description provided for @socialFeedDemoMalformed.
  ///
  /// In en, this message translates to:
  /// **'Malformed feed payload'**
  String get socialFeedDemoMalformed;

  /// No description provided for @socialFeedDemoPageError.
  ///
  /// In en, this message translates to:
  /// **'Could not load more posts'**
  String get socialFeedDemoPageError;

  /// No description provided for @socialFeedDemoRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get socialFeedDemoRetry;

  /// No description provided for @socialFeedDemoUnknownError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get socialFeedDemoUnknownError;

  /// No description provided for @socialFeedDemoLiked.
  ///
  /// In en, this message translates to:
  /// **'Liked'**
  String get socialFeedDemoLiked;

  /// No description provided for @socialFeedDemoNotLiked.
  ///
  /// In en, this message translates to:
  /// **'Not liked'**
  String get socialFeedDemoNotLiked;

  /// No description provided for @socialFeedDemoComment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get socialFeedDemoComment;

  /// No description provided for @socialFeedDemoSubmitComment.
  ///
  /// In en, this message translates to:
  /// **'Submit comment'**
  String get socialFeedDemoSubmitComment;

  /// No description provided for @socialFeedDemoCommentsHeading.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get socialFeedDemoCommentsHeading;

  /// No description provided for @socialFeedDemoNoComments.
  ///
  /// In en, this message translates to:
  /// **'No comments yet'**
  String get socialFeedDemoNoComments;

  /// No description provided for @socialFeedDemoPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get socialFeedDemoPending;

  /// No description provided for @socialFeedDemoMutationRejected.
  ///
  /// In en, this message translates to:
  /// **'Action rejected'**
  String get socialFeedDemoMutationRejected;

  /// No description provided for @socialFeedDemoSimulatedOffline.
  ///
  /// In en, this message translates to:
  /// **'Simulated offline'**
  String get socialFeedDemoSimulatedOffline;

  /// No description provided for @socialFeedDemoSimulatedOnline.
  ///
  /// In en, this message translates to:
  /// **'Simulated online'**
  String get socialFeedDemoSimulatedOnline;

  /// No description provided for @socialFeedDemoStaleCache.
  ///
  /// In en, this message translates to:
  /// **'Cached data ({minutes} min old)'**
  String socialFeedDemoStaleCache(int minutes);

  /// No description provided for @socialFeedDemoPendingCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 pending action} other{{count} pending actions}}'**
  String socialFeedDemoPendingCount(int count);

  /// No description provided for @socialFeedDemoNeedsAttentionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 needs attention} other{{count} need attention}}'**
  String socialFeedDemoNeedsAttentionCount(int count);

  /// No description provided for @socialFeedDemoReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting realtime…'**
  String get socialFeedDemoReconnecting;

  /// No description provided for @socialFeedDemoNewPosts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new post} other{{count} new posts}}'**
  String socialFeedDemoNewPosts(int count);

  /// No description provided for @socialFeedDemoScenarioTitle.
  ///
  /// In en, this message translates to:
  /// **'Scenario controls (simulated)'**
  String get socialFeedDemoScenarioTitle;

  /// No description provided for @socialFeedDemoEmitNewPosts.
  ///
  /// In en, this message translates to:
  /// **'Emit 3 new posts'**
  String get socialFeedDemoEmitNewPosts;

  /// No description provided for @socialFeedDemoReset.
  ///
  /// In en, this message translates to:
  /// **'Reset current viewer demo'**
  String get socialFeedDemoReset;

  /// No description provided for @socialFeedDemoResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset viewer demo?'**
  String get socialFeedDemoResetTitle;

  /// No description provided for @socialFeedDemoResetBody.
  ///
  /// In en, this message translates to:
  /// **'Clears cache and queue for {viewer} only.'**
  String socialFeedDemoResetBody(String viewer);

  /// No description provided for @socialFeedDemoCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get socialFeedDemoCancel;

  /// No description provided for @socialFeedDemoConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get socialFeedDemoConfirm;

  /// Example hub button for secure messaging Rust FFI demo
  ///
  /// In en, this message translates to:
  /// **'Secure messaging demo'**
  String get exampleSecureMessagingDemoButton;

  /// Secure messaging demo page title
  ///
  /// In en, this message translates to:
  /// **'Secure messaging demo'**
  String get secureMessagingDemoTitle;

  /// Security limitation banner for secure messaging demo
  ///
  /// In en, this message translates to:
  /// **'Demo only: AES key is process-ephemeral. Ciphertext cannot be decrypted after restart. Not production messaging security.'**
  String get secureMessagingDemoSecurityWarning;

  /// Shown when Rust secure core cannot load (e.g. web)
  ///
  /// In en, this message translates to:
  /// **'Native core unavailable on this platform'**
  String get secureMessagingDemoUnavailable;

  /// Shows native core version string
  ///
  /// In en, this message translates to:
  /// **'Core version: {version}'**
  String secureMessagingDemoVersionLabel(String version);

  /// Plaintext input label
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get secureMessagingDemoPlaintextLabel;

  /// Encrypt action
  ///
  /// In en, this message translates to:
  /// **'Encrypt'**
  String get secureMessagingDemoEncryptButton;

  /// Decrypt action
  ///
  /// In en, this message translates to:
  /// **'Decrypt'**
  String get secureMessagingDemoDecryptButton;

  /// Reset demo form
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get secureMessagingDemoResetButton;

  /// Shown when decrypt recovers exact plaintext
  ///
  /// In en, this message translates to:
  /// **'Round trip matched'**
  String get secureMessagingDemoSuccessLabel;

  /// Invalid plaintext error
  ///
  /// In en, this message translates to:
  /// **'Enter a non-empty message'**
  String get secureMessagingDemoErrorInvalidInput;

  /// Malformed envelope error
  ///
  /// In en, this message translates to:
  /// **'Ciphertext is malformed'**
  String get secureMessagingDemoErrorMalformed;

  /// GCM auth failure
  ///
  /// In en, this message translates to:
  /// **'Authentication failed'**
  String get secureMessagingDemoErrorAuthFailed;

  /// Unsupported format version
  ///
  /// In en, this message translates to:
  /// **'Unsupported envelope version'**
  String get secureMessagingDemoErrorUnsupportedVersion;

  /// Internal native failure
  ///
  /// In en, this message translates to:
  /// **'Native core error'**
  String get secureMessagingDemoErrorInternal;

  /// Round-trip mismatch
  ///
  /// In en, this message translates to:
  /// **'Recovered plaintext did not match'**
  String get secureMessagingDemoErrorMismatch;

  /// No description provided for @exampleWeatherDemoButton.
  ///
  /// In en, this message translates to:
  /// **'Weather Demo'**
  String get exampleWeatherDemoButton;

  /// No description provided for @exampleNotesDemoButton.
  ///
  /// In en, this message translates to:
  /// **'Notes Demo'**
  String get exampleNotesDemoButton;

  /// No description provided for @weatherDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get weatherDemoTitle;

  /// No description provided for @weatherDemoCityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get weatherDemoCityLabel;

  /// No description provided for @weatherDemoCityHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Berlin'**
  String get weatherDemoCityHint;

  /// No description provided for @weatherDemoSearchButton.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get weatherDemoSearchButton;

  /// No description provided for @weatherDemoIdleHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a city to see live weather.'**
  String get weatherDemoIdleHint;

  /// No description provided for @weatherDemoRetryButton.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get weatherDemoRetryButton;

  /// No description provided for @weatherDemoWindLabel.
  ///
  /// In en, this message translates to:
  /// **'Wind: {speed} km/h'**
  String weatherDemoWindLabel(String speed);

  /// No description provided for @weatherDemoHourlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Next hours'**
  String get weatherDemoHourlyTitle;

  /// No description provided for @weatherDemoAttribution.
  ///
  /// In en, this message translates to:
  /// **'Weather data by Open-Meteo.com'**
  String get weatherDemoAttribution;

  /// No description provided for @notesDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesDemoTitle;

  /// No description provided for @notesDemoEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notes yet.'**
  String get notesDemoEmpty;

  /// No description provided for @notesDemoCreateButton.
  ///
  /// In en, this message translates to:
  /// **'Create note'**
  String get notesDemoCreateButton;

  /// No description provided for @notesDemoCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get notesDemoCreateTitle;

  /// No description provided for @notesDemoEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit note'**
  String get notesDemoEditTitle;

  /// No description provided for @notesDemoTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get notesDemoTitleLabel;

  /// No description provided for @notesDemoBodyLabel.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get notesDemoBodyLabel;

  /// No description provided for @notesDemoCancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get notesDemoCancelButton;

  /// No description provided for @notesDemoSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get notesDemoSaveButton;

  /// No description provided for @notesDemoNoBody.
  ///
  /// In en, this message translates to:
  /// **'(No body)'**
  String get notesDemoNoBody;

  /// Button label for opening the AI Decision Workbench demo
  ///
  /// In en, this message translates to:
  /// **'AI Decision Workbench'**
  String get exampleAiDecisionDemoButton;

  /// Button label for opening the Online Therapy demo
  ///
  /// In en, this message translates to:
  /// **'Online Therapy Demo'**
  String get exampleOnlineTherapyDemoButton;

  /// Button label for opening the Staff App demo
  ///
  /// In en, this message translates to:
  /// **'Staff App Demo'**
  String get exampleStaffAppDemoButton;

  /// Tooltip for opening the Online Therapy demo from the home overflow menu
  ///
  /// In en, this message translates to:
  /// **'Open Online Therapy Demo'**
  String get openOnlineTherapyDemoTooltip;

  /// App bar title for the Online Therapy demo
  ///
  /// In en, this message translates to:
  /// **'Online Therapy Demo'**
  String get onlineTherapyDemoTitle;

  /// Heading above role selection on the Online Therapy landing page
  ///
  /// In en, this message translates to:
  /// **'Choose role'**
  String get onlineTherapyDemoChooseRole;

  /// List tile title for the client role flow
  ///
  /// In en, this message translates to:
  /// **'Client flow'**
  String get onlineTherapyDemoClientFlow;

  /// List tile title for the therapist role flow
  ///
  /// In en, this message translates to:
  /// **'Therapist flow'**
  String get onlineTherapyDemoTherapistFlow;

  /// List tile title for the admin role flow
  ///
  /// In en, this message translates to:
  /// **'Admin flow'**
  String get onlineTherapyDemoAdminFlow;

  /// App bar title for the AI Decision Workbench
  ///
  /// In en, this message translates to:
  /// **'AI Decision Workbench'**
  String get aiDecisionDemoTitle;

  /// Section header for the suggested starting demos
  ///
  /// In en, this message translates to:
  /// **'Start here'**
  String get exampleInterviewSpineSection;

  /// Section header for additional feature demos
  ///
  /// In en, this message translates to:
  /// **'More demos'**
  String get exampleDepthDemosSection;

  /// Section header for archived demos
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get exampleArchiveDemosSection;

  /// Skeleton placeholder pair label while market data loads
  ///
  /// In en, this message translates to:
  /// **'BTC/USDT'**
  String get realtimeMarketSkeletonPairLabel;

  /// Skeleton placeholder price while market data loads
  ///
  /// In en, this message translates to:
  /// **'12,345.67'**
  String get realtimeMarketSkeletonPricePlaceholder;

  /// No description provided for @carrierLineTitle.
  ///
  /// In en, this message translates to:
  /// **'Business phone line (demo)'**
  String get carrierLineTitle;

  /// No description provided for @carrierLineIntro.
  ///
  /// In en, this message translates to:
  /// **'Synthetic activity and simulated connection only. Not carrier calling, SMS, provisioning, or push-backend registration. Cubit + local Hive; shared FcmMessagingService is composed for P1 push UI.'**
  String get carrierLineIntro;

  /// No description provided for @carrierLineSimulatedBadge.
  ///
  /// In en, this message translates to:
  /// **'Simulated connection'**
  String get carrierLineSimulatedBadge;

  /// No description provided for @carrierLineConnectionConnected.
  ///
  /// In en, this message translates to:
  /// **'Realtime connected (demo)'**
  String get carrierLineConnectionConnected;

  /// No description provided for @carrierLineConnectionConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting (demo)…'**
  String get carrierLineConnectionConnecting;

  /// No description provided for @carrierLineConnectionDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Realtime offline (demo)'**
  String get carrierLineConnectionDisconnected;

  /// No description provided for @carrierLineConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Realtime error (demo)'**
  String get carrierLineConnectionError;

  /// No description provided for @carrierLineConnectButton.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get carrierLineConnectButton;

  /// No description provided for @carrierLineDisconnectButton.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get carrierLineDisconnectButton;

  /// No description provided for @carrierLineStatusSection.
  ///
  /// In en, this message translates to:
  /// **'Line status (fixture)'**
  String get carrierLineStatusSection;

  /// No description provided for @carrierLineEsimTitle.
  ///
  /// In en, this message translates to:
  /// **'eSIM'**
  String get carrierLineEsimTitle;

  /// No description provided for @carrierLinePortingTitle.
  ///
  /// In en, this message translates to:
  /// **'Porting'**
  String get carrierLinePortingTitle;

  /// No description provided for @carrierLineBillingTitle.
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get carrierLineBillingTitle;

  /// No description provided for @carrierLineEsimDetailFallback.
  ///
  /// In en, this message translates to:
  /// **'Fixture: eSIM installed · demo only'**
  String get carrierLineEsimDetailFallback;

  /// No description provided for @carrierLinePortingDetailFallback.
  ///
  /// In en, this message translates to:
  /// **'Fixture: port-in pending · demo only'**
  String get carrierLinePortingDetailFallback;

  /// No description provided for @carrierLineBillingDetailFallback.
  ///
  /// In en, this message translates to:
  /// **'Fixture: payment method needs attention · demo only'**
  String get carrierLineBillingDetailFallback;

  /// No description provided for @carrierLineStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get carrierLineStatusUnknown;

  /// No description provided for @carrierLineStatusPending.
  ///
  /// In en, this message translates to:
  /// **'pending'**
  String get carrierLineStatusPending;

  /// No description provided for @carrierLineStatusActive.
  ///
  /// In en, this message translates to:
  /// **'active'**
  String get carrierLineStatusActive;

  /// No description provided for @carrierLineStatusAttention.
  ///
  /// In en, this message translates to:
  /// **'attention'**
  String get carrierLineStatusAttention;

  /// No description provided for @carrierLineStatusBlocked.
  ///
  /// In en, this message translates to:
  /// **'blocked'**
  String get carrierLineStatusBlocked;

  /// No description provided for @carrierLinePushComposedNote.
  ///
  /// In en, this message translates to:
  /// **'Push: composes shared FcmMessagingService. Interactive registration deferred to P1.'**
  String get carrierLinePushComposedNote;

  /// No description provided for @carrierLineInboxSection.
  ///
  /// In en, this message translates to:
  /// **'Activity (local-only)'**
  String get carrierLineInboxSection;

  /// No description provided for @carrierLineInboxEmpty.
  ///
  /// In en, this message translates to:
  /// **'No local activity. Seed runs once on first open.'**
  String get carrierLineInboxEmpty;

  /// No description provided for @carrierLineInboxKindCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get carrierLineInboxKindCall;

  /// No description provided for @carrierLineInboxKindMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get carrierLineInboxKindMessage;

  /// No description provided for @carrierLineMarkReadTooltip.
  ///
  /// In en, this message translates to:
  /// **'Mark read'**
  String get carrierLineMarkReadTooltip;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'tr',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
