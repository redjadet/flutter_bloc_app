// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get onlineTherapyAdminVerified => 'Verified';

  @override
  String get onlineTherapyAdminUnverified => 'Unverified';

  @override
  String get onlineTherapyAdminVerify => 'Verify';

  @override
  String get onlineTherapyAdminRevoke => 'Revoke verification';

  @override
  String get onlineTherapyAdminNoCandidates => 'No therapists to review';

  @override
  String get onlineTherapyAdminNoEvents => 'No audit events yet';

  @override
  String get onlineTherapyAdminDenied => 'Administrator access is required';

  @override
  String get onlineTherapyAdminLoadFailed =>
      'Couldn’t load or update the administrator view';

  @override
  String get onlineTherapyAdminAuditBookingCreated => 'Appointment booked';

  @override
  String get onlineTherapyAdminAuditBookingCancelled => 'Appointment cancelled';

  @override
  String get onlineTherapyAdminAuditVerificationChanged =>
      'Therapist verification changed';

  @override
  String get onlineTherapyConnectedTitle => 'Connected booking demo';

  @override
  String get onlineTherapyConnectedUnavailable =>
      'Connected booking needs a configured demo backend and Supabase sign-in';

  @override
  String get onlineTherapyConnectedLoadFailed =>
      'Couldn’t load or update bookings. Try again';

  @override
  String get onlineTherapyConnectedDate => 'Availability date (UTC)';

  @override
  String get onlineTherapyConnectedNoSlots =>
      'No available times for this date';

  @override
  String get onlineTherapyConnectedNoAppointments => 'No appointments yet';

  @override
  String get onlineTherapyConnectedMessages => 'Messages';

  @override
  String get onlineTherapyConnectedMessagesEmpty => 'No messages yet.';

  @override
  String get onlineTherapyConnectedMessagesUnavailable =>
      'Messages for this appointment are unavailable.';

  @override
  String get onlineTherapyConnectedMessagesLoadFailed =>
      'Couldn’t load messages. Try again.';

  @override
  String get onlineTherapyConnectedMessageSendFailed =>
      'Sending couldn’t be confirmed. Try again.';

  @override
  String get onlineTherapyConnectedMessageRejected =>
      'Couldn’t send the message. Check the text and try again.';

  @override
  String get onlineTherapyConnectedMessageInput => 'Write a message';

  @override
  String get onlineTherapyConnectedMessageOwn => 'You';

  @override
  String get onlineTherapyConnectedMessageDiscard => 'Discard draft';

  @override
  String get onlineTherapyConnectedMessageSent => 'Message sent.';

  @override
  String get autoLabel => 'Auto';

  @override
  String get pausedLabel => 'Paused';

  @override
  String nextAutoDecrementIn(int s) {
    return 'Next auto-decrement in: ${s}s';
  }

  @override
  String get autoDecrementPaused => 'Auto-decrement paused';

  @override
  String get lastChangedLabel => 'Last changed:';

  @override
  String get appTitle => 'Flutter BLoC App';

  @override
  String get homeTitle => 'Home';

  @override
  String get pushCountLabel => 'Current count:';

  @override
  String get incrementTooltip => 'Increment';

  @override
  String get decrementTooltip => 'Decrement';

  @override
  String get loadErrorMessage => 'Failed to load saved counter';

  @override
  String get saveErrorMessage => 'Failed to save counter';

  @override
  String get startAutoHint => 'Tap + to start auto-decrement';

  @override
  String get cannotGoBelowZero => 'Count cannot go below 0';

  @override
  String get openExampleTooltip => 'Open example page';

  @override
  String get openCaseStudyDemoTooltip => 'Open dentist case study demo';

  @override
  String get openCalculatorTooltip => 'Open payment calculator';

  @override
  String get examplePageTitle => 'Feature demos';

  @override
  String get examplePageDescription =>
      'Explore core workflows, native integrations, and smaller feature demos. Start with Counter, Todo, Chat, and Settings.';

  @override
  String get exampleBackButtonLabel => 'Back to counter';

  @override
  String get exampleNativeInfoButton => 'Fetch native info';

  @override
  String get exampleNativeInfoTitle => 'Platform info';

  @override
  String get exampleNativeInfoError => 'Unable to fetch native platform info.';

  @override
  String get exampleNativeInfoDialogTitle => 'Platform details';

  @override
  String get exampleNativeInfoDialogPlatformLabel => 'Platform';

  @override
  String get exampleNativeInfoDialogVersionLabel => 'Version';

  @override
  String get exampleNativeInfoDialogManufacturerLabel => 'Manufacturer';

  @override
  String get exampleNativeInfoDialogModelLabel => 'Model';

  @override
  String get exampleNativeInfoDialogBatteryLabel => 'Battery level';

  @override
  String get exampleDialogCloseButton => 'Close';

  @override
  String get exampleRunIsolatesButton => 'Run isolate samples';

  @override
  String get exampleIsolateParallelPending => 'Running parallel tasks...';

  @override
  String exampleIsolateFibonacciLabel(int input, int value) {
    return 'Fibonacci($input) = $value';
  }

  @override
  String exampleIsolateParallelComplete(String values, int milliseconds) {
    return 'Parallel doubled values: $values (completed in $milliseconds ms)';
  }

  @override
  String get calculatorTitle => 'Payment calculator';

  @override
  String get calculatorSummaryHeader => 'Payment summary';

  @override
  String get calculatorResultLabel => 'Result';

  @override
  String get calculatorSubtotalLabel => 'Subtotal';

  @override
  String calculatorTaxLabel(String rate) {
    return 'Tax ($rate)';
  }

  @override
  String calculatorTipLabel(String rate) {
    return 'Tip ($rate)';
  }

  @override
  String get calculatorTotalLabel => 'Amount to collect';

  @override
  String get calculatorTaxPresetsLabel => 'Tax presets';

  @override
  String get calculatorCustomTaxLabel => 'Custom tax';

  @override
  String get calculatorCustomTaxDialogTitle => 'Custom tax';

  @override
  String get calculatorCustomTaxFieldLabel => 'Tax percentage';

  @override
  String get calculatorResetTax => 'Reset tax';

  @override
  String get calculatorTipRateLabel => 'Tip presets';

  @override
  String get calculatorCustomTipLabel => 'Custom tip';

  @override
  String get calculatorResetTip => 'Clear tip';

  @override
  String get calculatorCustomTipDialogTitle => 'Custom tip';

  @override
  String get calculatorCustomTipFieldLabel => 'Tip percentage';

  @override
  String get calculatorCancel => 'Cancel';

  @override
  String get calculatorApply => 'Apply';

  @override
  String get calculatorKeypadHeader => 'Keypad';

  @override
  String get calculatorClearLabel => 'Clear';

  @override
  String get calculatorBackspace => 'Backspace';

  @override
  String get calculatorPercentCommand => 'Percent';

  @override
  String get calculatorToggleSign => 'Toggle sign';

  @override
  String get calculatorDecimalPointLabel => 'Decimal point';

  @override
  String get calculatorErrorTitle => 'Error';

  @override
  String get calculatorErrorDivisionByZero => 'Cannot divide by zero';

  @override
  String get calculatorErrorInvalidResult => 'Result is not a valid number';

  @override
  String get calculatorErrorNonPositiveTotal =>
      'Total must be greater than zero';

  @override
  String get calculatorEquals => 'Charge total';

  @override
  String get calculatorPaymentTitle => 'Payment summary';

  @override
  String get calculatorNewCalculation => 'New calculation';

  @override
  String get settingsBiometricPrompt => 'Authenticate to open Settings';

  @override
  String get settingsBiometricFailed => 'Couldn\'t verify your identity.';

  @override
  String get settingsBiometricUnavailable =>
      'Biometric authentication isn\'t available on web. Opening Settings anyway.';

  @override
  String get openChartsTooltip => 'Open charts';

  @override
  String get openGraphqlTooltip => 'Explore GraphQL sample';

  @override
  String get openSettingsTooltip => 'Open settings';

  @override
  String get settingsPageTitle => 'Settings';

  @override
  String get settingsThrowTestException => 'Throw Test Exception';

  @override
  String get accountSectionTitle => 'Account';

  @override
  String accountSignedInAs(String name) {
    return 'Signed in as $name';
  }

  @override
  String get accountSignedOutLabel => 'Not signed in.';

  @override
  String get accountSignInButton => 'Sign in';

  @override
  String get accountManageButton => 'Manage account';

  @override
  String get accountGuestLabel => 'Using guest account';

  @override
  String get accountGuestDescription =>
      'You are signed in anonymously. Create an account to sync your data across devices.';

  @override
  String get accountUpgradeButton => 'Create or link account';

  @override
  String get themeSectionTitle => 'Appearance';

  @override
  String get themeModeSystem => 'System default';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get languageSectionTitle => 'Language';

  @override
  String get languageSystemDefault => 'Use device language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageGerman => 'Deutsch';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageArabic => 'العربية';

  @override
  String get appInfoSectionTitle => 'App info';

  @override
  String get settingsRemoteConfigSectionTitle => 'Remote config';

  @override
  String get settingsRemoteConfigStatusIdle => 'Waiting for first fetch';

  @override
  String get settingsRemoteConfigStatusLoading => 'Loading latest values...';

  @override
  String get settingsRemoteConfigStatusLoaded => 'Latest values loaded';

  @override
  String get settingsRemoteConfigStatusError => 'Failed to load remote config';

  @override
  String get settingsRemoteConfigErrorLabel => 'Last error';

  @override
  String get remoteConfigAwesomeFeatureEnabled => 'Awesome feature is enabled';

  @override
  String get settingsRemoteConfigFlagLabel => 'Awesome feature flag';

  @override
  String get settingsRemoteConfigFlagEnabled => 'Enabled';

  @override
  String get settingsRemoteConfigFlagDisabled => 'Disabled';

  @override
  String get settingsRemoteConfigTestValueLabel => 'Test value';

  @override
  String get settingsRemoteConfigTestValueEmpty => 'Not set';

  @override
  String get settingsRemoteConfigRetryButton => 'Retry fetch';

  @override
  String get settingsRemoteConfigClearCacheButton => 'Clear config cache';

  @override
  String get settingsSyncDiagnosticsTitle => 'Sync diagnostics';

  @override
  String get settingsSyncDiagnosticsEmpty => 'No sync runs recorded yet.';

  @override
  String settingsSyncLastRunLabel(String timestamp) {
    return 'Last run: $timestamp';
  }

  @override
  String settingsSyncOperationsLabel(int processed, int failed) {
    return 'Ops: $processed processed, $failed failed';
  }

  @override
  String settingsSyncPendingLabel(int count) {
    return 'Pending at start: $count';
  }

  @override
  String settingsSyncPrunedLabel(int count) {
    return 'Pruned: $count';
  }

  @override
  String settingsSyncDurationLabel(int ms) {
    return 'Duration: ${ms}ms';
  }

  @override
  String get settingsSyncHistoryTitle => 'Recent sync runs';

  @override
  String get settingsGraphqlCacheSectionTitle => 'GraphQL cache';

  @override
  String get settingsGraphqlCacheDescription =>
      'Clear the cached countries/continents used by the GraphQL demo. Fresh data will be fetched on next load.';

  @override
  String get settingsGraphqlCacheClearButton => 'Clear GraphQL cache';

  @override
  String get settingsGraphqlCacheClearedMessage => 'GraphQL cache cleared';

  @override
  String get settingsGraphqlCacheErrorMessage =>
      'Couldn\'t clear GraphQL cache';

  @override
  String get settingsProfileCacheSectionTitle => 'Profile cache';

  @override
  String get settingsProfileCacheDescription =>
      'Clear the locally cached profile snapshot used to render the profile screen offline.';

  @override
  String get settingsProfileCacheClearButton => 'Clear profile cache';

  @override
  String get settingsProfileCacheClearedMessage => 'Profile cache cleared';

  @override
  String get settingsProfileCacheErrorMessage =>
      'Couldn\'t clear profile cache';

  @override
  String settingsDiagnosticsLastSyncedAt(
    String formattedDate,
    String formattedTime,
  ) {
    return 'Last synced: $formattedDate $formattedTime';
  }

  @override
  String settingsDiagnosticsCacheSizeKb(int kilobytes) {
    return 'Cache size: $kilobytes KB';
  }

  @override
  String settingsDiagnosticsDataSource(String name) {
    return 'Source: $name';
  }

  @override
  String get networkRetryingSnackBarMessage => 'Retrying…';

  @override
  String get appInfoVersionLabel => 'Version';

  @override
  String get appInfoBuildNumberLabel => 'Build number';

  @override
  String get appInfoLoadingLabel => 'Loading app info...';

  @override
  String get appInfoLoadErrorLabel => 'Failed to load app info.';

  @override
  String get appInfoRetryButtonLabel => 'Retry';

  @override
  String get openChatTooltip => 'Chat with AI';

  @override
  String get openGenuiDemoTooltip => 'GenUI Demo';

  @override
  String get openGoogleMapsTooltip => 'Open Google/Apple Maps demo';

  @override
  String get openWhiteboardTooltip => 'Open Whiteboard';

  @override
  String get openMarkdownEditorTooltip => 'Open Markdown Editor';

  @override
  String get openTodoTooltip => 'Open Todo List';

  @override
  String get openWalletconnectAuthTooltip => 'Connect Wallet';

  @override
  String get chatPageTitle => 'AI Chat';

  @override
  String get chatTransportSupabase => 'Supabase';

  @override
  String get chatTransportDirect => 'Direct';

  @override
  String get chatTransportSupabaseSemanticsLabel =>
      'Supabase. Chat replies use the Supabase Edge proxy; Hugging Face runs on the server.';

  @override
  String get chatTransportDirectSemanticsLabel =>
      'Direct. This app calls Hugging Face directly for chat replies.';

  @override
  String get chatTransportRenderOrchestration => 'Orchestration';

  @override
  String get chatTransportRenderOrchestrationSemanticsLabel =>
      'Orchestration. Chat replies use your FastAPI Cloud service, which routes to Hugging Face.';

  @override
  String get chatFastApiCloudBadgeLabel => 'FastAPI Cloud';

  @override
  String get chatFastApiCloudBadgeSemanticsLabel =>
      'FastAPI Cloud. Orchestration is running on FastAPI Cloud.';

  @override
  String get chatModelAuto => 'Auto';

  @override
  String get chatRenderStrictMode =>
      'FastAPI Cloud demo strict mode is on; fallthrough is disabled.';

  @override
  String get chatAuthRefreshRequired =>
      'Sign in again to continue using the FastAPI Cloud chat demo.';

  @override
  String get chatSessionEnded =>
      'Your session ended. Start a new chat after signing in.';

  @override
  String get chatSwitchAccount =>
      'Switch account to refresh credentials for the FastAPI Cloud chat demo.';

  @override
  String get chatTokenMissing =>
      'Hugging Face token is missing. Check your connection and try again.';

  @override
  String get chatOrchestrationTooltip =>
      'Uses server-side routing between models when Auto is selected.';

  @override
  String get chatOfflineBadgeLabel => 'Offline';

  @override
  String get chatOfflineBadgeSemanticsLabel =>
      'Offline. Messages will sync when you\'re back online.';

  @override
  String get chatInputHint => 'Ask the assistant anything...';

  @override
  String get searchHint => 'Search...';

  @override
  String get retryButtonLabel => 'TRY AGAIN';

  @override
  String get featureLoadError =>
      'Unable to load this feature. Please try again.';

  @override
  String get chatSendButton => 'Send message';

  @override
  String get chatEmptyState => 'Start the conversation by sending a message.';

  @override
  String get chatModelLabel => 'Model';

  @override
  String get chatModelGptOss20b => 'GPT-OSS-20B';

  @override
  String get chatModelGptOss120b => 'GPT-OSS-120B';

  @override
  String get chatHistoryShowTooltip => 'Show history';

  @override
  String get chatHistoryHideTooltip => 'Hide history';

  @override
  String get chatHistoryPanelTitle => 'Conversation history';

  @override
  String get chatHistoryStartNew => 'Start new conversation';

  @override
  String get chatHistoryClearAll => 'Delete history';

  @override
  String get chatHistoryDeleteConversation => 'Delete conversation';

  @override
  String get chatHistoryClearAllWarning =>
      'This will permanently delete all stored conversations.';

  @override
  String get chatMessageStatusPending => 'Pending sync';

  @override
  String get chatMessageStatusSyncing => 'Syncing…';

  @override
  String get chatMessageStatusOffline => 'Offline — will send when connected';

  @override
  String get registerTitle => 'Register';

  @override
  String get registerFullNameLabel => 'Full name';

  @override
  String get registerFullNameHint => 'Jane Doe';

  @override
  String get registerEmailLabel => 'Email address';

  @override
  String get registerEmailHint => 'jane.doe@example.com';

  @override
  String get registerPhoneLabel => 'Phone number';

  @override
  String get registerPhoneHint => '5551234567';

  @override
  String get registerCountryPickerTitle => 'Choose your country code';

  @override
  String get registerPasswordLabel => 'Password';

  @override
  String get registerPasswordHint => 'Create password';

  @override
  String get registerConfirmPasswordLabel => 'Confirm password';

  @override
  String get registerConfirmPasswordHint => 'Re-enter password';

  @override
  String get registerSubmitButton => 'Next';

  @override
  String get registerDialogTitle => 'Registration complete';

  @override
  String registerDialogMessage(String name) {
    return 'Welcome aboard, $name!';
  }

  @override
  String get registerDialogOk => 'OK';

  @override
  String get registerFullNameEmptyError => 'Please enter your full name';

  @override
  String get registerFullNameTooShortError =>
      'Name must be at least 2 characters';

  @override
  String get registerEmailEmptyError => 'Please enter your email';

  @override
  String get registerEmailInvalidError => 'Please enter a valid email';

  @override
  String get registerPasswordEmptyError => 'Please enter your password';

  @override
  String get registerPasswordTooShortError =>
      'Password must be at least 8 characters';

  @override
  String get registerPasswordLettersAndNumbersError =>
      'Use letters and numbers';

  @override
  String get registerPasswordWhitespaceError => 'Password can’t contain spaces';

  @override
  String get registerTermsCheckboxPrefix => 'I have read and agree to the ';

  @override
  String get registerTermsCheckboxSuffix => '.';

  @override
  String get registerTermsLinkLabel => 'Terms & Conditions';

  @override
  String get registerTermsError => 'Please accept the terms to continue';

  @override
  String get registerTermsDialogTitle => 'Terms & Conditions';

  @override
  String get registerTermsDialogBody =>
      'By creating an account, you agree to use this app responsibly, respect other users, and comply with all applicable laws. You consent to our privacy policy, acknowledge that service availability may change, and accept that your account may be suspended for misuse or violations of these terms.';

  @override
  String get registerTermsAcceptButton => 'Accept';

  @override
  String get registerTermsRejectButton => 'Cancel';

  @override
  String get registerTermsPrompt =>
      'Please review and accept the terms before continuing.';

  @override
  String get registerTermsButtonLabel => 'Read terms & conditions';

  @override
  String get registerTermsSheetTitle => 'Terms & Conditions';

  @override
  String get registerTermsSheetBody =>
      'These terms outline the acceptable use of this demo application. By continuing, you agree to handle your account responsibly, protect your credentials, and comply with any applicable laws. The content provided is illustrative only and may change without notice. If you do not agree to these terms, please discontinue the registration process.';

  @override
  String get registerTermsDialogAcknowledge => 'I have read the terms';

  @override
  String get registerTermsCheckboxLabel => 'I accept the Terms & Conditions';

  @override
  String get registerTermsCheckboxDisabledHint =>
      'Read the terms before accepting them.';

  @override
  String get registerTermsNotAcceptedError =>
      'You must accept the terms to continue.';

  @override
  String get registerConfirmPasswordEmptyError =>
      'Please confirm your password';

  @override
  String get registerConfirmPasswordMismatchError => 'Passwords do not match';

  @override
  String get registerPhoneEmptyError => 'Please enter your phone number';

  @override
  String get registerPhoneInvalidError => 'Enter 6-15 digits';

  @override
  String get profilePageTitle => 'Profile';

  @override
  String get anonymousSignInButton => 'Continue as guest';

  @override
  String get anonymousSignInDescription =>
      'You can explore the app without creating an account. You can upgrade later from Settings.';

  @override
  String get anonymousSignInFailed =>
      'Couldn\'t start guest session. Please try again.';

  @override
  String get anonymousUpgradeHint =>
      'You\'re currently using a guest session. Sign in to keep your data across installs and devices.';

  @override
  String get authErrorInvalidEmail =>
      'The email address appears to be malformed.';

  @override
  String get authErrorUserDisabled =>
      'This account has been disabled. Contact support for help.';

  @override
  String get authErrorUserNotFound =>
      'We couldn\'t find an account with those details.';

  @override
  String get authErrorWrongPassword =>
      'The password is incorrect. Check it and try again.';

  @override
  String get authErrorEmailInUse =>
      'That email is already linked to another account.';

  @override
  String get authErrorOperationNotAllowed =>
      'This sign-in method is currently disabled. Please try a different option.';

  @override
  String get authErrorWeakPassword =>
      'Choose a stronger password before continuing.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Please sign in again to complete this action.';

  @override
  String get authErrorCredentialInUse =>
      'Those credentials are already associated with another account.';

  @override
  String get authErrorInvalidCredential =>
      'The provided credentials are invalid or expired.';

  @override
  String get authErrorGeneric =>
      'We couldn\'t complete the request. Please try again.';

  @override
  String get authErrorNetworkRequestFailed =>
      'Check your connection and try again.';

  @override
  String get authErrorTooManyRequests =>
      'Too many attempts. Please wait before trying again.';

  @override
  String chatHistoryDeleteConversationWarning(String title) {
    return 'Delete \"$title\"?';
  }

  @override
  String get cancelButtonLabel => 'Cancel';

  @override
  String get okButtonLabel => 'OK';

  @override
  String get doneButtonLabel => 'Done';

  @override
  String get logoutButtonLabel => 'Logout';

  @override
  String get sendButtonLabel => 'Send';

  @override
  String get retryButtonShortLabel => 'Retry';

  @override
  String get conversationHintLabel => 'Conversation';

  @override
  String get selectAppointmentHintLabel => 'Select appointment';

  @override
  String get cameraLabel => 'Camera';

  @override
  String get microphoneLabel => 'Microphone';

  @override
  String get cameraPermissionGrantedLabel => 'Camera permission granted';

  @override
  String get microphonePermissionGrantedLabel =>
      'Microphone permission granted';

  @override
  String get createSessionButtonLabel => 'Create session';

  @override
  String get joinButtonLabel => 'Join';

  @override
  String get approveButtonLabel => 'Approve';

  @override
  String get bookButtonLabel => 'Book';

  @override
  String get bookedLabel => 'Booked';

  @override
  String get cancelledLabel => 'Cancelled';

  @override
  String get typeMessageHint => 'Type a message…';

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
  String get deleteButtonLabel => 'Delete';

  @override
  String get chatHistoryEmpty => 'No past conversations yet.';

  @override
  String chatHistoryConversationTitle(int index) {
    return 'Conversation $index';
  }

  @override
  String chatHistoryUpdatedAt(String timestamp) {
    return 'Updated $timestamp';
  }

  @override
  String get chartPageTitle => 'Bitcoin Price (USD)';

  @override
  String get chartPageDescription =>
      'Closing price over the past 7 days (powered by CoinGecko)';

  @override
  String get chartPageError => 'Unable to load chart data.';

  @override
  String get chartPageEmpty => 'No chart data available yet.';

  @override
  String get chartZoomToggleLabel => 'Enable pinch zoom';

  @override
  String get chartDataSourceCache => 'Cache';

  @override
  String get chartDataSourceSupabaseEdge => 'Supabase (Edge)';

  @override
  String get chartDataSourceSupabaseTables => 'Supabase (Tables)';

  @override
  String get chartDataSourceFirebaseCloud => 'Firebase (Cloud)';

  @override
  String get chartDataSourceFirebaseFirestore => 'Firebase (Firestore)';

  @override
  String get chartDataSourceRemote => 'Remote';

  @override
  String get graphqlSampleTitle => 'GraphQL Countries';

  @override
  String get graphqlSampleFilterLabel => 'Filter by continent';

  @override
  String get graphqlSampleAllContinents => 'All continents';

  @override
  String get graphqlSampleErrorTitle => 'Something went wrong';

  @override
  String get graphqlSampleGenericError =>
      'We couldn\'t load countries right now.';

  @override
  String get graphqlSampleRetryButton => 'Try again';

  @override
  String get graphqlSampleEmpty => 'No countries matched the selected filters.';

  @override
  String get graphqlSampleCapitalLabel => 'Capital';

  @override
  String get graphqlSampleCurrencyLabel => 'Currency';

  @override
  String get graphqlSampleNetworkError =>
      'Network error. Check your connection and try again.';

  @override
  String get graphqlSampleInvalidRequestError =>
      'The request was rejected. Try a different filter.';

  @override
  String get graphqlSampleServerError =>
      'The service is unavailable right now. Please try again later.';

  @override
  String get graphqlSampleDataError =>
      'We received an unexpected response. Please try again.';

  @override
  String get graphqlSampleDataSourceCache => 'Cache';

  @override
  String get graphqlSampleDataSourceSupabaseEdge => 'Supabase (Edge)';

  @override
  String get graphqlSampleDataSourceSupabaseTables => 'Supabase (Tables)';

  @override
  String get graphqlSampleDataSourceRemote => 'Remote';

  @override
  String get exampleWebsocketButton => 'Open WebSocket demo';

  @override
  String get exampleEventBusDemoButton => 'Open Event Bus demo';

  @override
  String get exampleNativePlatformShowcaseButton =>
      'Open Native Platform showcase';

  @override
  String get nativePlatformShowcaseTitle => 'Native platform showcase';

  @override
  String get nativePlatformShowcaseIntro =>
      'Flutter runs on many platforms. This page calls Swift, Kotlin, and C/C++ from Dart so you can see how non-Dart code fits behind repositories and channels.';

  @override
  String get nativePlatformShowcaseInteropTitle => 'Live native interop';

  @override
  String get nativePlatformShowcaseInteropSubtitle =>
      'Each row is a real call from Dart into host or native code on this device.';

  @override
  String get nativePlatformShowcaseInteropSwiftLabel =>
      'Dart → Swift (MethodChannel)';

  @override
  String get nativePlatformShowcaseInteropKotlinLabel =>
      'Dart → Kotlin (MethodChannel)';

  @override
  String get nativePlatformShowcaseInteropCppLabel => 'Dart → C/C++ (FFI)';

  @override
  String get nativePlatformShowcaseInteropStatusSuccess => 'Success';

  @override
  String get nativePlatformShowcaseInteropStatusUnavailable =>
      'Unavailable on this platform';

  @override
  String get nativePlatformShowcaseInteropStatusFailed => 'Call failed';

  @override
  String get nativePlatformShowcaseRuntimePlatformLabel => 'Runtime platform';

  @override
  String get nativePlatformShowcaseUiFamilyLabel => 'UI family';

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
      'Native view embedding';

  @override
  String get nativePlatformShowcaseCapabilityNativeViewEmbeddingSummary =>
      'Embed native UI surfaces inside Flutter layouts when widgets are not enough.';

  @override
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerTitle =>
      'Platform packaging';

  @override
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerSummary =>
      'Ship and update platform packages alongside the Flutter bundle.';

  @override
  String get nativePlatformShowcaseCapabilityNativeCodeInteropTitle =>
      'Native code interop';

  @override
  String get nativePlatformShowcaseCapabilityNativeCodeInteropSummary =>
      'Call platform languages behind repositories and platform channels.';

  @override
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsTitle =>
      'Low-level graphics';

  @override
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsSummary =>
      'Reach GPU-backed APIs when Flutter\'s canvas layer needs a boost.';

  @override
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesTitle =>
      'Adaptive gestures';

  @override
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesSummary =>
      'Tune motion, haptics, and navigation to each platform\'s expectations.';

  @override
  String get nativePlatformShowcaseLesson1Title => 'Compose, don\'t replace';

  @override
  String get nativePlatformShowcaseLesson1Body =>
      'Flutter can integrate with native platform views instead of replacing them.';

  @override
  String get nativePlatformShowcaseLesson2Title => 'Decouple design systems';

  @override
  String get nativePlatformShowcaseLesson2Body =>
      'Design systems should be decoupled from core app logic.';

  @override
  String get nativePlatformShowcaseLesson3Title => 'Isolate platform behavior';

  @override
  String get nativePlatformShowcaseLesson3Body =>
      'Platform-specific behaviour should be isolated, not scattered across widgets.';

  @override
  String get nativePlatformShowcaseLesson4Title => 'Abstract native interop';

  @override
  String get nativePlatformShowcaseLesson4Body =>
      'Native interop should sit behind abstractions so the app remains testable.';

  @override
  String get nativePlatformShowcaseLoadError =>
      'Could not load platform showcase data.';

  @override
  String get nativePlatformShowcaseRetry => 'Try again';

  @override
  String get nativePlatformShowcaseTelemetryTitle => 'Native telemetry stream';

  @override
  String get nativePlatformShowcaseTelemetrySubtitle =>
      'High-frequency native samples are aggregated off the main thread and delivered as bounded EventChannel events.';

  @override
  String get nativePlatformShowcaseTelemetryWaiting =>
      'Waiting for native telemetry…';

  @override
  String get nativePlatformShowcaseTelemetryUnavailable =>
      'Native telemetry stream unavailable on this platform.';

  @override
  String get nativePlatformShowcaseTelemetryFailed =>
      'Native telemetry stream failed.';

  @override
  String get nativePlatformShowcaseTelemetrySourceRateLabel => 'Source rate';

  @override
  String get nativePlatformShowcaseTelemetryDeliveredRateLabel =>
      'Delivered rate';

  @override
  String get nativePlatformShowcaseTelemetrySampleCountLabel =>
      'Samples per event';

  @override
  String get nativePlatformShowcaseTelemetryDroppedCountLabel =>
      'Dropped samples';

  @override
  String get nativePlatformShowcaseTelemetryAverageValueLabel =>
      'Latest average';

  @override
  String get nativePlatformShowcaseTelemetryValueAgeLabel => 'Value age';

  @override
  String get nativePlatformShowcaseTelemetryReceiptAgeLabel => 'Receipt age';

  @override
  String get nativePlatformShowcaseTelemetryValueStale =>
      'Displayed value is stale';

  @override
  String get nativePlatformShowcaseTelemetryValueFresh =>
      'Displayed value is fresh';

  @override
  String get nativePlatformShowcaseTelemetrySourceLive => 'Source is live';

  @override
  String get nativePlatformShowcaseTelemetrySourceQuiet =>
      'Source receipt timed out';

  @override
  String nativePlatformShowcaseTelemetryAgeValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String nativePlatformShowcaseTelemetryRateValue(int rate) {
    return '$rate Hz';
  }

  @override
  String get nativePlatformShowcasePlatformViewTitle => 'Native platform view';

  @override
  String get nativePlatformShowcasePlatformViewBody =>
      'This banner is a real UiKitView or AndroidView hosted by custom Swift/Kotlin factories.';

  @override
  String get nativePlatformShowcasePlatformViewUnavailable =>
      'Native platform view embedding is available on iOS and Android devices.';

  @override
  String get nativePlatformShowcaseActionsTitle => 'Native actions';

  @override
  String get nativePlatformShowcaseActionsSubtitle =>
      'Call host MethodChannel commands for haptics and the system share sheet.';

  @override
  String get nativePlatformShowcaseHapticButton => 'Trigger haptic';

  @override
  String get nativePlatformShowcaseShareButton => 'Share demo text';

  @override
  String get nativePlatformShowcaseShareDemoText =>
      'Hello from Flutter native platform showcase';

  @override
  String get nativePlatformShowcaseActionSuccess => 'Success';

  @override
  String get nativePlatformShowcaseActionFailed => 'Failed';

  @override
  String get nativePlatformShowcaseActionUnavailable => 'Unavailable';

  @override
  String get nativePlatformShowcaseLastActionLabel => 'Last action';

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
  String get eventBusDemoTitle => 'Event Bus demo';

  @override
  String get eventBusDemoIntro =>
      'Simulates decoupled communication: the login panel fires events; home and notification panels listen without referencing each other. Use Event Bus sparingly for app-wide signals — keep screen state in Cubit/BLoC.';

  @override
  String get eventBusDemoLoginPanelTitle => 'Login screen (publisher)';

  @override
  String get eventBusDemoHomePanelTitle => 'Home screen (listener)';

  @override
  String get eventBusDemoNotificationPanelTitle =>
      'Notification service (listener)';

  @override
  String get eventBusDemoUserIdLabel => 'User ID';

  @override
  String get eventBusDemoLoginButton => 'Fire UserLoggedInEvent';

  @override
  String get eventBusDemoLogoutButton => 'Fire UserLoggedOutEvent';

  @override
  String get eventBusDemoHomeWaiting => 'Waiting for UserLoggedInEvent…';

  @override
  String eventBusDemoHomeActive(String userId, int count) {
    return 'User $userId is active. Home refreshed $count time(s).';
  }

  @override
  String get eventBusDemoNotificationIdle => 'Push channel idle.';

  @override
  String eventBusDemoNotificationConnected(String userId) {
    return 'Push connected for user $userId.';
  }

  @override
  String get eventBusDemoGuidance =>
      'Good fits: analytics, toasts, loose module hooks. Avoid: primary UI state and business flows — use Cubit/BLoC instead. Always cancel stream subscriptions in dispose().';

  @override
  String get exampleGoogleMapsButton => 'Open Google/Apple Maps demo';

  @override
  String exampleNativeBatteryLabel(int percent) {
    return 'Battery level: $percent%';
  }

  @override
  String get websocketDemoTitle => 'WebSocket demo';

  @override
  String get websocketDemoWebUnsupported =>
      'The WebSocket demo isn\'t available on web builds yet.';

  @override
  String get websocketReconnectTooltip => 'Reconnect';

  @override
  String get websocketEmptyState =>
      'No messages yet. Send a message to get started.';

  @override
  String get websocketMessageHint => 'Type a message';

  @override
  String get websocketSendButton => 'Send';

  @override
  String websocketStatusConnected(String endpoint) {
    return 'Connected to $endpoint';
  }

  @override
  String websocketStatusConnecting(String endpoint) {
    return 'Connecting to $endpoint...';
  }

  @override
  String websocketErrorLabel(String error) {
    return 'WebSocket error: $error';
  }

  @override
  String get googleMapsPageTitle => 'Maps demo';

  @override
  String get googleMapsPageGenericError =>
      'We couldn\'t load map data right now.';

  @override
  String get googleMapsPageControlsHeading => 'Map controls';

  @override
  String get googleMapsPageMapTypeNormal => 'Show standard map';

  @override
  String get googleMapsPageMapTypeHybrid => 'Show hybrid map';

  @override
  String get googleMapsPageTrafficToggle => 'Show real-time traffic';

  @override
  String get googleMapsPageApiKeyHelp =>
      'Add your Google Maps API keys to the native projects to see live tiles.';

  @override
  String get googleMapsPageEmptyLocations => 'No locations to display yet.';

  @override
  String get googleMapsPageLocationsHeading => 'Featured locations';

  @override
  String get googleMapsPageFocusButton => 'Focus';

  @override
  String get googleMapsPageSelectedBadge => 'Selected';

  @override
  String get googleMapsPageMissingKeyTitle => 'Add a Google Maps API key';

  @override
  String get googleMapsPageMissingKeyDescription =>
      'Update the platform projects with valid Google Maps API keys to use this demo.';

  @override
  String get googleMapsPageUnsupportedDescription =>
      'The Google Maps demo is only available on Android and iOS builds.';

  @override
  String get syncStatusOfflineTitle => 'You\'re offline';

  @override
  String syncStatusOfflineMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: '# changes',
      one: '# change',
      zero: 'your changes',
    );
    return 'We will sync $_temp0 once you\'re back online.';
  }

  @override
  String get syncStatusSyncingTitle => 'Syncing changes';

  @override
  String syncStatusSyncingMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: 'Syncing # changes…',
      one: 'Syncing # change…',
      zero: 'Wrapping up your latest updates.',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusPendingTitle => 'Changes queued';

  @override
  String syncStatusPendingMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: '# changes waiting to sync.',
      one: '# change waiting to sync.',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusDegradedTitle => 'Sync issues detected';

  @override
  String get syncStatusDegradedMessage =>
      'Some data may not be synced. Tap retry to attempt synchronization.';

  @override
  String get backendDisabledTitle => 'Backend disabled';

  @override
  String get backendDisabledMessage =>
      'Running in web no-backend mode. Firebase/Supabase not configured.';

  @override
  String get syncStatusSyncNowButton => 'Sync now';

  @override
  String counterLastSynced(Object timestamp) {
    return 'Last synced: $timestamp';
  }

  @override
  String counterChangeId(Object changeId) {
    return 'Change ID: $changeId';
  }

  @override
  String get syncQueueInspectorButton => 'View sync queue';

  @override
  String get syncQueueInspectorEmpty => 'No pending operations.';

  @override
  String get syncQueueInspectorTitle => 'Pending Sync Operations';

  @override
  String syncQueueInspectorOperation(String entity, int attempts) {
    return 'Entity: $entity, attempts: $attempts';
  }

  @override
  String get exampleTodoListButton => 'Todo List Demo';

  @override
  String get exampleChatListButton => 'Chat List Demo';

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
  String get todoListEditAction => 'Edit';

  @override
  String get todoListCompleteAction => 'Complete';

  @override
  String get todoListUndoAction => 'Mark active';

  @override
  String get todoListDeleteDialogTitle => 'Delete todo?';

  @override
  String todoListDeleteDialogMessage(String title) {
    return 'Delete \"$title\"? This cannot be undone.';
  }

  @override
  String get todoListSearchHint => 'Search todos...';

  @override
  String get todoListDeleteUndone => 'Todo deleted';

  @override
  String get todoListSortAction => 'Sort';

  @override
  String get todoListSortDateDesc => 'Date (newest first)';

  @override
  String get todoListSortDateAsc => 'Date (oldest first)';

  @override
  String get todoListSortTitleAsc => 'Title (A-Z)';

  @override
  String get todoListSortTitleDesc => 'Title (Z-A)';

  @override
  String get todoListSortManual => 'Manual (drag to reorder)';

  @override
  String get todoListSortPriorityDesc => 'Priority (high to low)';

  @override
  String get todoListSortPriorityAsc => 'Priority (low to high)';

  @override
  String get todoListSortDueDateAsc => 'Due date (earliest first)';

  @override
  String get todoListSortDueDateDesc => 'Due date (latest first)';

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
  String get todoListNoDueDate => 'No due date';

  @override
  String get todoListClearDueDate => 'Clear due date';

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
  String get exampleCameraGalleryButton => 'Camera & Gallery Demo';

  @override
  String get cameraGalleryPageTitle => 'Camera & Gallery';

  @override
  String get cameraGalleryTakePhoto => 'Take photo';

  @override
  String get cameraGalleryPickFromGallery => 'Pick from gallery';

  @override
  String get cameraGalleryNoImage => 'No image selected';

  @override
  String get cameraGalleryPermissionDenied =>
      'Camera or photo library access was denied.';

  @override
  String get cameraGalleryCancelled => 'Selection was cancelled.';

  @override
  String get cameraGalleryGenericError =>
      'Something went wrong. Please try again.';

  @override
  String get cameraGalleryFileTooLarge =>
      'This file is too large. Choose a smaller image.';

  @override
  String get cameraGalleryCameraUnavailable =>
      'Camera is not available. Use a real device or pick from gallery.';

  @override
  String get cameraGalleryProcessingLabel => 'On-device processing';

  @override
  String get cameraGalleryFilterOriginal => 'Original';

  @override
  String get cameraGalleryFilterGrayscale => 'Grayscale';

  @override
  String get cameraGalleryFilterSepia => 'Sepia';

  @override
  String get cameraGalleryFilterInvert => 'Invert';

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
  String get genuiDemoHintText => 'Enter a message to generate UI...';

  @override
  String get genuiDemoSendButton => 'Send';

  @override
  String get genuiDemoErrorTitle => 'Error';

  @override
  String get genuiDemoNoApiKey =>
      'GEMINI_API_KEY not configured. Please add it to secrets.json or use --dart-define=GEMINI_API_KEY=...';

  @override
  String get walletconnectAuthTitle => 'Connect Wallet';

  @override
  String get connectWalletButton => 'Connect Wallet';

  @override
  String get walletAddress => 'Wallet Address';

  @override
  String get linkToFirebase => 'Link to Account';

  @override
  String get relinkToAccount => 'Re-link to Account';

  @override
  String get disconnectWallet => 'Disconnect';

  @override
  String get walletConnected => 'Wallet Connected';

  @override
  String get walletLinked => 'Wallet Linked to Account';

  @override
  String get walletConnectError => 'Failed to connect wallet';

  @override
  String get walletLinkError => 'Failed to link wallet to account';

  @override
  String get walletProfileSection => 'Profile';

  @override
  String get balanceOffChain => 'Balance (off-chain)';

  @override
  String get balanceOnChain => 'Balance (on-chain)';

  @override
  String get rewards => 'Rewards';

  @override
  String get lastClaim => 'Last claim';

  @override
  String get lastClaimNever => 'Never';

  @override
  String get nfts => 'NFTs';

  @override
  String nftsCount(int count) {
    return '$count NFT(s)';
  }

  @override
  String get playlearnTitle => 'Playlearn';

  @override
  String get playlearnTopicAnimals => 'Animals';

  @override
  String get playlearnListen => 'Listen';

  @override
  String get playlearnTapToListen => 'Tap to hear';

  @override
  String get playlearnBack => 'Back';

  @override
  String get openPlaylearnTooltip => 'Open Playlearn';

  @override
  String get openIgamingDemoTooltip => 'iGaming Demo';

  @override
  String get whiteboardChoosePenColor => 'Choose pen color';

  @override
  String get whiteboardPickColor => 'Pick a color';

  @override
  String get whiteboardUndo => 'Undo';

  @override
  String get whiteboardUndoLastStroke => 'Undo last stroke';

  @override
  String get whiteboardRedo => 'Redo';

  @override
  String get whiteboardRedoLastStroke => 'Redo last undone stroke';

  @override
  String get whiteboardClear => 'Clear';

  @override
  String get whiteboardClearAllStrokes => 'Clear all strokes';

  @override
  String get whiteboardPenColor => 'Pen color';

  @override
  String get whiteboardStrokeWidth => 'Stroke width';

  @override
  String get whiteboardStrokeWidthThin => 'Thin';

  @override
  String get whiteboardStrokeWidthMedium => 'Medium';

  @override
  String get whiteboardStrokeWidthThick => 'Thick';

  @override
  String get whiteboardStrokeWidthExtra => 'Extra';

  @override
  String get errorUnknown => 'An unknown error occurred';

  @override
  String get errorNetwork =>
      'Network connection error. Please check your internet connection.';

  @override
  String get errorTimeout => 'Request timed out. Please try again.';

  @override
  String get errorUnauthorized =>
      'Authentication required. Please sign in again.';

  @override
  String get errorForbidden =>
      'Access denied. You don\'t have permission for this action.';

  @override
  String get errorNotFound => 'The requested resource was not found.';

  @override
  String get errorServer => 'Server error. Please try again later.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorClient =>
      'Client error. Please check your request and try again.';

  @override
  String get errorTooManyRequests =>
      'Too many requests. Please wait before trying again.';

  @override
  String get errorServiceUnavailable =>
      'Service temporarily unavailable. Please try again in a minute.';

  @override
  String get igamingDemoLobbyTitle => 'iGaming Demo';

  @override
  String get igamingDemoBalanceLabel => 'Virtual balance';

  @override
  String get igamingDemoPlayGame => 'Play Lucky Spin';

  @override
  String get igamingDemoGameTitle => 'Lucky Spin';

  @override
  String get igamingDemoStakeLabel => 'Stake';

  @override
  String get igamingDemoPlayButton => 'Spin';

  @override
  String get igamingDemoResultWin => 'You won!';

  @override
  String get igamingDemoResultLoss => 'No win this time.';

  @override
  String get igamingDemoPlayAgain => 'Play again';

  @override
  String get igamingDemoBackToLobby => 'Back to lobby';

  @override
  String get igamingDemoErrorInsufficientBalance => 'Insufficient balance';

  @override
  String get igamingDemoErrorLoadBalance => 'Failed to load balance';

  @override
  String get igamingDemoSymbolLegendTitle => 'Symbols';

  @override
  String get igamingDemoSymbolWinHint =>
      'Three matching symbols = Win. Different symbols = No win.';

  @override
  String get igamingDemoSymbol7 => 'Seven';

  @override
  String get igamingDemoSymbolStar => 'Star';

  @override
  String get igamingDemoSymbolDiamond => 'Diamond';

  @override
  String get igamingDemoSymbolCircle => 'Circle';

  @override
  String get igamingDemoSymbolTriangle => 'Triangle';

  @override
  String get igamingDemoSymbolGem => 'Gem';

  @override
  String get exampleIgamingDemoButton => 'iGaming Demo';

  @override
  String get exampleFcmDemoButton => 'FCM Demo';

  @override
  String get exampleFirebaseFunctionsButton => 'Firebase Functions Test';

  @override
  String get firebaseFunctionsTestTitle => 'Firebase Functions';

  @override
  String get firebaseFunctionsCallButton => 'Call helloWorld';

  @override
  String get firebaseFunctionsTokenCallButton =>
      'Call issueRenderChatDemoHfReadToken';

  @override
  String get firebaseFunctionsAuthRequired =>
      'Sign in to call the token function.';

  @override
  String get firebaseFunctionsSafeError => 'Callable failed (details hidden).';

  @override
  String get firebaseFunctionsGenericError => 'Callable failed.';

  @override
  String get firebaseFunctionsMalformedResponse =>
      'Callable returned an unexpected payload.';

  @override
  String get firebaseFunctionsResultLabel => 'Result';

  @override
  String get firebaseUnavailableMessage => 'Firebase is not initialized.';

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
  String get iotDemoPageTitle => 'IoT Demo';

  @override
  String get iotDemoDeviceListEmpty => 'No devices found';

  @override
  String get iotDemoConnect => 'Connect';

  @override
  String get iotDemoDisconnect => 'Disconnect';

  @override
  String get iotDemoToggle => 'Toggle';

  @override
  String get iotDemoSetValue => 'Set value';

  @override
  String get iotDemoSetValueHint => 'Value';

  @override
  String get iotDemoStatusDisconnected => 'Disconnected';

  @override
  String get iotDemoStatusConnecting => 'Connecting';

  @override
  String get iotDemoStatusConnected => 'Connected';

  @override
  String get iotDemoDeviceTypeLight => 'Light';

  @override
  String get iotDemoDeviceTypeThermostat => 'Thermostat';

  @override
  String get iotDemoDeviceTypePlug => 'Plug';

  @override
  String get iotDemoDeviceTypeSensor => 'Sensor';

  @override
  String get iotDemoDeviceTypeSwitch => 'Switch';

  @override
  String get iotDemoErrorLoad => 'Failed to load devices';

  @override
  String get iotDemoErrorConnect => 'Failed to connect';

  @override
  String get iotDemoErrorDisconnect => 'Failed to disconnect';

  @override
  String get iotDemoErrorCommand => 'Failed to send command';

  @override
  String get iotDemoStateOn => 'On';

  @override
  String get iotDemoStateOff => 'Off';

  @override
  String iotDemoCurrentValue(String value) {
    return 'Current value: $value';
  }

  @override
  String iotDemoSetValueOutOfRange(String min, String max) {
    return 'Value must be between $min and $max';
  }

  @override
  String get iotDemoSetValueInvalidNumber => 'Enter a valid number';

  @override
  String get iotDemoAddDevice => 'Add device';

  @override
  String get iotDemoAddDeviceNameHint => 'Device name';

  @override
  String get iotDemoAddDeviceNameRequired => 'Name is required';

  @override
  String iotDemoAddDeviceNameTooLong(String max) {
    return 'Name must be at most $max characters';
  }

  @override
  String get iotDemoAddDeviceTypeHint => 'Device type';

  @override
  String iotDemoAddDeviceInitialValue(String value) {
    return 'Initial value: $value';
  }

  @override
  String get iotDemoAddDeviceTooltip => 'Add device';

  @override
  String get iotDemoErrorAdd => 'Failed to add device';

  @override
  String get iotDemoFilterAll => 'All';

  @override
  String get iotDemoFilterOnOnly => 'On only';

  @override
  String get iotDemoFilterOffOnly => 'Off only';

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
  String get openIotDemoTooltip => 'Open IoT Demo';

  @override
  String get openRealtimeMarketTooltip => 'Open realtime market demo';

  @override
  String get searchAllResultsSectionTitle => 'ALL RESULTS';

  @override
  String get searchErrorLoadingResults => 'Error loading results';

  @override
  String get searchNoResultsFound => 'No results found';

  @override
  String get profileSeeMore => 'SEE MORE';

  @override
  String get moreTooltip => 'More';

  @override
  String get whiteboardPageTitle => 'Whiteboard';

  @override
  String get playlearnNoWords => 'No words';

  @override
  String get playlearnNoTopics => 'No topics';

  @override
  String get commonEmptyStateTryAgain => 'Try Again';

  @override
  String get profileNoCachedProfile => 'No cached profile';

  @override
  String get profileCachedProfileDetailsUnavailable =>
      'Cached profile (details unavailable)';

  @override
  String get loggedOutPhotoLabel => 'photo';

  @override
  String get sessionExpiredMessage => 'Session expired. Please sign in again.';

  @override
  String get supabaseAuthTitle => 'Supabase Auth';

  @override
  String get supabaseAuthSignIn => 'Sign in';

  @override
  String get supabaseAuthSignUp => 'Sign up';

  @override
  String get supabaseAuthSignOut => 'Sign out';

  @override
  String get supabaseAuthEmailLabel => 'Email';

  @override
  String get supabaseAuthPasswordLabel => 'Password';

  @override
  String get supabaseAuthPasswordMinLength => 'At least 6 characters';

  @override
  String get supabaseAuthDisplayNameLabel => 'Display name (optional)';

  @override
  String get supabaseAuthNotConfigured =>
      'Supabase is not configured. Add SUPABASE_URL and SUPABASE_ANON_KEY to secrets or environment.';

  @override
  String get supabaseAuthErrorInvalidCredentials => 'Invalid email or password';

  @override
  String get supabaseAuthErrorInvalidEmail =>
      'Please enter a valid email address.';

  @override
  String get supabaseAuthErrorNetwork =>
      'Network error. Check your connection.';

  @override
  String get supabaseAuthErrorWeakPassword =>
      'Password must be at least 6 characters.';

  @override
  String get supabaseAuthErrorUserAlreadyExists =>
      'An account with this email already exists. Try signing in.';

  @override
  String supabaseAuthSignedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get settingsIntegrationsSection => 'Integrations';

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
  String get exampleCaseStudyDemoButton => 'Case study demo (dentist)';

  @override
  String get caseStudyDemoTitle => 'Case study demo';

  @override
  String get caseStudyDemoNewCase => 'New case';

  @override
  String get caseStudyDemoHistory => 'History';

  @override
  String get caseStudyDemoSettings => 'Settings';

  @override
  String get caseStudyDemoMetadataTitle => 'Case details';

  @override
  String get caseStudyDoctorNameLabel => 'Doctor name';

  @override
  String get caseStudyCaseTypeLabel => 'Case type';

  @override
  String get caseStudyNotesLabel => 'Notes (optional)';

  @override
  String get caseStudyContinue => 'Continue';

  @override
  String get caseStudyCaseTypeImplant => 'Implant';

  @override
  String get caseStudyCaseTypeOrtho => 'Orthodontics';

  @override
  String get caseStudyCaseTypeCosmetic => 'Cosmetic';

  @override
  String get caseStudyCaseTypeGeneral => 'General';

  @override
  String get caseStudyRecordTitle => 'Record responses';

  @override
  String caseStudyQuestionProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get caseStudyPickVideoCamera => 'Record video';

  @override
  String get caseStudyPickVideoGallery => 'Choose from gallery';

  @override
  String get caseStudyNext => 'Next';

  @override
  String get caseStudyGoToReview => 'Continue to review';

  @override
  String get caseStudyBack => 'Back';

  @override
  String get caseStudyReviewTitle => 'Review & submit';

  @override
  String get caseStudySubmit => 'Sent';

  @override
  String get caseStudyAbandon => 'Abandon case';

  @override
  String get caseStudyAbandonConfirmBody =>
      'Discard this case and delete any recorded clips for it?';

  @override
  String get caseStudyDeleteDialogTitle => 'Delete case?';

  @override
  String get caseStudyDeleteDialogBody =>
      'Delete this case permanently? This cannot be undone.';

  @override
  String get caseStudyUploading => 'Uploading…';

  @override
  String get caseStudyDataModeLocalOnly => 'Local only';

  @override
  String get caseStudyDataModeSupabase => 'Supabase';

  @override
  String get caseStudyHistoryTitle => 'Submitted cases';

  @override
  String get caseStudyHistoryEmpty => 'No submitted cases yet.';

  @override
  String get caseStudyHistoryDetailTitle => 'Case detail';

  @override
  String get caseStudySubmittedAt => 'Submitted';

  @override
  String get caseStudyVideoMissing => 'Video file missing';

  @override
  String get caseStudyErrorGeneric => 'Something went wrong. Try again.';

  @override
  String get caseStudyHistoryDetailNotFound =>
      'This case was not found. It may have been removed or you may not have access.';

  @override
  String get caseStudyHistoryDetailUnavailable =>
      'Could not load this case. Check your connection and try again.';

  @override
  String get caseStudySubmitLocalHistoryFailed =>
      'Your case was saved in the cloud, but this device could not update local history. Use “Retry saving on this device” below, or open History to see cloud submissions.';

  @override
  String get caseStudyRetryLocalSave => 'Retry saving on this device';

  @override
  String get caseStudyRefreshDetailTooltip => 'Refresh';

  @override
  String get caseStudySignedUrlsRefreshHint =>
      'Clip playback uses temporary links (about 24 hours). Pull down or tap refresh if a video stops working.';

  @override
  String get caseStudyQuestion1 => 'Introduce the patient and chief complaint.';

  @override
  String get caseStudyQuestion2 => 'Describe relevant medical history.';

  @override
  String get caseStudyQuestion3 => 'Show extra-oral examination findings.';

  @override
  String get caseStudyQuestion4 => 'Show intra-oral examination findings.';

  @override
  String get caseStudyQuestion5 => 'Explain radiographic findings.';

  @override
  String get caseStudyQuestion6 => 'Walk through diagnosis and problem list.';

  @override
  String get caseStudyQuestion7 => 'Describe treatment options discussed.';

  @override
  String get caseStudyQuestion8 => 'Detail the chosen treatment plan.';

  @override
  String get caseStudyQuestion9 => 'Show immediate post-operative status.';

  @override
  String get caseStudyQuestion10 => 'Summarize follow-up and prognosis.';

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
  String get exampleRealtimeMarketButton => 'Realtime market demo';

  @override
  String get realtimeMarketTitle => 'Realtime market demo';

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
  String get realtimeMarketOrderBookColumnPrice => 'Price';

  @override
  String get realtimeMarketOrderBookColumnAmount => 'Amount';

  @override
  String get realtimeMarketTradesEmpty => 'No trades yet';

  @override
  String get realtimeMarketPullToRefreshHint => 'Pull down to refresh the feed';

  @override
  String get realtimeMarketDisclaimer =>
      'Simulated data for UI demo only — not a real exchange.';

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
  String get settingsAnalyticsConsentSectionTitle => 'Privacy';

  @override
  String get settingsAnalyticsConsentTitle => 'Product analytics';

  @override
  String get settingsAnalyticsConsentExplanation =>
      'When enabled, the app may send low-cardinality product events (mode, source, result, variant) after you opt in. Tokens, message content, and identifiers are never included. Default is off.';

  @override
  String get settingsAnalyticsUnavailable =>
      'Analytics consent is temporarily unavailable. Product analytics stay off.';

  @override
  String get productionReadinessPageTitle => 'Production readiness';

  @override
  String get exampleProductionReadinessButton => 'Production readiness';

  @override
  String get productionReadinessModeLabel => 'Runtime mode';

  @override
  String get productionReadinessModeLive => 'Live Firebase';

  @override
  String get productionReadinessModeSimulated => 'Simulated';

  @override
  String get productionReadinessConsentLabel => 'Analytics consent';

  @override
  String get productionReadinessConsentOn => 'Collection enabled';

  @override
  String get productionReadinessConsentOff => 'Collection disabled (default)';

  @override
  String get productionReadinessEventCountLabel => 'Local event count';

  @override
  String get productionReadinessReleaseFlagLabel => 'Release flag';

  @override
  String get productionReadinessReleaseFlagEnabled => 'Enabled';

  @override
  String get productionReadinessReleaseFlagDisabled => 'Disabled (kill-switch)';

  @override
  String get productionReadinessVariantLabel => 'Variant';

  @override
  String get productionReadinessSourceLabel => 'Config source';

  @override
  String get productionReadinessCrashlyticsLabel => 'Crashlytics';

  @override
  String get productionReadinessCrashlyticsActive =>
      'Available (Firebase initialized)';

  @override
  String get productionReadinessCrashlyticsUnavailable =>
      'Unavailable (simulated / no Firebase)';

  @override
  String get productionReadinessCrashlyticsEmitNonFatalButton =>
      'Emit test non-fatal';

  @override
  String get productionReadinessCrashlyticsNonFatalStatusLabel =>
      'Test non-fatal status';

  @override
  String get productionReadinessCrashlyticsNonFatalIdle => 'Idle';

  @override
  String get productionReadinessCrashlyticsNonFatalRecording => 'Recording…';

  @override
  String get productionReadinessCrashlyticsNonFatalRecordedLocal =>
      'Recorded locally (simulated)';

  @override
  String get productionReadinessCrashlyticsNonFatalRecordedFirebase =>
      'Recorded to Crashlytics';

  @override
  String get productionReadinessCrashlyticsNonFatalFailed => 'Recording failed';

  @override
  String get productionReadinessFcmLabel => 'Push notifications (FCM)';

  @override
  String get productionReadinessFcmModeLabel => 'FCM mode';

  @override
  String get productionReadinessFcmModeLive => 'Live';

  @override
  String get productionReadinessFcmModeSimulated => 'Simulated';

  @override
  String get productionReadinessFcmPermissionLabel => 'Permission';

  @override
  String get productionReadinessFcmLastSource => 'Last source';

  @override
  String get productionReadinessFcmHasTitle => 'Has title';

  @override
  String get productionReadinessFcmHasBody => 'Has body';

  @override
  String get productionReadinessFcmDataKeys => 'Data keys';

  @override
  String get productionReadinessFcmNoMessage => 'No message received yet';

  @override
  String get productionReadinessEmitSimulatedButton =>
      'Emit simulated notification';

  @override
  String get productionReadinessFrameTimingLabel => 'Frame timing';

  @override
  String get productionReadinessFrameSampleCount => 'Samples';

  @override
  String get productionReadinessFrameP90 => 'P90';

  @override
  String get productionReadinessFrameP99 => 'P99';

  @override
  String get productionReadinessFrameMissed => 'Missed >16.7ms';

  @override
  String get productionReadinessKillSwitchBanner =>
      'Release kill-switch is disabled. Demo features may be off in production.';

  @override
  String get productionReadinessSettingsLink => 'Open Settings';

  @override
  String get productionReadinessNativeShowcaseLink =>
      'Native platform showcase';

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
  String get socialFeedDemoCommentsHeading => 'Comments';

  @override
  String get socialFeedDemoNoComments => 'No comments yet';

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
  String get exampleWeatherDemoButton => 'Weather Demo';

  @override
  String get exampleNotesDemoButton => 'Notes Demo';

  @override
  String get weatherDemoTitle => 'Weather';

  @override
  String get weatherDemoCityLabel => 'City';

  @override
  String get weatherDemoCityHint => 'e.g. Berlin';

  @override
  String get weatherDemoSearchButton => 'Search';

  @override
  String get weatherDemoIdleHint => 'Search for a city to see live weather.';

  @override
  String get weatherDemoRetryButton => 'Retry';

  @override
  String weatherDemoWindLabel(String speed) {
    return 'Wind: $speed km/h';
  }

  @override
  String get weatherDemoHourlyTitle => 'Next hours';

  @override
  String get weatherDemoAttribution => 'Weather data by Open-Meteo.com';

  @override
  String get notesDemoTitle => 'Notes';

  @override
  String get notesDemoEmpty => 'No notes yet.';

  @override
  String get notesDemoCreateButton => 'Create note';

  @override
  String get notesDemoCreateTitle => 'New note';

  @override
  String get notesDemoEditTitle => 'Edit note';

  @override
  String get notesDemoTitleLabel => 'Title';

  @override
  String get notesDemoBodyLabel => 'Body';

  @override
  String get notesDemoCancelButton => 'Cancel';

  @override
  String get notesDemoSaveButton => 'Save';

  @override
  String get notesDemoNoBody => '(No body)';

  @override
  String get exampleAiDecisionDemoButton => 'AI Decision Workbench';

  @override
  String get exampleOnlineTherapyDemoButton => 'Online Therapy Demo';

  @override
  String get exampleStaffAppDemoButton => 'Staff App Demo';

  @override
  String get openOnlineTherapyDemoTooltip => 'Open Online Therapy Demo';

  @override
  String get onlineTherapyDemoTitle => 'Online Therapy Demo';

  @override
  String get onlineTherapyDemoChooseRole => 'Choose role';

  @override
  String get onlineTherapyDemoClientFlow => 'Client flow';

  @override
  String get onlineTherapyDemoTherapistFlow => 'Therapist flow';

  @override
  String get onlineTherapyDemoAdminFlow => 'Admin flow';

  @override
  String get aiDecisionDemoTitle => 'AI Decision Workbench';

  @override
  String get exampleInterviewSpineSection => 'Start here';

  @override
  String get exampleDepthDemosSection => 'More demos';

  @override
  String get exampleArchiveDemosSection => 'Archive';

  @override
  String get realtimeMarketSkeletonPairLabel => 'BTC/USDT';

  @override
  String get realtimeMarketSkeletonPricePlaceholder => '12,345.67';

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
