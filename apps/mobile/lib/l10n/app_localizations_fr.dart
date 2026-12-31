// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get onlineTherapyAdminVerified => 'Vérifié';

  @override
  String get onlineTherapyAdminUnverified => 'Non vérifié';

  @override
  String get onlineTherapyAdminVerify => 'Vérifier';

  @override
  String get onlineTherapyAdminRevoke => 'Révoquer la vérification';

  @override
  String get onlineTherapyAdminNoCandidates => 'Aucun thérapeute à examiner';

  @override
  String get onlineTherapyAdminNoEvents =>
      'Aucun événement d’audit pour le moment';

  @override
  String get onlineTherapyAdminDenied => 'L’accès administrateur est requis';

  @override
  String get onlineTherapyAdminLoadFailed =>
      'Impossible de charger ou de mettre à jour la vue administrateur';

  @override
  String get onlineTherapyAdminAuditBookingCreated => 'Rendez-vous réservé';

  @override
  String get onlineTherapyAdminAuditBookingCancelled => 'Rendez-vous annulé';

  @override
  String get onlineTherapyAdminAuditVerificationChanged =>
      'Vérification du thérapeute modifiée';

  @override
  String get onlineTherapyConnectedTitle => 'Démo de réservation connectée';

  @override
  String get onlineTherapyConnectedUnavailable =>
      'La réservation connectée nécessite un backend de démo configuré et une connexion Supabase';

  @override
  String get onlineTherapyConnectedLoadFailed =>
      'Impossible de charger ou de mettre à jour les réservations. Réessayez';

  @override
  String get onlineTherapyConnectedDate => 'Date de disponibilité (UTC)';

  @override
  String get onlineTherapyConnectedNoSlots =>
      'Aucun horaire disponible pour cette date';

  @override
  String get onlineTherapyConnectedNoAppointments =>
      'Aucun rendez-vous pour le moment';

  @override
  String get onlineTherapyConnectedMessages => 'Messages';

  @override
  String get onlineTherapyConnectedMessagesEmpty =>
      'Aucun message pour le moment.';

  @override
  String get onlineTherapyConnectedMessagesUnavailable =>
      'Les messages de ce rendez-vous sont indisponibles.';

  @override
  String get onlineTherapyConnectedMessagesLoadFailed =>
      'Impossible de charger les messages. Réessayez.';

  @override
  String get onlineTherapyConnectedMessageSendFailed =>
      'L’envoi n’a pas pu être confirmé. Réessayez.';

  @override
  String get onlineTherapyConnectedMessageRejected =>
      'Impossible d’envoyer le message. Vérifiez le texte et réessayez.';

  @override
  String get onlineTherapyConnectedMessageInput => 'Écrire un message';

  @override
  String get onlineTherapyConnectedMessageOwn => 'Vous';

  @override
  String get onlineTherapyConnectedMessageDiscard => 'Supprimer le brouillon';

  @override
  String get onlineTherapyConnectedMessageSent => 'Message envoyé.';

  @override
  String get autoLabel => 'Automatique';

  @override
  String get pausedLabel => 'En pause';

  @override
  String nextAutoDecrementIn(int s) {
    return 'Prochaine diminution automatique dans : ${s}s';
  }

  @override
  String get autoDecrementPaused => 'Diminution automatique en pause';

  @override
  String get lastChangedLabel => 'Dernière modification :';

  @override
  String get appTitle => 'Flutter BLoC App';

  @override
  String get homeTitle => 'Accueil';

  @override
  String get pushCountLabel => 'Compteur actuel :';

  @override
  String get incrementTooltip => 'Incrémenter';

  @override
  String get decrementTooltip => 'Décrémenter';

  @override
  String get loadErrorMessage => 'Impossible de charger le compteur enregistré';

  @override
  String get saveErrorMessage => 'Impossible d\'enregistrer le compteur';

  @override
  String get startAutoHint =>
      'Quand le compteur est 0, appuyez sur + pour démarrer';

  @override
  String get cannotGoBelowZero => 'Le compteur ne peut pas être inférieur à 0';

  @override
  String get openExampleTooltip => 'Ouvrir la page d\'exemple';

  @override
  String get openCaseStudyDemoTooltip =>
      'Ouvrir la démo d\'étude de cas dentiste';

  @override
  String get openCalculatorTooltip => 'Ouvrir la calculatrice de paiement';

  @override
  String get examplePageTitle => 'Démos de fonctionnalités';

  @override
  String get examplePageDescription =>
      'Explorez les parcours principaux, les intégrations natives et les autres démos. Commencez par Compteur, Tâches, Chat et Paramètres.';

  @override
  String get exampleBackButtonLabel => 'Retour au compteur';

  @override
  String get exampleNativeInfoButton => 'Récupérer les infos natives';

  @override
  String get exampleNativeInfoTitle => 'Informations sur la plateforme';

  @override
  String get exampleNativeInfoError =>
      'Impossible de récupérer les informations natives de la plateforme.';

  @override
  String get exampleNativeInfoDialogTitle => 'Détails de la plateforme';

  @override
  String get exampleNativeInfoDialogPlatformLabel => 'Plateforme';

  @override
  String get exampleNativeInfoDialogVersionLabel => 'Version';

  @override
  String get exampleNativeInfoDialogManufacturerLabel => 'Fabricant';

  @override
  String get exampleNativeInfoDialogModelLabel => 'Modèle';

  @override
  String get exampleNativeInfoDialogBatteryLabel => 'Niveau de batterie';

  @override
  String get exampleDialogCloseButton => 'Fermer';

  @override
  String get exampleRunIsolatesButton => 'Exécuter les exemples d\'isolats';

  @override
  String get exampleIsolateParallelPending =>
      'Exécution des tâches parallèles...';

  @override
  String exampleIsolateFibonacciLabel(int input, int value) {
    return 'Fibonacci($input) = $value';
  }

  @override
  String exampleIsolateParallelComplete(String values, int milliseconds) {
    return 'Valeurs doublées en parallèle : $values (terminé en $milliseconds ms)';
  }

  @override
  String get calculatorTitle => 'Calculatrice de paiement';

  @override
  String get calculatorSummaryHeader => 'Résumé de paiement';

  @override
  String get calculatorResultLabel => 'Résultat';

  @override
  String get calculatorSubtotalLabel => 'Sous-total';

  @override
  String calculatorTaxLabel(String rate) {
    return 'Taxe ($rate)';
  }

  @override
  String calculatorTipLabel(String rate) {
    return 'Pourboire ($rate)';
  }

  @override
  String get calculatorTotalLabel => 'Montant à encaisser';

  @override
  String get calculatorTaxPresetsLabel => 'Taxes suggérées';

  @override
  String get calculatorCustomTaxLabel => 'Taxe personnalisée';

  @override
  String get calculatorCustomTaxDialogTitle => 'Taxe personnalisée';

  @override
  String get calculatorCustomTaxFieldLabel => 'Pourcentage de taxe';

  @override
  String get calculatorResetTax => 'Réinitialiser la taxe';

  @override
  String get calculatorTipRateLabel => 'Pourboires suggérés';

  @override
  String get calculatorCustomTipLabel => 'Pourboire personnalisé';

  @override
  String get calculatorResetTip => 'Effacer le pourboire';

  @override
  String get calculatorCustomTipDialogTitle => 'Pourboire personnalisé';

  @override
  String get calculatorCustomTipFieldLabel => 'Pourcentage de pourboire';

  @override
  String get calculatorCancel => 'Annuler';

  @override
  String get calculatorApply => 'Appliquer';

  @override
  String get calculatorKeypadHeader => 'Clavier';

  @override
  String get calculatorClearLabel => 'Effacer';

  @override
  String get calculatorBackspace => 'Retour arrière';

  @override
  String get calculatorPercentCommand => 'Pourcentage';

  @override
  String get calculatorToggleSign => 'Changer de signe';

  @override
  String get calculatorDecimalPointLabel => 'Séparateur décimal';

  @override
  String get calculatorErrorTitle => 'Erreur';

  @override
  String get calculatorErrorDivisionByZero => 'Impossible de diviser par zéro';

  @override
  String get calculatorErrorInvalidResult =>
      'Le résultat n\'est pas un nombre valide';

  @override
  String get calculatorErrorNonPositiveTotal =>
      'Le total doit être supérieur à zéro';

  @override
  String get calculatorEquals => 'Calculer le total';

  @override
  String get calculatorPaymentTitle => 'Résumé de paiement';

  @override
  String get calculatorNewCalculation => 'Nouvelle opération';

  @override
  String get settingsBiometricPrompt =>
      'Authentifiez-vous pour ouvrir les paramètres';

  @override
  String get settingsBiometricFailed =>
      'Impossible de vérifier votre identité.';

  @override
  String get settingsBiometricUnavailable =>
      'L’authentification biométrique n’est pas disponible sur le Web. Ouverture des paramètres quand même.';

  @override
  String get openChartsTooltip => 'Ouvrir les graphiques';

  @override
  String get openGraphqlTooltip => 'Explorer la démo GraphQL';

  @override
  String get openSettingsTooltip => 'Ouvrir les paramètres';

  @override
  String get settingsPageTitle => 'Paramètres';

  @override
  String get settingsThrowTestException => 'Lancer une exception de test';

  @override
  String get accountSectionTitle => 'Compte';

  @override
  String accountSignedInAs(String name) {
    return 'Connecté en tant que $name';
  }

  @override
  String get accountSignedOutLabel => 'Non connecté.';

  @override
  String get accountSignInButton => 'Se connecter';

  @override
  String get accountManageButton => 'Gérer le compte';

  @override
  String get accountGuestLabel => 'Compte invité utilisé';

  @override
  String get accountGuestDescription =>
      'Vous êtes connecté anonymement. Créez un compte pour synchroniser vos données entre vos appareils.';

  @override
  String get accountUpgradeButton => 'Créer ou lier un compte';

  @override
  String get themeSectionTitle => 'Apparence';

  @override
  String get themeModeSystem => 'Valeur par défaut du système';

  @override
  String get themeModeLight => 'Clair';

  @override
  String get themeModeDark => 'Sombre';

  @override
  String get languageSectionTitle => 'Langue';

  @override
  String get languageSystemDefault => 'Utiliser la langue de l\'appareil';

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get languageTurkish => 'Turc';

  @override
  String get languageGerman => 'Allemand';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageSpanish => 'Espagnol';

  @override
  String get languageArabic => 'Arabe';

  @override
  String get appInfoSectionTitle => 'Informations de l\'application';

  @override
  String get settingsRemoteConfigSectionTitle => 'Configuration distante';

  @override
  String get settingsRemoteConfigStatusIdle =>
      'En attente du premier chargement';

  @override
  String get settingsRemoteConfigStatusLoading =>
      'Chargement des dernières valeurs...';

  @override
  String get settingsRemoteConfigStatusLoaded => 'Dernières valeurs chargées';

  @override
  String get settingsRemoteConfigStatusError =>
      'Échec du chargement de la configuration distante';

  @override
  String get settingsRemoteConfigErrorLabel => 'Dernière erreur';

  @override
  String get remoteConfigAwesomeFeatureEnabled =>
      'La fonctionnalité Awesome est activée';

  @override
  String get settingsRemoteConfigFlagLabel =>
      'Indicateur de fonctionnalité Awesome';

  @override
  String get settingsRemoteConfigFlagEnabled => 'Activé';

  @override
  String get settingsRemoteConfigFlagDisabled => 'Désactivé';

  @override
  String get settingsRemoteConfigTestValueLabel => 'Valeur de test';

  @override
  String get settingsRemoteConfigTestValueEmpty => 'Non défini';

  @override
  String get settingsRemoteConfigRetryButton => 'Relancer la récupération';

  @override
  String get settingsRemoteConfigClearCacheButton => 'Vider le cache config';

  @override
  String get settingsSyncDiagnosticsTitle => 'Diagnostics de synchronisation';

  @override
  String get settingsSyncDiagnosticsEmpty =>
      'Aucune exécution de synchro pour le moment.';

  @override
  String settingsSyncLastRunLabel(String timestamp) {
    return 'Dernière exécution : $timestamp';
  }

  @override
  String settingsSyncOperationsLabel(int processed, int failed) {
    return 'Ops : $processed traitées, $failed échouées';
  }

  @override
  String settingsSyncPendingLabel(int count) {
    return 'En attente au départ : $count';
  }

  @override
  String settingsSyncPrunedLabel(int count) {
    return 'Nettoyés : $count';
  }

  @override
  String settingsSyncDurationLabel(int ms) {
    return 'Durée : $ms ms';
  }

  @override
  String get settingsSyncHistoryTitle => 'Exécutions de synchro récentes';

  @override
  String get settingsGraphqlCacheSectionTitle => 'Cache GraphQL';

  @override
  String get settingsGraphqlCacheDescription =>
      'Efface les pays/continents mis en cache par la démo GraphQL. Les données seront rafraîchies au prochain chargement.';

  @override
  String get settingsGraphqlCacheClearButton => 'Vider le cache GraphQL';

  @override
  String get settingsGraphqlCacheClearedMessage => 'Cache GraphQL vidé';

  @override
  String get settingsGraphqlCacheErrorMessage =>
      'Impossible de vider le cache GraphQL';

  @override
  String get settingsProfileCacheSectionTitle => 'Cache du profil';

  @override
  String get settingsProfileCacheDescription =>
      'Supprimez l\'instantané de profil stocké localement utilisé pour afficher l\'écran du profil hors ligne.';

  @override
  String get settingsProfileCacheClearButton => 'Vider le cache du profil';

  @override
  String get settingsProfileCacheClearedMessage => 'Cache du profil vidé';

  @override
  String get settingsProfileCacheErrorMessage =>
      'Impossible de vider le cache du profil';

  @override
  String settingsDiagnosticsLastSyncedAt(
    String formattedDate,
    String formattedTime,
  ) {
    return 'Dernière synchro : $formattedDate $formattedTime';
  }

  @override
  String settingsDiagnosticsCacheSizeKb(int kilobytes) {
    return 'Taille du cache : $kilobytes Ko';
  }

  @override
  String settingsDiagnosticsDataSource(String name) {
    return 'Source : $name';
  }

  @override
  String get networkRetryingSnackBarMessage => 'Nouvelle tentative…';

  @override
  String get appInfoVersionLabel => 'Version';

  @override
  String get appInfoBuildNumberLabel => 'Numéro de build';

  @override
  String get appInfoLoadingLabel =>
      'Chargement des informations de l\'application...';

  @override
  String get appInfoLoadErrorLabel =>
      'Impossible de charger les informations de l\'application.';

  @override
  String get appInfoRetryButtonLabel => 'Réessayer';

  @override
  String get openChatTooltip => 'Discuter avec l\'IA';

  @override
  String get openGenuiDemoTooltip => 'Démo GenUI';

  @override
  String get openGoogleMapsTooltip => 'Ouvrir la démo Google Maps';

  @override
  String get openWhiteboardTooltip => 'Ouvrir le Whiteboard';

  @override
  String get openMarkdownEditorTooltip => 'Ouvrir l\'Éditeur Markdown';

  @override
  String get openTodoTooltip => 'Ouvrir la Liste de Tâches';

  @override
  String get openWalletconnectAuthTooltip => 'Connecter le portefeuille';

  @override
  String get chatPageTitle => 'Discussion IA';

  @override
  String get chatTransportSupabase => 'Supabase';

  @override
  String get chatTransportDirect => 'Direct';

  @override
  String get chatTransportSupabaseSemanticsLabel =>
      'Supabase. Les réponses passent par le proxy Supabase Edge ; Hugging Face s\'exécute côté serveur.';

  @override
  String get chatTransportDirectSemanticsLabel =>
      'Direct. L\'application appelle Hugging Face directement.';

  @override
  String get chatTransportRenderOrchestration => 'Orchestration';

  @override
  String get chatTransportRenderOrchestrationSemanticsLabel =>
      'Orchestration. Les réponses passent par votre service FastAPI Cloud, qui route vers Hugging Face.';

  @override
  String get chatFastApiCloudBadgeLabel => 'FastAPI Cloud';

  @override
  String get chatFastApiCloudBadgeSemanticsLabel =>
      'FastAPI Cloud. L’orchestration s’exécute sur FastAPI Cloud.';

  @override
  String get chatModelAuto => 'Auto';

  @override
  String get chatRenderStrictMode =>
      'Démo FastAPI Cloud en mode strict ; pas de repli.';

  @override
  String get chatAuthRefreshRequired =>
      'Reconnecte-toi pour continuer la démo de chat FastAPI Cloud.';

  @override
  String get chatSessionEnded =>
      'Session terminée. Démarre un nouveau chat après connexion.';

  @override
  String get chatSwitchAccount =>
      'Change de compte pour actualiser les identifiants de la démo FastAPI Cloud.';

  @override
  String get chatTokenMissing =>
      'Jeton Hugging Face manquant. Vérifie la connexion et réessaie.';

  @override
  String get chatOrchestrationTooltip =>
      'Routage côté serveur entre modèles lorsque Auto est sélectionné.';

  @override
  String get chatOfflineBadgeLabel => 'Hors ligne';

  @override
  String get chatOfflineBadgeSemanticsLabel =>
      'Hors ligne. Les messages se synchroniseront lorsque vous serez de nouveau en ligne.';

  @override
  String get chatInputHint => 'Posez votre question à l\'assistant...';

  @override
  String get searchHint => 'Rechercher...';

  @override
  String get retryButtonLabel => 'RÉESSAYER';

  @override
  String get featureLoadError =>
      'Impossible de charger cette fonctionnalité. Veuillez réessayer.';

  @override
  String get chatSendButton => 'Envoyer le message';

  @override
  String get chatEmptyState =>
      'Commencez la conversation en envoyant un message.';

  @override
  String get chatModelLabel => 'Modèle';

  @override
  String get chatModelGptOss20b => 'GPT-OSS-20B';

  @override
  String get chatModelGptOss120b => 'GPT-OSS-120B';

  @override
  String get chatHistoryShowTooltip => 'Afficher l\'historique';

  @override
  String get chatHistoryHideTooltip => 'Masquer l\'historique';

  @override
  String get chatHistoryPanelTitle => 'Historique des conversations';

  @override
  String get chatHistoryStartNew => 'Commencer une nouvelle conversation';

  @override
  String get chatHistoryClearAll => 'Supprimer l\'historique';

  @override
  String get chatHistoryDeleteConversation => 'Supprimer la conversation';

  @override
  String get chatHistoryClearAllWarning =>
      'Cela supprimera définitivement toutes les conversations enregistrées.';

  @override
  String get chatMessageStatusPending => 'Synchronisation en attente';

  @override
  String get chatMessageStatusSyncing => 'Synchronisation…';

  @override
  String get chatMessageStatusOffline =>
      'Hors ligne – sera envoyé une fois connecté';

  @override
  String get registerTitle => 'Inscription';

  @override
  String get registerFullNameLabel => 'Nom complet';

  @override
  String get registerFullNameHint => 'Marie Dupont';

  @override
  String get registerEmailLabel => 'Adresse e-mail';

  @override
  String get registerEmailHint => 'marie.dupont@example.com';

  @override
  String get registerPhoneLabel => 'Numéro de téléphone';

  @override
  String get registerPhoneHint => '5551234567';

  @override
  String get registerCountryPickerTitle => 'Choisissez votre indicatif pays';

  @override
  String get registerPasswordLabel => 'Mot de passe';

  @override
  String get registerPasswordHint => 'Créer un mot de passe';

  @override
  String get registerConfirmPasswordLabel => 'Confirmer le mot de passe';

  @override
  String get registerConfirmPasswordHint => 'Saisir à nouveau le mot de passe';

  @override
  String get registerSubmitButton => 'Suivant';

  @override
  String get registerDialogTitle => 'Inscription terminée';

  @override
  String registerDialogMessage(String name) {
    return 'Bienvenue à bord, $name !';
  }

  @override
  String get registerDialogOk => 'OK';

  @override
  String get registerFullNameEmptyError => 'Veuillez saisir votre nom complet';

  @override
  String get registerFullNameTooShortError =>
      'Le nom doit comporter au moins 2 caractères';

  @override
  String get registerEmailEmptyError => 'Veuillez saisir votre e-mail';

  @override
  String get registerEmailInvalidError => 'Veuillez saisir un e-mail valide';

  @override
  String get registerPasswordEmptyError => 'Veuillez saisir votre mot de passe';

  @override
  String get registerPasswordTooShortError =>
      'Le mot de passe doit comporter au moins 8 caractères';

  @override
  String get registerPasswordLettersAndNumbersError =>
      'Utilisez des lettres et des chiffres';

  @override
  String get registerPasswordWhitespaceError =>
      'Le mot de passe ne peut pas contenir d’espaces';

  @override
  String get registerTermsCheckboxPrefix => 'J’ai lu et j’accepte les ';

  @override
  String get registerTermsCheckboxSuffix => '.';

  @override
  String get registerTermsLinkLabel => 'conditions générales d’utilisation';

  @override
  String get registerTermsError =>
      'Veuillez accepter les conditions pour continuer';

  @override
  String get registerTermsDialogTitle => 'Conditions générales d’utilisation';

  @override
  String get registerTermsDialogBody =>
      'En créant un compte, vous vous engagez à utiliser l’application de manière responsable, à respecter les autres utilisateurs et à respecter toutes les lois applicables. Vous acceptez notre politique de confidentialité, reconnaissez que la disponibilité du service peut évoluer et acceptez que votre compte puisse être suspendu en cas d’usage abusif ou de non-respect de ces conditions.';

  @override
  String get registerTermsAcceptButton => 'Accepter';

  @override
  String get registerTermsRejectButton => 'Annuler';

  @override
  String get registerTermsPrompt =>
      'Veuillez lire et accepter les conditions avant de continuer.';

  @override
  String get registerTermsButtonLabel => 'Lire les conditions générales';

  @override
  String get registerTermsSheetTitle => 'Conditions générales';

  @override
  String get registerTermsSheetBody =>
      'Cette application de démonstration doit être utilisée de manière responsable. En vous inscrivant, vous acceptez de protéger vos identifiants, de respecter les lois en vigueur et de reconnaître que le contenu est fourni à titre illustratif et peut être modifié sans préavis. Si vous n\'acceptez pas ces conditions, interrompez l\'inscription.';

  @override
  String get registerTermsDialogAcknowledge => 'J’ai lu les conditions';

  @override
  String get registerTermsCheckboxLabel => 'J’accepte les conditions générales';

  @override
  String get registerTermsCheckboxDisabledHint =>
      'Veuillez lire les conditions avant de les accepter.';

  @override
  String get registerTermsNotAcceptedError =>
      'Vous devez accepter les conditions pour continuer.';

  @override
  String get registerConfirmPasswordEmptyError =>
      'Veuillez confirmer votre mot de passe';

  @override
  String get registerConfirmPasswordMismatchError =>
      'Les mots de passe ne correspondent pas';

  @override
  String get registerPhoneEmptyError =>
      'Veuillez saisir votre numéro de téléphone';

  @override
  String get registerPhoneInvalidError => 'Saisissez entre 6 et 15 chiffres';

  @override
  String get profilePageTitle => 'Profil';

  @override
  String get anonymousSignInButton => 'Continuer en invité';

  @override
  String get anonymousSignInDescription =>
      'Vous pouvez explorer l\'application sans créer de compte. Vous pourrez mettre à niveau plus tard depuis les paramètres.';

  @override
  String get anonymousSignInFailed =>
      'Impossible de démarrer la session invité. Veuillez réessayer.';

  @override
  String get anonymousUpgradeHint =>
      'Vous utilisez actuellement une session invitée. Connectez-vous pour conserver vos données durablement.';

  @override
  String get authErrorInvalidEmail => 'L\'adresse e-mail semble invalide.';

  @override
  String get authErrorUserDisabled =>
      'Ce compte est désactivé. Contactez le support pour obtenir de l\'aide.';

  @override
  String get authErrorUserNotFound =>
      'Aucun compte ne correspond à ces informations.';

  @override
  String get authErrorWrongPassword =>
      'Le mot de passe est incorrect. Vérifiez et réessayez.';

  @override
  String get authErrorEmailInUse =>
      'Cette adresse e-mail est déjà liée à un autre compte.';

  @override
  String get authErrorOperationNotAllowed =>
      'Ce mode de connexion est actuellement désactivé. Choisissez une autre option.';

  @override
  String get authErrorWeakPassword =>
      'Choisissez un mot de passe plus robuste avant de continuer.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Veuillez vous reconnecter pour terminer cette action.';

  @override
  String get authErrorCredentialInUse =>
      'Ces identifiants sont déjà associés à un autre compte.';

  @override
  String get authErrorInvalidCredential =>
      'Les identifiants fournis sont invalides ou ont expiré.';

  @override
  String get authErrorGeneric =>
      'La requête n\'a pas abouti. Veuillez réessayer.';

  @override
  String get authErrorNetworkRequestFailed =>
      'Vérifiez votre connexion et réessayez.';

  @override
  String get authErrorTooManyRequests =>
      'Trop de tentatives. Veuillez patienter avant de réessayer.';

  @override
  String chatHistoryDeleteConversationWarning(String title) {
    return 'Supprimer \"$title\" ?';
  }

  @override
  String get cancelButtonLabel => 'Annuler';

  @override
  String get okButtonLabel => 'OK';

  @override
  String get doneButtonLabel => 'Terminé';

  @override
  String get logoutButtonLabel => 'Se déconnecter';

  @override
  String get sendButtonLabel => 'Envoyer';

  @override
  String get retryButtonShortLabel => 'Réessayer';

  @override
  String get conversationHintLabel => 'Conversation';

  @override
  String get selectAppointmentHintLabel => 'Sélectionner un rendez-vous';

  @override
  String get cameraLabel => 'Caméra';

  @override
  String get microphoneLabel => 'Micro';

  @override
  String get cameraPermissionGrantedLabel => 'Autorisation caméra accordée';

  @override
  String get microphonePermissionGrantedLabel => 'Autorisation micro accordée';

  @override
  String get createSessionButtonLabel => 'Créer une session';

  @override
  String get joinButtonLabel => 'Rejoindre';

  @override
  String get approveButtonLabel => 'Approuver';

  @override
  String get bookButtonLabel => 'Réserver';

  @override
  String get bookedLabel => 'Réservé';

  @override
  String get cancelledLabel => 'Annulé';

  @override
  String get typeMessageHint => 'Tapez un message…';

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
  String get deleteButtonLabel => 'Supprimer';

  @override
  String get chatHistoryEmpty =>
      'Aucune conversation enregistrée pour le moment.';

  @override
  String chatHistoryConversationTitle(int index) {
    return 'Conversation $index';
  }

  @override
  String chatHistoryUpdatedAt(String timestamp) {
    return 'Mis à jour $timestamp';
  }

  @override
  String get chartPageTitle => 'Prix du Bitcoin (USD)';

  @override
  String get chartPageDescription =>
      'Cours de clôture sur les 7 derniers jours (source : CoinGecko)';

  @override
  String get chartPageError =>
      'Impossible de charger les données du graphique.';

  @override
  String get chartPageEmpty => 'Aucune donnée de graphique pour le moment.';

  @override
  String get chartZoomToggleLabel => 'Activer le zoom par pincement';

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
  String get chartDataSourceRemote => 'Distant';

  @override
  String get graphqlSampleTitle => 'Pays GraphQL';

  @override
  String get graphqlSampleFilterLabel => 'Filtrer par continent';

  @override
  String get graphqlSampleAllContinents => 'Tous les continents';

  @override
  String get graphqlSampleErrorTitle => 'Un problème est survenu';

  @override
  String get graphqlSampleGenericError =>
      'Impossible de charger les pays pour le moment.';

  @override
  String get graphqlSampleRetryButton => 'Réessayer';

  @override
  String get graphqlSampleEmpty =>
      'Aucun pays ne correspond aux filtres sélectionnés.';

  @override
  String get graphqlSampleCapitalLabel => 'Capitale';

  @override
  String get graphqlSampleCurrencyLabel => 'Devise';

  @override
  String get graphqlSampleNetworkError =>
      'Erreur réseau. Vérifiez votre connexion et réessayez.';

  @override
  String get graphqlSampleInvalidRequestError =>
      'La requête a été refusée. Essayez un autre filtre.';

  @override
  String get graphqlSampleServerError =>
      'Le service est momentanément indisponible. Réessayez plus tard.';

  @override
  String get graphqlSampleDataError => 'Réponse inattendue reçue. Réessayez.';

  @override
  String get graphqlSampleDataSourceCache => 'Cache';

  @override
  String get graphqlSampleDataSourceSupabaseEdge => 'Supabase (Edge)';

  @override
  String get graphqlSampleDataSourceSupabaseTables => 'Supabase (Tables)';

  @override
  String get graphqlSampleDataSourceRemote => 'Distant';

  @override
  String get exampleWebsocketButton => 'Ouvrir la démo WebSocket';

  @override
  String get exampleEventBusDemoButton => 'Ouvrir la démo Event Bus';

  @override
  String get exampleNativePlatformShowcaseButton =>
      'Ouvrir la vitrine plateforme native';

  @override
  String get nativePlatformShowcaseTitle => 'Vitrine plateforme native';

  @override
  String get nativePlatformShowcaseIntro =>
      'Flutter fonctionne sur de nombreuses plateformes. Cette page appelle Swift, Kotlin et C/C++ depuis Dart pour montrer comment le code non-Dart s\'intègre derrière des dépôts et des canaux.';

  @override
  String get nativePlatformShowcaseInteropTitle => 'Interop native en direct';

  @override
  String get nativePlatformShowcaseInteropSubtitle =>
      'Chaque ligne est un appel réel de Dart vers le code hôte ou natif sur cet appareil.';

  @override
  String get nativePlatformShowcaseInteropSwiftLabel =>
      'Dart → Swift (MethodChannel)';

  @override
  String get nativePlatformShowcaseInteropKotlinLabel =>
      'Dart → Kotlin (MethodChannel)';

  @override
  String get nativePlatformShowcaseInteropCppLabel => 'Dart → C/C++ (FFI)';

  @override
  String get nativePlatformShowcaseInteropStatusSuccess => 'Succès';

  @override
  String get nativePlatformShowcaseInteropStatusUnavailable =>
      'Indisponible sur cette plateforme';

  @override
  String get nativePlatformShowcaseInteropStatusFailed => 'Échec de l\'appel';

  @override
  String get nativePlatformShowcaseRuntimePlatformLabel =>
      'Plateforme d\'exécution';

  @override
  String get nativePlatformShowcaseUiFamilyLabel => 'Famille d\'UI';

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
      'Intégration de vues natives';

  @override
  String get nativePlatformShowcaseCapabilityNativeViewEmbeddingSummary =>
      'Intégrer des surfaces UI natives dans les layouts Flutter quand les widgets ne suffisent pas.';

  @override
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerTitle =>
      'Packaging plateforme';

  @override
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerSummary =>
      'Distribuer et mettre à jour les paquets plateforme avec le bundle Flutter.';

  @override
  String get nativePlatformShowcaseCapabilityNativeCodeInteropTitle =>
      'Interop code natif';

  @override
  String get nativePlatformShowcaseCapabilityNativeCodeInteropSummary =>
      'Appeler les langages plateforme derrière des dépôts et des canaux.';

  @override
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsTitle =>
      'Graphismes bas niveau';

  @override
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsSummary =>
      'Accéder aux API GPU quand le canevas Flutter atteint ses limites.';

  @override
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesTitle =>
      'Gestes adaptatifs';

  @override
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesSummary =>
      'Adapter mouvement, haptique et navigation aux attentes de chaque plateforme.';

  @override
  String get nativePlatformShowcaseLesson1Title => 'Composer, ne pas remplacer';

  @override
  String get nativePlatformShowcaseLesson1Body =>
      'Flutter peut s\'intégrer aux vues plateforme natives au lieu de les remplacer.';

  @override
  String get nativePlatformShowcaseLesson2Title =>
      'Découpler les design systems';

  @override
  String get nativePlatformShowcaseLesson2Body =>
      'Les design systems doivent être découplés de la logique métier centrale.';

  @override
  String get nativePlatformShowcaseLesson3Title =>
      'Isoler le comportement plateforme';

  @override
  String get nativePlatformShowcaseLesson3Body =>
      'Le comportement spécifique à la plateforme doit être isolé, pas dispersé dans les widgets.';

  @override
  String get nativePlatformShowcaseLesson4Title =>
      'Abstraire l\'interop native';

  @override
  String get nativePlatformShowcaseLesson4Body =>
      'L\'interop native doit passer par des abstractions pour garder l\'app testable.';

  @override
  String get nativePlatformShowcaseLoadError =>
      'Impossible de charger les données de la vitrine.';

  @override
  String get nativePlatformShowcaseRetry => 'Réessayer';

  @override
  String get nativePlatformShowcaseTelemetryTitle =>
      'Flux de télémétrie native';

  @override
  String get nativePlatformShowcaseTelemetrySubtitle =>
      'Les échantillons natifs haute fréquence sont agrégés hors du thread principal et livrés sous forme d\'événements EventChannel limités.';

  @override
  String get nativePlatformShowcaseTelemetryWaiting =>
      'En attente de la télémétrie native…';

  @override
  String get nativePlatformShowcaseTelemetryUnavailable =>
      'Le flux de télémétrie native n\'est pas disponible sur cette plateforme.';

  @override
  String get nativePlatformShowcaseTelemetryFailed =>
      'Échec du flux de télémétrie native.';

  @override
  String get nativePlatformShowcaseTelemetrySourceRateLabel =>
      'Fréquence source';

  @override
  String get nativePlatformShowcaseTelemetryDeliveredRateLabel =>
      'Fréquence de livraison';

  @override
  String get nativePlatformShowcaseTelemetrySampleCountLabel =>
      'Échantillons par événement';

  @override
  String get nativePlatformShowcaseTelemetryDroppedCountLabel =>
      'Échantillons ignorés';

  @override
  String get nativePlatformShowcaseTelemetryAverageValueLabel =>
      'Moyenne la plus récente';

  @override
  String get nativePlatformShowcaseTelemetryValueAgeLabel => 'Âge de la valeur';

  @override
  String get nativePlatformShowcaseTelemetryReceiptAgeLabel =>
      'Âge de réception';

  @override
  String get nativePlatformShowcaseTelemetryValueStale =>
      'La valeur affichée est périmée';

  @override
  String get nativePlatformShowcaseTelemetryValueFresh =>
      'La valeur affichée est fraîche';

  @override
  String get nativePlatformShowcaseTelemetrySourceLive =>
      'La source est active';

  @override
  String get nativePlatformShowcaseTelemetrySourceQuiet =>
      'Réception source expirée';

  @override
  String nativePlatformShowcaseTelemetryAgeValue(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String nativePlatformShowcaseTelemetryRateValue(int rate) {
    return '$rate Hz';
  }

  @override
  String get nativePlatformShowcasePlatformViewTitle => 'Vue plateforme native';

  @override
  String get nativePlatformShowcasePlatformViewBody =>
      'Cette bannière est une vraie UiKitView ou AndroidView hébergée par des factories Swift/Kotlin personnalisées.';

  @override
  String get nativePlatformShowcasePlatformViewUnavailable =>
      'L\'intégration de vues natives est disponible sur iOS et Android.';

  @override
  String get nativePlatformShowcaseActionsTitle => 'Actions natives';

  @override
  String get nativePlatformShowcaseActionsSubtitle =>
      'Appelez des commandes MethodChannel hôte pour le retour haptique et la feuille de partage système.';

  @override
  String get nativePlatformShowcaseHapticButton => 'Déclencher l\'haptique';

  @override
  String get nativePlatformShowcaseShareButton => 'Partager le texte démo';

  @override
  String get nativePlatformShowcaseShareDemoText =>
      'Bonjour depuis la vitrine native Flutter';

  @override
  String get nativePlatformShowcaseActionSuccess => 'Succès';

  @override
  String get nativePlatformShowcaseActionFailed => 'Échec';

  @override
  String get nativePlatformShowcaseActionUnavailable => 'Indisponible';

  @override
  String get nativePlatformShowcaseLastActionLabel => 'Dernière action';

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
  String get eventBusDemoTitle => 'Démo Event Bus';

  @override
  String get eventBusDemoIntro =>
      'Simule une communication découplée : le panneau de connexion publie des événements ; les panneaux d\'accueil et de notification écoutent sans se référencer. Utilisez Event Bus avec parcimonie pour les signaux globaux — gardez l\'état d\'écran dans Cubit/BLoC.';

  @override
  String get eventBusDemoLoginPanelTitle => 'Écran de connexion (éditeur)';

  @override
  String get eventBusDemoHomePanelTitle => 'Écran d\'accueil (auditeur)';

  @override
  String get eventBusDemoNotificationPanelTitle =>
      'Service de notification (auditeur)';

  @override
  String get eventBusDemoUserIdLabel => 'ID utilisateur';

  @override
  String get eventBusDemoLoginButton => 'Émettre UserLoggedInEvent';

  @override
  String get eventBusDemoLogoutButton => 'Émettre UserLoggedOutEvent';

  @override
  String get eventBusDemoHomeWaiting => 'En attente de UserLoggedInEvent…';

  @override
  String eventBusDemoHomeActive(String userId, int count) {
    return 'L\'utilisateur $userId est actif. Accueil actualisé $count fois.';
  }

  @override
  String get eventBusDemoNotificationIdle => 'Canal push inactif.';

  @override
  String eventBusDemoNotificationConnected(String userId) {
    return 'Push connecté pour l\'utilisateur $userId.';
  }

  @override
  String get eventBusDemoGuidance =>
      'Bon usage : analytics, toasts, hooks de modules légers. À éviter : état UI principal et flux métier — préférez Cubit/BLoC. Annulez toujours les abonnements dans dispose().';

  @override
  String get exampleGoogleMapsButton => 'Ouvrir la démo Google Maps';

  @override
  String exampleNativeBatteryLabel(int percent) {
    return 'Niveau de batterie : $percent %';
  }

  @override
  String get websocketDemoTitle => 'Démo WebSocket';

  @override
  String get websocketDemoWebUnsupported =>
      'La démo WebSocket n\'est pas encore disponible sur le Web.';

  @override
  String get websocketReconnectTooltip => 'Reconnexion';

  @override
  String get websocketEmptyState =>
      'Aucun message pour le moment. Envoyez un message pour commencer.';

  @override
  String get websocketMessageHint => 'Saisissez un message';

  @override
  String get websocketSendButton => 'Envoyer';

  @override
  String websocketStatusConnected(String endpoint) {
    return 'Connecté à $endpoint';
  }

  @override
  String websocketStatusConnecting(String endpoint) {
    return 'Connexion à $endpoint...';
  }

  @override
  String websocketErrorLabel(String error) {
    return 'Erreur WebSocket : $error';
  }

  @override
  String get googleMapsPageTitle => 'Démo Google Maps';

  @override
  String get googleMapsPageGenericError =>
      'Impossible de charger les données de la carte.';

  @override
  String get googleMapsPageControlsHeading => 'Commandes de la carte';

  @override
  String get googleMapsPageMapTypeNormal => 'Afficher la carte standard';

  @override
  String get googleMapsPageMapTypeHybrid => 'Afficher la carte hybride';

  @override
  String get googleMapsPageTrafficToggle => 'Afficher le trafic en temps réel';

  @override
  String get googleMapsPageApiKeyHelp =>
      'Ajoutez les clés d’API Google Maps aux projets natifs pour voir les tuiles en direct.';

  @override
  String get googleMapsPageEmptyLocations =>
      'Aucun lieu à afficher pour le moment.';

  @override
  String get googleMapsPageLocationsHeading => 'Lieux à découvrir';

  @override
  String get googleMapsPageFocusButton => 'Centrer';

  @override
  String get googleMapsPageSelectedBadge => 'Sélectionné';

  @override
  String get googleMapsPageMissingKeyTitle =>
      'Ajoutez une clé d’API Google Maps';

  @override
  String get googleMapsPageMissingKeyDescription =>
      'Configurez des clés Google Maps valides dans les projets natifs pour utiliser cette démo.';

  @override
  String get googleMapsPageUnsupportedDescription =>
      'La démo Google Maps est disponible uniquement sur Android et iOS.';

  @override
  String get syncStatusOfflineTitle => 'Vous êtes hors ligne';

  @override
  String syncStatusOfflineMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: '# changements',
      one: '# changement',
      zero: 'vos changements',
    );
    return 'Nous synchroniserons $_temp0 dès que vous serez reconnecté(e).';
  }

  @override
  String get syncStatusSyncingTitle => 'Synchronisation en cours';

  @override
  String syncStatusSyncingMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: 'Synchronisation de # changements…',
      one: 'Synchronisation de # changement…',
      zero: 'Finalisation des dernières mises à jour.',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusPendingTitle => 'Changements en attente';

  @override
  String syncStatusPendingMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: '# changements en attente de synchronisation.',
      one: '# changement en attente de synchronisation.',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusDegradedTitle => 'Problèmes de synchronisation détectés';

  @override
  String get syncStatusDegradedMessage =>
      'Certaines données ne sont peut-être pas synchronisées. Appuyez sur Réessayer pour relancer la synchronisation.';

  @override
  String get backendDisabledTitle => 'Backend désactivé';

  @override
  String get backendDisabledMessage =>
      'Mode web sans backend. Firebase/Supabase ne sont pas configurés.';

  @override
  String get syncStatusSyncNowButton => 'Synchroniser maintenant';

  @override
  String counterLastSynced(Object timestamp) {
    return 'Dernière synchro : $timestamp';
  }

  @override
  String counterChangeId(Object changeId) {
    return 'ID de changement : $changeId';
  }

  @override
  String get syncQueueInspectorButton => 'Voir la file de synchro';

  @override
  String get syncQueueInspectorEmpty => 'Aucune opération en attente.';

  @override
  String get syncQueueInspectorTitle => 'Opérations de synchronisation';

  @override
  String syncQueueInspectorOperation(String entity, int attempts) {
    return 'Entité : $entity, tentatives : $attempts';
  }

  @override
  String get exampleTodoListButton => 'Démo de liste de tâches';

  @override
  String get exampleChatListButton => 'Démo de conversations';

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
  String get todoListEditAction => 'Modifier';

  @override
  String get todoListCompleteAction => 'Terminer';

  @override
  String get todoListUndoAction => 'Marquer comme active';

  @override
  String get todoListDeleteDialogTitle => 'Delete todo?';

  @override
  String todoListDeleteDialogMessage(String title) {
    return 'Delete \"$title\"? This cannot be undone.';
  }

  @override
  String get todoListSearchHint => 'Rechercher des tâches...';

  @override
  String get todoListDeleteUndone => 'Tâche supprimée';

  @override
  String get todoListSortAction => 'Trier';

  @override
  String get todoListSortDateDesc => 'Date (la plus récente d\'abord)';

  @override
  String get todoListSortDateAsc => 'Date (la plus ancienne d\'abord)';

  @override
  String get todoListSortTitleAsc => 'Titre (A à Z)';

  @override
  String get todoListSortTitleDesc => 'Titre (Z à A)';

  @override
  String get todoListSortManual => 'Manuel (glisser pour réorganiser)';

  @override
  String get todoListSortPriorityDesc => 'Priorité (élevée à faible)';

  @override
  String get todoListSortPriorityAsc => 'Priorité (faible à élevée)';

  @override
  String get todoListSortDueDateAsc =>
      'Date d\'échéance (la plus proche d\'abord)';

  @override
  String get todoListSortDueDateDesc =>
      'Date d\'échéance (la plus éloignée d\'abord)';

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
  String get todoListNoDueDate => 'Aucune date d\'échéance';

  @override
  String get todoListClearDueDate => 'Effacer la date d\'échéance';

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
  String get exampleCameraGalleryButton => 'Démo Appareil photo et galerie';

  @override
  String get cameraGalleryPageTitle => 'Appareil photo et galerie';

  @override
  String get cameraGalleryTakePhoto => 'Prendre une photo';

  @override
  String get cameraGalleryPickFromGallery => 'Choisir dans la galerie';

  @override
  String get cameraGalleryNoImage => 'Aucune image sélectionnée';

  @override
  String get cameraGalleryPermissionDenied =>
      'L\'accès à la caméra ou à la galerie a été refusé.';

  @override
  String get cameraGalleryCancelled => 'La sélection a été annulée.';

  @override
  String get cameraGalleryGenericError =>
      'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get cameraGalleryFileTooLarge =>
      'Ce fichier est trop volumineux. Choisissez une image plus petite.';

  @override
  String get cameraGalleryCameraUnavailable =>
      'La caméra n\'est pas disponible. Utilisez un appareil réel ou choisissez dans la galerie.';

  @override
  String get cameraGalleryProcessingLabel => 'Traitement sur l’appareil';

  @override
  String get cameraGalleryFilterOriginal => 'Original';

  @override
  String get cameraGalleryFilterGrayscale => 'Niveaux de gris';

  @override
  String get cameraGalleryFilterSepia => 'Sépia';

  @override
  String get cameraGalleryFilterInvert => 'Inverser';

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
  String get genuiDemoPageTitle => 'Démo GenUI';

  @override
  String get genuiDemoHintText =>
      'Entrez un message pour générer l\'interface...';

  @override
  String get genuiDemoSendButton => 'Envoyer';

  @override
  String get genuiDemoErrorTitle => 'Erreur';

  @override
  String get genuiDemoNoApiKey =>
      'GEMINI_API_KEY non configuré. Veuillez l\'ajouter à secrets.json ou utiliser --dart-define=GEMINI_API_KEY=...';

  @override
  String get walletconnectAuthTitle => 'Connecter le portefeuille';

  @override
  String get connectWalletButton => 'Connecter le portefeuille';

  @override
  String get walletAddress => 'Adresse du portefeuille';

  @override
  String get linkToFirebase => 'Lier au compte';

  @override
  String get relinkToAccount => 'Relier au compte';

  @override
  String get disconnectWallet => 'Déconnecter';

  @override
  String get walletConnected => 'Portefeuille connecté';

  @override
  String get walletLinked => 'Portefeuille lié au compte';

  @override
  String get walletConnectError => 'Échec de la connexion du portefeuille';

  @override
  String get walletLinkError => 'Échec de la liaison du portefeuille au compte';

  @override
  String get walletProfileSection => 'Profil';

  @override
  String get balanceOffChain => 'Solde (hors chaîne)';

  @override
  String get balanceOnChain => 'Solde (sur chaîne)';

  @override
  String get rewards => 'Récompenses';

  @override
  String get lastClaim => 'Dernière réclamation';

  @override
  String get lastClaimNever => 'Jamais';

  @override
  String get nfts => 'NFTs';

  @override
  String nftsCount(int count) {
    return '$count NFT(s)';
  }

  @override
  String get playlearnTitle => 'Playlearn';

  @override
  String get playlearnTopicAnimals => 'Animaux';

  @override
  String get playlearnListen => 'Écouter';

  @override
  String get playlearnTapToListen => 'Appuyez pour écouter';

  @override
  String get playlearnBack => 'Retour';

  @override
  String get openPlaylearnTooltip => 'Ouvrir Playlearn';

  @override
  String get openIgamingDemoTooltip => 'Démo iGaming';

  @override
  String get whiteboardChoosePenColor => 'Choisir la couleur du stylet';

  @override
  String get whiteboardPickColor => 'Choisir une couleur';

  @override
  String get whiteboardUndo => 'Annuler';

  @override
  String get whiteboardUndoLastStroke => 'Annuler le dernier trait';

  @override
  String get whiteboardRedo => 'Rétablir';

  @override
  String get whiteboardRedoLastStroke => 'Rétablir le dernier trait annulé';

  @override
  String get whiteboardClear => 'Effacer';

  @override
  String get whiteboardClearAllStrokes => 'Effacer tous les traits';

  @override
  String get whiteboardPenColor => 'Couleur du stylet';

  @override
  String get whiteboardStrokeWidth => 'Épaisseur du trait';

  @override
  String get whiteboardStrokeWidthThin => 'Fin';

  @override
  String get whiteboardStrokeWidthMedium => 'Moyen';

  @override
  String get whiteboardStrokeWidthThick => 'Épais';

  @override
  String get whiteboardStrokeWidthExtra => 'Extra';

  @override
  String get errorUnknown => 'Une erreur inconnue s\'est produite';

  @override
  String get errorNetwork =>
      'Erreur de connexion réseau. Vérifiez votre connexion internet.';

  @override
  String get errorTimeout => 'Délai d\'attente dépassé. Veuillez réessayer.';

  @override
  String get errorUnauthorized =>
      'Authentification requise. Veuillez vous reconnecter.';

  @override
  String get errorForbidden =>
      'Accès refusé. Vous n\'avez pas la permission pour cette action.';

  @override
  String get errorNotFound => 'La ressource demandée est introuvable.';

  @override
  String get errorServer => 'Erreur serveur. Veuillez réessayer plus tard.';

  @override
  String get errorGeneric => 'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get errorClient =>
      'Erreur client. Vérifiez votre requête et réessayez.';

  @override
  String get errorTooManyRequests =>
      'Trop de requêtes. Veuillez patienter avant de réessayer.';

  @override
  String get errorServiceUnavailable =>
      'Service temporairement indisponible. Veuillez réessayer dans une minute.';

  @override
  String get igamingDemoLobbyTitle => 'Démo iGaming';

  @override
  String get igamingDemoBalanceLabel => 'Solde virtuel';

  @override
  String get igamingDemoPlayGame => 'Jouer à Lucky Spin';

  @override
  String get igamingDemoGameTitle => 'Lucky Spin';

  @override
  String get igamingDemoStakeLabel => 'Mise';

  @override
  String get igamingDemoPlayButton => 'Tourner';

  @override
  String get igamingDemoResultWin => 'Vous avez gagné !';

  @override
  String get igamingDemoResultLoss => 'Pas de gain cette fois.';

  @override
  String get igamingDemoPlayAgain => 'Rejouer';

  @override
  String get igamingDemoBackToLobby => 'Retour au lobby';

  @override
  String get igamingDemoErrorInsufficientBalance => 'Solde insuffisant';

  @override
  String get igamingDemoErrorLoadBalance => 'Impossible de charger le solde';

  @override
  String get igamingDemoSymbolLegendTitle => 'Symboles';

  @override
  String get igamingDemoSymbolWinHint =>
      'Trois symboles identiques = Gagné. Symboles différents = Pas de gain.';

  @override
  String get igamingDemoSymbol7 => 'Sept';

  @override
  String get igamingDemoSymbolStar => 'Étoile';

  @override
  String get igamingDemoSymbolDiamond => 'Losange';

  @override
  String get igamingDemoSymbolCircle => 'Cercle';

  @override
  String get igamingDemoSymbolTriangle => 'Triangle';

  @override
  String get igamingDemoSymbolGem => 'Pierre';

  @override
  String get exampleIgamingDemoButton => 'Démo iGaming';

  @override
  String get exampleFcmDemoButton => 'FCM Demo';

  @override
  String get exampleFirebaseFunctionsButton => 'Tester Firebase Functions';

  @override
  String get firebaseFunctionsTestTitle => 'Firebase Functions';

  @override
  String get firebaseFunctionsCallButton => 'Appeler helloWorld';

  @override
  String get firebaseFunctionsTokenCallButton =>
      'Appeler issueRenderChatDemoHfReadToken';

  @override
  String get firebaseFunctionsAuthRequired =>
      'Connectez-vous pour appeler la fonction de jeton.';

  @override
  String get firebaseFunctionsSafeError =>
      'Échec de l\'appel (détails masqués).';

  @override
  String get firebaseFunctionsGenericError => 'Échec de l\'appel.';

  @override
  String get firebaseFunctionsMalformedResponse =>
      'L\'appel a renvoyé une charge inattendue.';

  @override
  String get firebaseFunctionsResultLabel => 'Résultat';

  @override
  String get firebaseUnavailableMessage => 'Firebase n’est pas initialisé.';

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
  String get iotDemoPageTitle => 'Démo IoT';

  @override
  String get iotDemoDeviceListEmpty => 'Aucun appareil trouvé';

  @override
  String get iotDemoConnect => 'Connecter';

  @override
  String get iotDemoDisconnect => 'Déconnecter';

  @override
  String get iotDemoToggle => 'Basculer';

  @override
  String get iotDemoSetValue => 'Définir la valeur';

  @override
  String get iotDemoSetValueHint => 'Valeur';

  @override
  String get iotDemoStatusDisconnected => 'Déconnecté';

  @override
  String get iotDemoStatusConnecting => 'Connexion';

  @override
  String get iotDemoStatusConnected => 'Connecté';

  @override
  String get iotDemoDeviceTypeLight => 'Lumière';

  @override
  String get iotDemoDeviceTypeThermostat => 'Thermostat';

  @override
  String get iotDemoDeviceTypePlug => 'Prise';

  @override
  String get iotDemoDeviceTypeSensor => 'Capteur';

  @override
  String get iotDemoDeviceTypeSwitch => 'Interrupteur';

  @override
  String get iotDemoErrorLoad => 'Échec du chargement des appareils';

  @override
  String get iotDemoErrorConnect => 'Échec de la connexion';

  @override
  String get iotDemoErrorDisconnect => 'Échec de la déconnexion';

  @override
  String get iotDemoErrorCommand => 'Échec de l\'envoi de la commande';

  @override
  String get iotDemoStateOn => 'Marche';

  @override
  String get iotDemoStateOff => 'Arrêt';

  @override
  String iotDemoCurrentValue(String value) {
    return 'Valeur actuelle : $value';
  }

  @override
  String iotDemoSetValueOutOfRange(String min, String max) {
    return 'La valeur doit être entre $min et $max';
  }

  @override
  String get iotDemoSetValueInvalidNumber => 'Entrez un nombre valide';

  @override
  String get iotDemoAddDevice => 'Ajouter un appareil';

  @override
  String get iotDemoAddDeviceNameHint => 'Nom de l\'appareil';

  @override
  String get iotDemoAddDeviceNameRequired => 'Le nom est obligatoire';

  @override
  String iotDemoAddDeviceNameTooLong(String max) {
    return 'Le nom ne doit pas dépasser $max caractères';
  }

  @override
  String get iotDemoAddDeviceTypeHint => 'Type d\'appareil';

  @override
  String iotDemoAddDeviceInitialValue(String value) {
    return 'Valeur initiale : $value';
  }

  @override
  String get iotDemoAddDeviceTooltip => 'Ajouter un appareil';

  @override
  String get iotDemoErrorAdd => 'Échec de l\'ajout de l\'appareil';

  @override
  String get iotDemoFilterAll => 'Tous';

  @override
  String get iotDemoFilterOnOnly => 'Marche uniquement';

  @override
  String get iotDemoFilterOffOnly => 'Arrêt uniquement';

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
  String get openIotDemoTooltip => 'Ouvrir la démo IoT';

  @override
  String get openRealtimeMarketTooltip => 'Ouvrir la démo marché temps réel';

  @override
  String get searchAllResultsSectionTitle => 'TOUS LES RÉSULTATS';

  @override
  String get searchErrorLoadingResults =>
      'Erreur lors du chargement des résultats';

  @override
  String get searchNoResultsFound => 'Aucun résultat trouvé';

  @override
  String get profileSeeMore => 'VOIR PLUS';

  @override
  String get moreTooltip => 'Plus';

  @override
  String get whiteboardPageTitle => 'Tableau blanc';

  @override
  String get playlearnNoWords => 'Aucun mot';

  @override
  String get playlearnNoTopics => 'Aucun thème';

  @override
  String get commonEmptyStateTryAgain => 'Réessayer';

  @override
  String get profileNoCachedProfile => 'Aucun profil en cache';

  @override
  String get profileCachedProfileDetailsUnavailable =>
      'Profil mis en cache (détails indisponibles)';

  @override
  String get loggedOutPhotoLabel => 'photo';

  @override
  String get sessionExpiredMessage =>
      'Ta session a expiré. Reconnecte-toi pour continuer.';

  @override
  String get supabaseAuthTitle => 'Auth Supabase';

  @override
  String get supabaseAuthSignIn => 'Connexion';

  @override
  String get supabaseAuthSignUp => 'Inscription';

  @override
  String get supabaseAuthSignOut => 'Déconnexion';

  @override
  String get supabaseAuthEmailLabel => 'E-mail';

  @override
  String get supabaseAuthPasswordLabel => 'Mot de passe';

  @override
  String get supabaseAuthPasswordMinLength => 'Au moins 6 caractères';

  @override
  String get supabaseAuthDisplayNameLabel => 'Nom d\'affichage (optionnel)';

  @override
  String get supabaseAuthNotConfigured =>
      'Supabase n\'est pas configuré. Ajoutez SUPABASE_URL et SUPABASE_ANON_KEY aux secrets ou à l\'environnement.';

  @override
  String get supabaseAuthErrorInvalidCredentials =>
      'E-mail ou mot de passe invalide';

  @override
  String get supabaseAuthErrorInvalidEmail =>
      'Veuillez entrer une adresse e-mail valide.';

  @override
  String get supabaseAuthErrorNetwork =>
      'Erreur réseau. Vérifiez la connexion.';

  @override
  String get supabaseAuthErrorWeakPassword =>
      'Le mot de passe doit contenir au moins 6 caractères.';

  @override
  String get supabaseAuthErrorUserAlreadyExists =>
      'Un compte existe déjà avec cette adresse e-mail. Connectez-vous.';

  @override
  String supabaseAuthSignedInAs(String email) {
    return 'Connecté en tant que $email';
  }

  @override
  String get settingsIntegrationsSection => 'Intégrations';

  @override
  String get settingsSupabaseAuth => 'Auth Supabase';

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
  String get exampleCaseStudyDemoButton => 'Démo étude de cas (dentiste)';

  @override
  String get caseStudyDemoTitle => 'Démo étude de cas';

  @override
  String get caseStudyDemoNewCase => 'Nouveau cas';

  @override
  String get caseStudyDemoHistory => 'Historique';

  @override
  String get caseStudyDemoSettings => 'Réglages';

  @override
  String get caseStudyDemoMetadataTitle => 'Détails du cas';

  @override
  String get caseStudyDoctorNameLabel => 'Nom du praticien';

  @override
  String get caseStudyCaseTypeLabel => 'Type de cas';

  @override
  String get caseStudyNotesLabel => 'Notes (facultatif)';

  @override
  String get caseStudyContinue => 'Continuer';

  @override
  String get caseStudyCaseTypeImplant => 'Implantologie';

  @override
  String get caseStudyCaseTypeOrtho => 'Orthodontie';

  @override
  String get caseStudyCaseTypeCosmetic => 'Esthétique';

  @override
  String get caseStudyCaseTypeGeneral => 'Général';

  @override
  String get caseStudyRecordTitle => 'Enregistrer les réponses';

  @override
  String caseStudyQuestionProgress(int current, int total) {
    return 'Question $current sur $total';
  }

  @override
  String get caseStudyPickVideoCamera => 'Enregistrer une vidéo';

  @override
  String get caseStudyPickVideoGallery => 'Choisir dans la galerie';

  @override
  String get caseStudyNext => 'Suivant';

  @override
  String get caseStudyGoToReview => 'Aller à la relecture';

  @override
  String get caseStudyBack => 'Retour';

  @override
  String get caseStudyReviewTitle => 'Relire et envoyer';

  @override
  String get caseStudySubmit => 'Envoyer';

  @override
  String get caseStudyAbandon => 'Abandonner le cas';

  @override
  String get caseStudyAbandonConfirmBody =>
      'Abandonner ce cas et supprimer les enregistrements associés ?';

  @override
  String get caseStudyDeleteDialogTitle => 'Supprimer le cas ?';

  @override
  String get caseStudyDeleteDialogBody =>
      'Supprimer ce cas définitivement ? Cette action est irréversible.';

  @override
  String get caseStudyUploading => 'Téléversement…';

  @override
  String get caseStudyDataModeLocalOnly => 'Local uniquement';

  @override
  String get caseStudyDataModeSupabase => 'Supabase';

  @override
  String get caseStudyHistoryTitle => 'Cas envoyés';

  @override
  String get caseStudyHistoryEmpty => 'Aucun cas envoyé pour l\'instant.';

  @override
  String get caseStudyHistoryDetailTitle => 'Détail du cas';

  @override
  String get caseStudySubmittedAt => 'Envoyé';

  @override
  String get caseStudyVideoMissing => 'Fichier vidéo introuvable';

  @override
  String get caseStudyErrorGeneric => 'Une erreur s\'est produite. Réessayez.';

  @override
  String get caseStudyHistoryDetailNotFound =>
      'Ce dossier est introuvable. Il a peut-être été supprimé ou vous n\'y avez pas accès.';

  @override
  String get caseStudyHistoryDetailUnavailable =>
      'Impossible de charger ce dossier. Vérifiez votre connexion et réessayez.';

  @override
  String get caseStudySubmitLocalHistoryFailed =>
      'Le cas a été enregistré dans le cloud, mais l\'historique local n\'a pas pu être mis à jour sur cet appareil. Utilisez « Réessayer l\'enregistrement local » ci-dessous ou ouvrez l\'historique pour les envois cloud.';

  @override
  String get caseStudyRetryLocalSave => 'Réessayer l\'enregistrement local';

  @override
  String get caseStudyRefreshDetailTooltip => 'Actualiser';

  @override
  String get caseStudySignedUrlsRefreshHint =>
      'La lecture utilise des liens temporaires (environ 24 h). Tirez vers le bas ou appuyez sur actualiser si une vidéo ne fonctionne plus.';

  @override
  String get caseStudyQuestion1 =>
      'Présentez le patient et le motif principal de consultation.';

  @override
  String get caseStudyQuestion2 =>
      'Décrivez les antécédents médicaux pertinents.';

  @override
  String get caseStudyQuestion3 =>
      'Montrez les résultats de l\'examen extra-buccal.';

  @override
  String get caseStudyQuestion4 =>
      'Montrez les résultats de l\'examen intra-buccal.';

  @override
  String get caseStudyQuestion5 => 'Expliquez les résultats d\'imagerie.';

  @override
  String get caseStudyQuestion6 =>
      'Exposez le diagnostic et la liste des problèmes.';

  @override
  String get caseStudyQuestion7 =>
      'Décrivez les options de traitement discutées.';

  @override
  String get caseStudyQuestion8 => 'Précisez le plan de traitement retenu.';

  @override
  String get caseStudyQuestion9 =>
      'Montrez le statut post-opératoire immédiat.';

  @override
  String get caseStudyQuestion10 => 'Résumez le suivi et le pronostic.';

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
  String get exampleRealtimeMarketButton => 'Démo marché temps réel';

  @override
  String get realtimeMarketTitle => 'Démo marché temps réel';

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
  String get realtimeMarketStatsHigh24h => 'Plus haut 24h';

  @override
  String get realtimeMarketStatsLow24h => 'Plus bas 24h';

  @override
  String get realtimeMarketStatsVolume => 'Volume';

  @override
  String get realtimeMarketLoadError => 'Could not load market data.';

  @override
  String get realtimeMarketOrderBookColumnPrice => 'Prix';

  @override
  String get realtimeMarketOrderBookColumnAmount => 'Montant';

  @override
  String get realtimeMarketTradesEmpty => 'Aucune transaction pour l’instant';

  @override
  String get realtimeMarketPullToRefreshHint =>
      'Tirez vers le bas pour actualiser';

  @override
  String get realtimeMarketDisclaimer =>
      'Données simulées pour la démo UI uniquement — pas une bourse réelle.';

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
  String get settingsAnalyticsConsentSectionTitle => 'Confidentialité';

  @override
  String get settingsAnalyticsConsentTitle => 'Analytique produit';

  @override
  String get settingsAnalyticsConsentExplanation =>
      'Lorsqu\'elle est activée, l\'application peut envoyer des événements produit à faible cardinalité (mode, source, result, variant) après opt-in. Jetons, contenu des messages et identifiants ne sont jamais inclus. Désactivé par défaut.';

  @override
  String get settingsAnalyticsUnavailable =>
      'Le consentement analytique est temporairement indisponible. Les analyses produit restent désactivées.';

  @override
  String get productionReadinessPageTitle => 'Préparation production';

  @override
  String get exampleProductionReadinessButton => 'Préparation production';

  @override
  String get productionReadinessModeLabel => 'Mode d\'exécution';

  @override
  String get productionReadinessModeLive => 'Firebase en direct';

  @override
  String get productionReadinessModeSimulated => 'Simulé';

  @override
  String get productionReadinessConsentLabel => 'Consentement analytique';

  @override
  String get productionReadinessConsentOn => 'Collecte activée';

  @override
  String get productionReadinessConsentOff =>
      'Collecte désactivée (par défaut)';

  @override
  String get productionReadinessEventCountLabel =>
      'Nombre d\'événements locaux';

  @override
  String get productionReadinessReleaseFlagLabel => 'Indicateur de release';

  @override
  String get productionReadinessReleaseFlagEnabled => 'Activé';

  @override
  String get productionReadinessReleaseFlagDisabled =>
      'Désactivé (kill-switch)';

  @override
  String get productionReadinessVariantLabel => 'Variante';

  @override
  String get productionReadinessSourceLabel => 'Source de configuration';

  @override
  String get productionReadinessCrashlyticsLabel => 'Crashlytics';

  @override
  String get productionReadinessCrashlyticsActive =>
      'Disponible (Firebase initialisé)';

  @override
  String get productionReadinessCrashlyticsUnavailable =>
      'Indisponible (simulé / pas de Firebase)';

  @override
  String get productionReadinessCrashlyticsEmitNonFatalButton =>
      'Émettre un non-fatal de test';

  @override
  String get productionReadinessCrashlyticsNonFatalStatusLabel =>
      'Statut non-fatal de test';

  @override
  String get productionReadinessCrashlyticsNonFatalIdle => 'Inactif';

  @override
  String get productionReadinessCrashlyticsNonFatalRecording =>
      'Enregistrement…';

  @override
  String get productionReadinessCrashlyticsNonFatalRecordedLocal =>
      'Enregistré localement (simulé)';

  @override
  String get productionReadinessCrashlyticsNonFatalRecordedFirebase =>
      'Enregistré dans Crashlytics';

  @override
  String get productionReadinessCrashlyticsNonFatalFailed =>
      'Échec de l\'enregistrement';

  @override
  String get productionReadinessFcmLabel => 'Notifications push (FCM)';

  @override
  String get productionReadinessFcmModeLabel => 'Mode FCM';

  @override
  String get productionReadinessFcmModeLive => 'En direct';

  @override
  String get productionReadinessFcmModeSimulated => 'Simulé';

  @override
  String get productionReadinessFcmPermissionLabel => 'Autorisation';

  @override
  String get productionReadinessFcmLastSource => 'Dernière source';

  @override
  String get productionReadinessFcmHasTitle => 'A un titre';

  @override
  String get productionReadinessFcmHasBody => 'A un corps';

  @override
  String get productionReadinessFcmDataKeys => 'Clés de données';

  @override
  String get productionReadinessFcmNoMessage => 'Aucun message reçu';

  @override
  String get productionReadinessEmitSimulatedButton =>
      'Émettre une notification simulée';

  @override
  String get productionReadinessFrameTimingLabel => 'Timing des images';

  @override
  String get productionReadinessFrameSampleCount => 'Échantillons';

  @override
  String get productionReadinessFrameP90 => 'P90';

  @override
  String get productionReadinessFrameP99 => 'P99';

  @override
  String get productionReadinessFrameMissed => 'Manquées >16,7 ms';

  @override
  String get productionReadinessKillSwitchBanner =>
      'Le kill-switch de release est désactivé. Les démos peuvent être off en production.';

  @override
  String get productionReadinessSettingsLink => 'Ouvrir les réglages';

  @override
  String get productionReadinessNativeShowcaseLink =>
      'Vitrine plateforme native';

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
  String get socialFeedDemoCommentsHeading => 'Commentaires';

  @override
  String get socialFeedDemoNoComments => 'Pas encore de commentaires';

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
  String get exampleWeatherDemoButton => 'Démo météo';

  @override
  String get exampleNotesDemoButton => 'Démo notes';

  @override
  String get weatherDemoTitle => 'Météo';

  @override
  String get weatherDemoCityLabel => 'Ville';

  @override
  String get weatherDemoCityHint => 'ex. Berlin';

  @override
  String get weatherDemoSearchButton => 'Rechercher';

  @override
  String get weatherDemoIdleHint => 'Recherchez une ville pour la météo.';

  @override
  String get weatherDemoRetryButton => 'Réessayer';

  @override
  String weatherDemoWindLabel(String speed) {
    return 'Vent : $speed km/h';
  }

  @override
  String get weatherDemoHourlyTitle => 'Prochaines heures';

  @override
  String get weatherDemoAttribution => 'Données météo par Open-Meteo.com';

  @override
  String get notesDemoTitle => 'Notes';

  @override
  String get notesDemoEmpty => 'Aucune note.';

  @override
  String get notesDemoCreateButton => 'Créer une note';

  @override
  String get notesDemoCreateTitle => 'Nouvelle note';

  @override
  String get notesDemoEditTitle => 'Modifier la note';

  @override
  String get notesDemoTitleLabel => 'Titre';

  @override
  String get notesDemoBodyLabel => 'Corps';

  @override
  String get notesDemoCancelButton => 'Annuler';

  @override
  String get notesDemoSaveButton => 'Enregistrer';

  @override
  String get notesDemoNoBody => '(Pas de corps)';

  @override
  String get exampleAiDecisionDemoButton => 'AI Decision Workbench';

  @override
  String get exampleOnlineTherapyDemoButton => 'Démo thérapie en ligne';

  @override
  String get exampleStaffAppDemoButton => 'Démo app staff';

  @override
  String get openOnlineTherapyDemoTooltip => 'Ouvrir la démo thérapie en ligne';

  @override
  String get onlineTherapyDemoTitle => 'Démo thérapie en ligne';

  @override
  String get onlineTherapyDemoChooseRole => 'Choisir un rôle';

  @override
  String get onlineTherapyDemoClientFlow => 'Parcours client';

  @override
  String get onlineTherapyDemoTherapistFlow => 'Parcours thérapeute';

  @override
  String get onlineTherapyDemoAdminFlow => 'Parcours admin';

  @override
  String get aiDecisionDemoTitle => 'AI Decision Workbench';

  @override
  String get exampleInterviewSpineSection => 'Commencer ici';

  @override
  String get exampleDepthDemosSection => 'Autres démos';

  @override
  String get exampleArchiveDemosSection => 'Archives';

  @override
  String get realtimeMarketSkeletonPairLabel => 'BTC/USDT';

  @override
  String get realtimeMarketSkeletonPricePlaceholder => '12 345,67';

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
