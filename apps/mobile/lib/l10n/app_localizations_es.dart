// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get onlineTherapyAdminVerified => 'Verificado';

  @override
  String get onlineTherapyAdminUnverified => 'No verificado';

  @override
  String get onlineTherapyAdminVerify => 'Verificar';

  @override
  String get onlineTherapyAdminRevoke => 'Revocar verificación';

  @override
  String get onlineTherapyAdminNoCandidates => 'No hay terapeutas para revisar';

  @override
  String get onlineTherapyAdminNoEvents => 'Aún no hay eventos de auditoría';

  @override
  String get onlineTherapyAdminDenied => 'Se requiere acceso de administrador';

  @override
  String get onlineTherapyAdminLoadFailed =>
      'No se pudo cargar ni actualizar la vista de administrador';

  @override
  String get onlineTherapyAdminAuditBookingCreated => 'Cita reservada';

  @override
  String get onlineTherapyAdminAuditBookingCancelled => 'Cita cancelada';

  @override
  String get onlineTherapyAdminAuditVerificationChanged =>
      'Verificación del terapeuta cambiada';

  @override
  String get onlineTherapyConnectedTitle => 'Demo de reserva conectada';

  @override
  String get onlineTherapyConnectedUnavailable =>
      'La reserva conectada necesita un backend de demostración configurado e inicio de sesión en Supabase';

  @override
  String get onlineTherapyConnectedLoadFailed =>
      'No se pudieron cargar ni actualizar las reservas. Inténtalo de nuevo';

  @override
  String get onlineTherapyConnectedDate => 'Fecha de disponibilidad (UTC)';

  @override
  String get onlineTherapyConnectedNoSlots =>
      'No hay horarios disponibles para esta fecha';

  @override
  String get onlineTherapyConnectedNoAppointments => 'Aún no hay citas';

  @override
  String get onlineTherapyConnectedMessages => 'Mensajes';

  @override
  String get onlineTherapyConnectedMessagesEmpty => 'Aún no hay mensajes.';

  @override
  String get onlineTherapyConnectedMessagesUnavailable =>
      'Los mensajes de esta cita no están disponibles.';

  @override
  String get onlineTherapyConnectedMessagesLoadFailed =>
      'No se pudieron cargar los mensajes. Inténtalo de nuevo.';

  @override
  String get onlineTherapyConnectedMessageSendFailed =>
      'No se pudo confirmar el envío. Inténtalo de nuevo.';

  @override
  String get onlineTherapyConnectedMessageRejected =>
      'No se pudo enviar el mensaje. Revisa el texto e inténtalo de nuevo.';

  @override
  String get onlineTherapyConnectedMessageInput => 'Escribe un mensaje';

  @override
  String get onlineTherapyConnectedMessageOwn => 'Tú';

  @override
  String get onlineTherapyConnectedMessageDiscard => 'Descartar borrador';

  @override
  String get onlineTherapyConnectedMessageSent => 'Mensaje enviado.';

  @override
  String get autoLabel => 'Automático';

  @override
  String get pausedLabel => 'Pausado';

  @override
  String nextAutoDecrementIn(int s) {
    return 'Próxima disminución automática en: ${s}s';
  }

  @override
  String get autoDecrementPaused => 'Disminución automática en pausa';

  @override
  String get lastChangedLabel => 'Último cambio:';

  @override
  String get appTitle => 'Flutter BLoC App';

  @override
  String get homeTitle => 'Inicio';

  @override
  String get pushCountLabel => 'Contador actual:';

  @override
  String get incrementTooltip => 'Incrementar';

  @override
  String get decrementTooltip => 'Disminuir';

  @override
  String get loadErrorMessage => 'No se pudo cargar el contador guardado';

  @override
  String get saveErrorMessage => 'No se pudo guardar el contador';

  @override
  String get startAutoHint => 'Si el contador es 0, toca + para iniciar auto';

  @override
  String get cannotGoBelowZero => 'El contador no puede ser inferior a 0';

  @override
  String get openExampleTooltip => 'Abrir página de ejemplo';

  @override
  String get openCaseStudyDemoTooltip => 'Abrir demo de caso clínico dental';

  @override
  String get openCalculatorTooltip => 'Abrir calculadora de pagos';

  @override
  String get examplePageTitle => 'Demos de funciones';

  @override
  String get examplePageDescription =>
      'Explora los flujos principales, las integraciones nativas y otras demos. Empieza por Contador, Tareas, Chat y Ajustes.';

  @override
  String get exampleBackButtonLabel => 'Volver al contador';

  @override
  String get exampleNativeInfoButton => 'Obtener info nativa';

  @override
  String get exampleNativeInfoTitle => 'Información de la plataforma';

  @override
  String get exampleNativeInfoError =>
      'No se pudieron obtener los datos nativos de la plataforma.';

  @override
  String get exampleNativeInfoDialogTitle => 'Detalles de la plataforma';

  @override
  String get exampleNativeInfoDialogPlatformLabel => 'Plataforma';

  @override
  String get exampleNativeInfoDialogVersionLabel => 'Versión';

  @override
  String get exampleNativeInfoDialogManufacturerLabel => 'Fabricante';

  @override
  String get exampleNativeInfoDialogModelLabel => 'Modelo';

  @override
  String get exampleNativeInfoDialogBatteryLabel => 'Nivel de batería';

  @override
  String get exampleDialogCloseButton => 'Cerrar';

  @override
  String get exampleRunIsolatesButton => 'Ejecutar ejemplos con aislados';

  @override
  String get exampleIsolateParallelPending => 'Ejecutando tareas paralelas...';

  @override
  String exampleIsolateFibonacciLabel(int input, int value) {
    return 'Fibonacci($input) = $value';
  }

  @override
  String exampleIsolateParallelComplete(String values, int milliseconds) {
    return 'Valores duplicados en paralelo: $values (terminado en $milliseconds ms)';
  }

  @override
  String get calculatorTitle => 'Calculadora de pagos';

  @override
  String get calculatorSummaryHeader => 'Resumen de pago';

  @override
  String get calculatorResultLabel => 'Resultado';

  @override
  String get calculatorSubtotalLabel => 'Subtotal';

  @override
  String calculatorTaxLabel(String rate) {
    return 'Impuesto ($rate)';
  }

  @override
  String calculatorTipLabel(String rate) {
    return 'Propina ($rate)';
  }

  @override
  String get calculatorTotalLabel => 'Monto a cobrar';

  @override
  String get calculatorTaxPresetsLabel => 'Impuestos rápidos';

  @override
  String get calculatorCustomTaxLabel => 'Impuesto personalizado';

  @override
  String get calculatorCustomTaxDialogTitle => 'Impuesto personalizado';

  @override
  String get calculatorCustomTaxFieldLabel => 'Porcentaje de impuesto';

  @override
  String get calculatorResetTax => 'Restablecer impuesto';

  @override
  String get calculatorTipRateLabel => 'Propinas rápidas';

  @override
  String get calculatorCustomTipLabel => 'Propina personalizada';

  @override
  String get calculatorResetTip => 'Borrar propina';

  @override
  String get calculatorCustomTipDialogTitle => 'Propina personalizada';

  @override
  String get calculatorCustomTipFieldLabel => 'Porcentaje de propina';

  @override
  String get calculatorCancel => 'Cancelar';

  @override
  String get calculatorApply => 'Aplicar';

  @override
  String get calculatorKeypadHeader => 'Teclado';

  @override
  String get calculatorClearLabel => 'Limpiar';

  @override
  String get calculatorBackspace => 'Retroceso';

  @override
  String get calculatorPercentCommand => 'Porcentaje';

  @override
  String get calculatorToggleSign => 'Cambiar signo';

  @override
  String get calculatorDecimalPointLabel => 'Punto decimal';

  @override
  String get calculatorErrorTitle => 'Error';

  @override
  String get calculatorErrorDivisionByZero => 'No se puede dividir entre cero';

  @override
  String get calculatorErrorInvalidResult =>
      'El resultado no es un número válido';

  @override
  String get calculatorErrorNonPositiveTotal =>
      'El total debe ser mayor que cero';

  @override
  String get calculatorEquals => 'Calcular total';

  @override
  String get calculatorPaymentTitle => 'Resumen de pago';

  @override
  String get calculatorNewCalculation => 'Nueva operación';

  @override
  String get settingsBiometricPrompt =>
      'Autentícate para abrir la configuración';

  @override
  String get settingsBiometricFailed => 'No se pudo verificar tu identidad.';

  @override
  String get settingsBiometricUnavailable =>
      'La autenticación biométrica no está disponible en la web. Se abrirá la configuración igualmente.';

  @override
  String get openChartsTooltip => 'Abrir gráficos';

  @override
  String get openGraphqlTooltip => 'Explorar demo GraphQL';

  @override
  String get openSettingsTooltip => 'Abrir configuración';

  @override
  String get settingsPageTitle => 'Configuración';

  @override
  String get settingsThrowTestException => 'Lanzar excepción de prueba';

  @override
  String get accountSectionTitle => 'Cuenta';

  @override
  String accountSignedInAs(String name) {
    return 'Has iniciado sesión como $name';
  }

  @override
  String get accountSignedOutLabel => 'No has iniciado sesión.';

  @override
  String get accountSignInButton => 'Iniciar sesión';

  @override
  String get accountManageButton => 'Administrar cuenta';

  @override
  String get accountGuestLabel => 'Cuenta de invitado en uso';

  @override
  String get accountGuestDescription =>
      'Has iniciado sesión de forma anónima. Crea una cuenta para sincronizar tus datos entre dispositivos.';

  @override
  String get accountUpgradeButton => 'Crear o vincular cuenta';

  @override
  String get themeSectionTitle => 'Apariencia';

  @override
  String get themeModeSystem => 'Predeterminado del sistema';

  @override
  String get themeModeLight => 'Claro';

  @override
  String get themeModeDark => 'Oscuro';

  @override
  String get languageSectionTitle => 'Idioma';

  @override
  String get languageSystemDefault => 'Usar idioma del dispositivo';

  @override
  String get languageEnglish => 'Inglés';

  @override
  String get languageTurkish => 'Turco';

  @override
  String get languageGerman => 'Alemán';

  @override
  String get languageFrench => 'Francés';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageArabic => 'Árabe';

  @override
  String get appInfoSectionTitle => 'Información de la app';

  @override
  String get settingsRemoteConfigSectionTitle => 'Configuración remota';

  @override
  String get settingsRemoteConfigStatusIdle =>
      'Esperando la primera actualización';

  @override
  String get settingsRemoteConfigStatusLoading =>
      'Cargando los valores más recientes...';

  @override
  String get settingsRemoteConfigStatusLoaded => 'Últimos valores cargados';

  @override
  String get settingsRemoteConfigStatusError =>
      'No se pudo cargar la configuración remota';

  @override
  String get settingsRemoteConfigErrorLabel => 'Último error';

  @override
  String get remoteConfigAwesomeFeatureEnabled =>
      'La función Awesome está activada';

  @override
  String get settingsRemoteConfigFlagLabel => 'Indicador de la función Awesome';

  @override
  String get settingsRemoteConfigFlagEnabled => 'Activado';

  @override
  String get settingsRemoteConfigFlagDisabled => 'Desactivado';

  @override
  String get settingsRemoteConfigTestValueLabel => 'Valor de prueba';

  @override
  String get settingsRemoteConfigTestValueEmpty => 'Sin definir';

  @override
  String get settingsRemoteConfigRetryButton => 'Reintentar carga';

  @override
  String get settingsRemoteConfigClearCacheButton => 'Borrar caché de config';

  @override
  String get settingsSyncDiagnosticsTitle => 'Diagnósticos de sincronización';

  @override
  String get settingsSyncDiagnosticsEmpty =>
      'Aún no hay ejecuciones de sincronización.';

  @override
  String settingsSyncLastRunLabel(String timestamp) {
    return 'Última ejecución: $timestamp';
  }

  @override
  String settingsSyncOperationsLabel(int processed, int failed) {
    return 'Ops: $processed procesadas, $failed fallidas';
  }

  @override
  String settingsSyncPendingLabel(int count) {
    return 'Pendientes al inicio: $count';
  }

  @override
  String settingsSyncPrunedLabel(int count) {
    return 'Depurados: $count';
  }

  @override
  String settingsSyncDurationLabel(int ms) {
    return 'Duración: ${ms}ms';
  }

  @override
  String get settingsSyncHistoryTitle => 'Ejecuciones recientes de sync';

  @override
  String get settingsGraphqlCacheSectionTitle => 'Caché de GraphQL';

  @override
  String get settingsGraphqlCacheDescription =>
      'Borra los países/continentes en caché usados por la demo GraphQL. Los datos se renovarán en la siguiente carga.';

  @override
  String get settingsGraphqlCacheClearButton => 'Limpiar caché de GraphQL';

  @override
  String get settingsGraphqlCacheClearedMessage => 'Caché de GraphQL limpiada';

  @override
  String get settingsGraphqlCacheErrorMessage =>
      'No se pudo limpiar la caché de GraphQL';

  @override
  String get settingsProfileCacheSectionTitle => 'Caché de perfil';

  @override
  String get settingsProfileCacheDescription =>
      'Borra la instantánea de perfil guardada localmente que permite mostrar la pantalla de perfil sin conexión.';

  @override
  String get settingsProfileCacheClearButton => 'Borrar caché de perfil';

  @override
  String get settingsProfileCacheClearedMessage =>
      'Se borró el caché de perfil';

  @override
  String get settingsProfileCacheErrorMessage =>
      'No se pudo borrar el caché de perfil';

  @override
  String settingsDiagnosticsLastSyncedAt(
    String formattedDate,
    String formattedTime,
  ) {
    return 'Última sincronización: $formattedDate $formattedTime';
  }

  @override
  String settingsDiagnosticsCacheSizeKb(int kilobytes) {
    return 'Tamaño de caché: $kilobytes KB';
  }

  @override
  String settingsDiagnosticsDataSource(String name) {
    return 'Origen: $name';
  }

  @override
  String get networkRetryingSnackBarMessage => 'Reintentando…';

  @override
  String get appInfoVersionLabel => 'Versión';

  @override
  String get appInfoBuildNumberLabel => 'Número de compilación';

  @override
  String get appInfoLoadingLabel => 'Cargando información de la app...';

  @override
  String get appInfoLoadErrorLabel =>
      'No se pudo cargar la información de la app.';

  @override
  String get appInfoRetryButtonLabel => 'Reintentar';

  @override
  String get openChatTooltip => 'Chatear con IA';

  @override
  String get openGenuiDemoTooltip => 'Demo GenUI';

  @override
  String get openGoogleMapsTooltip => 'Abrir demo de Google Maps';

  @override
  String get openWhiteboardTooltip => 'Abrir Whiteboard';

  @override
  String get openMarkdownEditorTooltip => 'Abrir Editor de Markdown';

  @override
  String get openTodoTooltip => 'Abrir Lista de Tareas';

  @override
  String get openWalletconnectAuthTooltip => 'Conectar billetera';

  @override
  String get chatPageTitle => 'Chat con IA';

  @override
  String get chatTransportSupabase => 'Supabase';

  @override
  String get chatTransportDirect => 'Directo';

  @override
  String get chatTransportSupabaseSemanticsLabel =>
      'Supabase. Las respuestas usan el proxy de Supabase Edge; Hugging Face se ejecuta en el servidor.';

  @override
  String get chatTransportDirectSemanticsLabel =>
      'Directo. La aplicación llama a Hugging Face directamente.';

  @override
  String get chatTransportRenderOrchestration => 'Orquestación';

  @override
  String get chatTransportRenderOrchestrationSemanticsLabel =>
      'Orquestación. Las respuestas usan tu servicio de FastAPI Cloud, que enruta a Hugging Face.';

  @override
  String get chatFastApiCloudBadgeLabel => 'FastAPI Cloud';

  @override
  String get chatFastApiCloudBadgeSemanticsLabel =>
      'FastAPI Cloud. La orquestación se ejecuta en FastAPI Cloud.';

  @override
  String get chatModelAuto => 'Auto';

  @override
  String get chatRenderStrictMode =>
      'Demo de FastAPI Cloud en modo estricto; sin alternativa de respaldo.';

  @override
  String get chatAuthRefreshRequired =>
      'Vuelve a iniciar sesión para seguir usando la demo de chat en FastAPI Cloud.';

  @override
  String get chatSessionEnded =>
      'Tu sesión terminó. Inicia un chat nuevo tras iniciar sesión.';

  @override
  String get chatSwitchAccount =>
      'Cambia de cuenta para actualizar las credenciales de la demo de FastAPI Cloud.';

  @override
  String get chatTokenMissing =>
      'Falta el token de Hugging Face. Comprueba la conexión e inténtalo de nuevo.';

  @override
  String get chatOrchestrationTooltip =>
      'Enrutado en el servidor entre modelos cuando se elige Auto.';

  @override
  String get chatOfflineBadgeLabel => 'Sin conexión';

  @override
  String get chatOfflineBadgeSemanticsLabel =>
      'Sin conexión. Los mensajes se sincronizarán cuando vuelvas a estar en línea.';

  @override
  String get chatInputHint => 'Pregunta lo que quieras al asistente...';

  @override
  String get searchHint => 'Buscar...';

  @override
  String get retryButtonLabel => 'REINTENTAR';

  @override
  String get featureLoadError =>
      'No se pudo cargar esta función. Inténtalo de nuevo.';

  @override
  String get chatSendButton => 'Enviar mensaje';

  @override
  String get chatEmptyState => 'Comienza la conversación enviando un mensaje.';

  @override
  String get chatModelLabel => 'Modelo';

  @override
  String get chatModelGptOss20b => 'GPT-OSS-20B';

  @override
  String get chatModelGptOss120b => 'GPT-OSS-120B';

  @override
  String get chatHistoryShowTooltip => 'Mostrar historial';

  @override
  String get chatHistoryHideTooltip => 'Ocultar historial';

  @override
  String get chatHistoryPanelTitle => 'Historial de conversaciones';

  @override
  String get chatHistoryStartNew => 'Iniciar nueva conversación';

  @override
  String get chatHistoryClearAll => 'Eliminar historial';

  @override
  String get chatHistoryDeleteConversation => 'Eliminar conversación';

  @override
  String get chatHistoryClearAllWarning =>
      'Esto eliminará permanentemente todas las conversaciones guardadas.';

  @override
  String get chatMessageStatusPending => 'Sincronización pendiente';

  @override
  String get chatMessageStatusSyncing => 'Sincronizando…';

  @override
  String get chatMessageStatusOffline =>
      'Sin conexión: se enviará al conectarse';

  @override
  String get registerTitle => 'Registrarse';

  @override
  String get registerFullNameLabel => 'Nombre completo';

  @override
  String get registerFullNameHint => 'María Pérez';

  @override
  String get registerEmailLabel => 'Correo electrónico';

  @override
  String get registerEmailHint => 'maria.perez@example.com';

  @override
  String get registerPhoneLabel => 'Número de teléfono';

  @override
  String get registerPhoneHint => '5551234567';

  @override
  String get registerCountryPickerTitle => 'Elige tu código de país';

  @override
  String get registerPasswordLabel => 'Contraseña';

  @override
  String get registerPasswordHint => 'Crear contraseña';

  @override
  String get registerConfirmPasswordLabel => 'Confirmar contraseña';

  @override
  String get registerConfirmPasswordHint => 'Vuelve a escribir la contraseña';

  @override
  String get registerSubmitButton => 'Siguiente';

  @override
  String get registerDialogTitle => 'Registro completado';

  @override
  String registerDialogMessage(String name) {
    return '¡Bienvenido a bordo, $name!';
  }

  @override
  String get registerDialogOk => 'Aceptar';

  @override
  String get registerFullNameEmptyError => 'Ingresa tu nombre completo';

  @override
  String get registerFullNameTooShortError =>
      'El nombre debe tener al menos 2 caracteres';

  @override
  String get registerEmailEmptyError => 'Ingresa tu correo electrónico';

  @override
  String get registerEmailInvalidError =>
      'Ingresa un correo electrónico válido';

  @override
  String get registerPasswordEmptyError => 'Ingresa tu contraseña';

  @override
  String get registerPasswordTooShortError =>
      'La contraseña debe tener al menos 8 caracteres';

  @override
  String get registerPasswordLettersAndNumbersError => 'Usa letras y números';

  @override
  String get registerPasswordWhitespaceError =>
      'La contraseña no puede contener espacios';

  @override
  String get registerTermsCheckboxPrefix => 'He leído y acepto los ';

  @override
  String get registerTermsCheckboxSuffix => '.';

  @override
  String get registerTermsLinkLabel => 'Términos y Condiciones';

  @override
  String get registerTermsError => 'Debes aceptar los términos para continuar';

  @override
  String get registerTermsDialogTitle => 'Términos y Condiciones';

  @override
  String get registerTermsDialogBody =>
      'Al crear una cuenta te comprometes a usar la aplicación de forma responsable, respetar a otros usuarios y cumplir con todas las leyes aplicables. Aceptas nuestra política de privacidad, reconoces que la disponibilidad del servicio puede cambiar y aceptas que tu cuenta puede suspenderse en caso de uso indebido o violaciones de estos términos.';

  @override
  String get registerTermsAcceptButton => 'Aceptar';

  @override
  String get registerTermsRejectButton => 'Cancelar';

  @override
  String get registerTermsPrompt =>
      'Revisa y acepta los términos antes de continuar.';

  @override
  String get registerTermsButtonLabel => 'Leer términos y condiciones';

  @override
  String get registerTermsSheetTitle => 'Términos y condiciones';

  @override
  String get registerTermsSheetBody =>
      'Esta aplicación de demostración debe usarse de forma responsable. Al registrarte aceptas proteger tus credenciales, cumplir con las leyes aplicables y entender que el contenido es meramente ilustrativo y puede cambiar sin previo aviso. Si no estás de acuerdo, interrumpe el proceso de registro.';

  @override
  String get registerTermsDialogAcknowledge => 'He leído los términos';

  @override
  String get registerTermsCheckboxLabel => 'Acepto los términos y condiciones';

  @override
  String get registerTermsCheckboxDisabledHint =>
      'Lee los términos antes de aceptarlos.';

  @override
  String get registerTermsNotAcceptedError =>
      'Debes aceptar los términos para continuar.';

  @override
  String get registerConfirmPasswordEmptyError => 'Confirma tu contraseña';

  @override
  String get registerConfirmPasswordMismatchError =>
      'Las contraseñas no coinciden';

  @override
  String get registerPhoneEmptyError => 'Ingresa tu número de teléfono';

  @override
  String get registerPhoneInvalidError => 'Introduce entre 6 y 15 dígitos';

  @override
  String get profilePageTitle => 'Perfil';

  @override
  String get anonymousSignInButton => 'Continuar como invitado';

  @override
  String get anonymousSignInDescription =>
      'Puedes probar la app sin crear una cuenta. Más tarde podrás mejorar desde Configuración.';

  @override
  String get anonymousSignInFailed =>
      'No se pudo iniciar la sesión de invitado. Inténtalo de nuevo.';

  @override
  String get anonymousUpgradeHint =>
      'Actualmente usas una sesión de invitado. Inicia sesión para conservar tus datos para el futuro.';

  @override
  String get authErrorInvalidEmail => 'La dirección de correo parece inválida.';

  @override
  String get authErrorUserDisabled =>
      'Esta cuenta está deshabilitada. Ponte en contacto con el soporte.';

  @override
  String get authErrorUserNotFound =>
      'No encontramos una cuenta con esos datos.';

  @override
  String get authErrorWrongPassword =>
      'La contraseña es incorrecta. Verifícala e inténtalo de nuevo.';

  @override
  String get authErrorEmailInUse =>
      'Ese correo ya está vinculado a otra cuenta.';

  @override
  String get authErrorOperationNotAllowed =>
      'Este método de inicio de sesión está deshabilitado. Prueba otra opción.';

  @override
  String get authErrorWeakPassword =>
      'Elige una contraseña más segura antes de continuar.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Vuelve a iniciar sesión para completar esta acción.';

  @override
  String get authErrorCredentialInUse =>
      'Esas credenciales ya están asociadas a otra cuenta.';

  @override
  String get authErrorInvalidCredential =>
      'Las credenciales proporcionadas son inválidas o han expirado.';

  @override
  String get authErrorGeneric =>
      'No pudimos completar la solicitud. Inténtalo de nuevo.';

  @override
  String get authErrorNetworkRequestFailed =>
      'Compruebe su conexión e inténtelo de nuevo.';

  @override
  String get authErrorTooManyRequests =>
      'Demasiados intentos. Espere antes de intentarlo de nuevo.';

  @override
  String chatHistoryDeleteConversationWarning(String title) {
    return '¿Eliminar \"$title\"?';
  }

  @override
  String get cancelButtonLabel => 'Cancelar';

  @override
  String get okButtonLabel => 'OK';

  @override
  String get doneButtonLabel => 'Listo';

  @override
  String get logoutButtonLabel => 'Cerrar sesión';

  @override
  String get sendButtonLabel => 'Enviar';

  @override
  String get retryButtonShortLabel => 'Reintentar';

  @override
  String get conversationHintLabel => 'Conversation';

  @override
  String get selectAppointmentHintLabel => 'Seleccionar cita';

  @override
  String get cameraLabel => 'Cámara';

  @override
  String get microphoneLabel => 'Micrófono';

  @override
  String get cameraPermissionGrantedLabel => 'Permiso de cámara concedido';

  @override
  String get microphonePermissionGrantedLabel =>
      'Permiso de micrófono concedido';

  @override
  String get createSessionButtonLabel => 'Crear sesión';

  @override
  String get joinButtonLabel => 'Unirse';

  @override
  String get approveButtonLabel => 'Aprobar';

  @override
  String get bookButtonLabel => 'Reservar';

  @override
  String get bookedLabel => 'Reservado';

  @override
  String get cancelledLabel => 'Cancelado';

  @override
  String get typeMessageHint => 'Escribe un mensaje…';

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
  String get deleteButtonLabel => 'Eliminar';

  @override
  String get chatHistoryEmpty => 'Todavía no hay conversaciones guardadas.';

  @override
  String chatHistoryConversationTitle(int index) {
    return 'Conversación $index';
  }

  @override
  String chatHistoryUpdatedAt(String timestamp) {
    return 'Actualizado $timestamp';
  }

  @override
  String get chartPageTitle => 'Precio de Bitcoin (USD)';

  @override
  String get chartPageDescription =>
      'Precio de cierre de los últimos 7 días (fuente: CoinGecko)';

  @override
  String get chartPageError => 'No se pudieron cargar los datos del gráfico.';

  @override
  String get chartPageEmpty => 'Aún no hay datos del gráfico.';

  @override
  String get chartZoomToggleLabel => 'Activar zoom con gestos';

  @override
  String get chartDataSourceCache => 'Caché';

  @override
  String get chartDataSourceSupabaseEdge => 'Supabase (Edge)';

  @override
  String get chartDataSourceSupabaseTables => 'Supabase (Tablas)';

  @override
  String get chartDataSourceFirebaseCloud => 'Firebase (Cloud)';

  @override
  String get chartDataSourceFirebaseFirestore => 'Firebase (Firestore)';

  @override
  String get chartDataSourceRemote => 'Remoto';

  @override
  String get graphqlSampleTitle => 'Países GraphQL';

  @override
  String get graphqlSampleFilterLabel => 'Filtrar por continente';

  @override
  String get graphqlSampleAllContinents => 'Todos los continentes';

  @override
  String get graphqlSampleErrorTitle => 'Algo salió mal';

  @override
  String get graphqlSampleGenericError =>
      'No pudimos cargar los países en este momento.';

  @override
  String get graphqlSampleRetryButton => 'Intentar de nuevo';

  @override
  String get graphqlSampleEmpty =>
      'Ningún país coincide con los filtros seleccionados.';

  @override
  String get graphqlSampleCapitalLabel => 'Capital';

  @override
  String get graphqlSampleCurrencyLabel => 'Moneda';

  @override
  String get graphqlSampleNetworkError =>
      'Error de red. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get graphqlSampleInvalidRequestError =>
      'La solicitud fue rechazada. Prueba con otro filtro.';

  @override
  String get graphqlSampleServerError =>
      'El servicio no está disponible. Vuelve a intentarlo más tarde.';

  @override
  String get graphqlSampleDataError =>
      'Se recibió una respuesta inesperada. Intenta de nuevo.';

  @override
  String get graphqlSampleDataSourceCache => 'Caché';

  @override
  String get graphqlSampleDataSourceSupabaseEdge => 'Supabase (Edge)';

  @override
  String get graphqlSampleDataSourceSupabaseTables => 'Supabase (Tablas)';

  @override
  String get graphqlSampleDataSourceRemote => 'Remoto';

  @override
  String get exampleWebsocketButton => 'Abrir demostración de WebSocket';

  @override
  String get exampleEventBusDemoButton => 'Abrir demo de Event Bus';

  @override
  String get exampleNativePlatformShowcaseButton =>
      'Abrir vitrina de plataforma nativa';

  @override
  String get nativePlatformShowcaseTitle => 'Vitrina de plataforma nativa';

  @override
  String get nativePlatformShowcaseIntro =>
      'Flutter se ejecuta en muchas plataformas. Esta página llama a Swift, Kotlin y C/C++ desde Dart para mostrar cómo encaja el código que no es Dart detrás de repositorios y canales.';

  @override
  String get nativePlatformShowcaseInteropTitle => 'Interop nativa en vivo';

  @override
  String get nativePlatformShowcaseInteropSubtitle =>
      'Cada fila es una llamada real de Dart al código host o nativo en este dispositivo.';

  @override
  String get nativePlatformShowcaseInteropSwiftLabel =>
      'Dart → Swift (MethodChannel)';

  @override
  String get nativePlatformShowcaseInteropKotlinLabel =>
      'Dart → Kotlin (MethodChannel)';

  @override
  String get nativePlatformShowcaseInteropCppLabel => 'Dart → C/C++ (FFI)';

  @override
  String get nativePlatformShowcaseInteropStatusSuccess => 'Correcto';

  @override
  String get nativePlatformShowcaseInteropStatusUnavailable =>
      'No disponible en esta plataforma';

  @override
  String get nativePlatformShowcaseInteropStatusFailed => 'Llamada fallida';

  @override
  String get nativePlatformShowcaseRuntimePlatformLabel =>
      'Plataforma en ejecución';

  @override
  String get nativePlatformShowcaseUiFamilyLabel => 'Familia de UI';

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
      'Incrustación de vistas nativas';

  @override
  String get nativePlatformShowcaseCapabilityNativeViewEmbeddingSummary =>
      'Incrusta superficies UI nativas en diseños Flutter cuando los widgets no bastan.';

  @override
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerTitle =>
      'Empaquetado de plataforma';

  @override
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerSummary =>
      'Distribuye y actualiza paquetes de plataforma junto al bundle de Flutter.';

  @override
  String get nativePlatformShowcaseCapabilityNativeCodeInteropTitle =>
      'Interop de código nativo';

  @override
  String get nativePlatformShowcaseCapabilityNativeCodeInteropSummary =>
      'Llama a lenguajes de plataforma detrás de repositorios y canales.';

  @override
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsTitle =>
      'Gráficos de bajo nivel';

  @override
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsSummary =>
      'Accede a APIs con GPU cuando el lienzo de Flutter se queda corto.';

  @override
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesTitle =>
      'Gestos adaptativos';

  @override
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesSummary =>
      'Ajusta movimiento, háptica y navegación a las expectativas de cada plataforma.';

  @override
  String get nativePlatformShowcaseLesson1Title => 'Componer, no reemplazar';

  @override
  String get nativePlatformShowcaseLesson1Body =>
      'Flutter puede integrarse con vistas nativas de plataforma en lugar de reemplazarlas.';

  @override
  String get nativePlatformShowcaseLesson2Title => 'Desacoplar design systems';

  @override
  String get nativePlatformShowcaseLesson2Body =>
      'Los design systems deben desacoplarse de la lógica central de la app.';

  @override
  String get nativePlatformShowcaseLesson3Title =>
      'Aislar comportamiento de plataforma';

  @override
  String get nativePlatformShowcaseLesson3Body =>
      'El comportamiento específico de plataforma debe aislarse, no dispersarse en widgets.';

  @override
  String get nativePlatformShowcaseLesson4Title => 'Abstraer interop nativa';

  @override
  String get nativePlatformShowcaseLesson4Body =>
      'La interop nativa debe ir detrás de abstracciones para mantener la app testeable.';

  @override
  String get nativePlatformShowcaseLoadError =>
      'No se pudieron cargar los datos de la vitrina.';

  @override
  String get nativePlatformShowcaseRetry => 'Reintentar';

  @override
  String get nativePlatformShowcaseTelemetryTitle =>
      'Flujo de telemetría nativa';

  @override
  String get nativePlatformShowcaseTelemetrySubtitle =>
      'Las muestras nativas de alta frecuencia se agregan fuera del hilo principal y se entregan como eventos EventChannel limitados.';

  @override
  String get nativePlatformShowcaseTelemetryWaiting =>
      'Esperando telemetría nativa…';

  @override
  String get nativePlatformShowcaseTelemetryUnavailable =>
      'El flujo de telemetría nativa no está disponible en esta plataforma.';

  @override
  String get nativePlatformShowcaseTelemetryFailed =>
      'El flujo de telemetría nativa falló.';

  @override
  String get nativePlatformShowcaseTelemetrySourceRateLabel =>
      'Frecuencia de origen';

  @override
  String get nativePlatformShowcaseTelemetryDeliveredRateLabel =>
      'Frecuencia de entrega';

  @override
  String get nativePlatformShowcaseTelemetrySampleCountLabel =>
      'Muestras por evento';

  @override
  String get nativePlatformShowcaseTelemetryDroppedCountLabel =>
      'Muestras descartadas';

  @override
  String get nativePlatformShowcaseTelemetryAverageValueLabel =>
      'Promedio más reciente';

  @override
  String get nativePlatformShowcaseTelemetryValueAgeLabel => 'Edad del valor';

  @override
  String get nativePlatformShowcaseTelemetryReceiptAgeLabel =>
      'Edad de recepción';

  @override
  String get nativePlatformShowcaseTelemetryValueStale =>
      'El valor mostrado está obsoleto';

  @override
  String get nativePlatformShowcaseTelemetryValueFresh =>
      'El valor mostrado está fresco';

  @override
  String get nativePlatformShowcaseTelemetrySourceLive =>
      'La fuente está activa';

  @override
  String get nativePlatformShowcaseTelemetrySourceQuiet =>
      'Recepción de fuente agotada';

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
      'Vista de plataforma nativa';

  @override
  String get nativePlatformShowcasePlatformViewBody =>
      'Este banner es un UiKitView o AndroidView real alojado por factories Swift/Kotlin personalizadas.';

  @override
  String get nativePlatformShowcasePlatformViewUnavailable =>
      'La incrustación de vistas nativas está disponible en dispositivos iOS y Android.';

  @override
  String get nativePlatformShowcaseActionsTitle => 'Acciones nativas';

  @override
  String get nativePlatformShowcaseActionsSubtitle =>
      'Llama comandos MethodChannel del host para háptica y la hoja de compartir del sistema.';

  @override
  String get nativePlatformShowcaseHapticButton => 'Activar háptica';

  @override
  String get nativePlatformShowcaseShareButton => 'Compartir texto demo';

  @override
  String get nativePlatformShowcaseShareDemoText =>
      'Hola desde la vitrina nativa de Flutter';

  @override
  String get nativePlatformShowcaseActionSuccess => 'Éxito';

  @override
  String get nativePlatformShowcaseActionFailed => 'Falló';

  @override
  String get nativePlatformShowcaseActionUnavailable => 'No disponible';

  @override
  String get nativePlatformShowcaseLastActionLabel => 'Última acción';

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
  String get eventBusDemoTitle => 'Demo de Event Bus';

  @override
  String get eventBusDemoIntro =>
      'Simula comunicación desacoplada: el panel de inicio de sesión publica eventos; los paneles de inicio y notificaciones escuchan sin referenciarse. Usa Event Bus con moderación para señales globales — mantén el estado de pantalla en Cubit/BLoC.';

  @override
  String get eventBusDemoLoginPanelTitle =>
      'Pantalla de inicio de sesión (publicador)';

  @override
  String get eventBusDemoHomePanelTitle => 'Pantalla de inicio (escucha)';

  @override
  String get eventBusDemoNotificationPanelTitle =>
      'Servicio de notificaciones (escucha)';

  @override
  String get eventBusDemoUserIdLabel => 'ID de usuario';

  @override
  String get eventBusDemoLoginButton => 'Disparar UserLoggedInEvent';

  @override
  String get eventBusDemoLogoutButton => 'Disparar UserLoggedOutEvent';

  @override
  String get eventBusDemoHomeWaiting => 'Esperando UserLoggedInEvent…';

  @override
  String eventBusDemoHomeActive(String userId, int count) {
    return 'El usuario $userId está activo. Inicio actualizado $count vez/veces.';
  }

  @override
  String get eventBusDemoNotificationIdle => 'Canal push inactivo.';

  @override
  String eventBusDemoNotificationConnected(String userId) {
    return 'Push conectado para el usuario $userId.';
  }

  @override
  String get eventBusDemoGuidance =>
      'Buen uso: analíticas, toasts, enlaces sueltos entre módulos. Evitar: estado UI principal y flujos de negocio — usa Cubit/BLoC. Cancela suscripciones en dispose().';

  @override
  String get exampleGoogleMapsButton => 'Abrir demo de Google Maps';

  @override
  String exampleNativeBatteryLabel(int percent) {
    return 'Nivel de batería: $percent% ';
  }

  @override
  String get websocketDemoTitle => 'Demostración WebSocket';

  @override
  String get websocketDemoWebUnsupported =>
      'La demo de WebSocket aún no está disponible en compilaciones web.';

  @override
  String get websocketReconnectTooltip => 'Reconectar';

  @override
  String get websocketEmptyState =>
      'Aún no hay mensajes. Envía un mensaje para comenzar.';

  @override
  String get websocketMessageHint => 'Escribe un mensaje';

  @override
  String get websocketSendButton => 'Enviar';

  @override
  String websocketStatusConnected(String endpoint) {
    return 'Conectado a $endpoint';
  }

  @override
  String websocketStatusConnecting(String endpoint) {
    return 'Conectando a $endpoint...';
  }

  @override
  String websocketErrorLabel(String error) {
    return 'Error de WebSocket: $error';
  }

  @override
  String get googleMapsPageTitle => 'Demostración de Google Maps';

  @override
  String get googleMapsPageGenericError =>
      'No pudimos cargar los datos del mapa.';

  @override
  String get googleMapsPageControlsHeading => 'Controles del mapa';

  @override
  String get googleMapsPageMapTypeNormal => 'Mostrar mapa estándar';

  @override
  String get googleMapsPageMapTypeHybrid => 'Mostrar mapa híbrido';

  @override
  String get googleMapsPageTrafficToggle => 'Mostrar tráfico en tiempo real';

  @override
  String get googleMapsPageApiKeyHelp =>
      'Añade las claves de API de Google Maps a los proyectos nativos para ver mosaicos en vivo.';

  @override
  String get googleMapsPageEmptyLocations =>
      'Sin ubicaciones disponibles todavía.';

  @override
  String get googleMapsPageLocationsHeading => 'Lugares destacados';

  @override
  String get googleMapsPageFocusButton => 'Centrar';

  @override
  String get googleMapsPageSelectedBadge => 'Seleccionado';

  @override
  String get googleMapsPageMissingKeyTitle =>
      'Añade una clave de API de Google Maps';

  @override
  String get googleMapsPageMissingKeyDescription =>
      'Configura claves válidas de Google Maps en los proyectos nativos para usar esta demostración.';

  @override
  String get googleMapsPageUnsupportedDescription =>
      'La demo de Google Maps solo está disponible en compilaciones de Android y iOS.';

  @override
  String get syncStatusOfflineTitle => 'Sin conexión';

  @override
  String syncStatusOfflineMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: '# cambios',
      one: '# cambio',
      zero: 'tus cambios',
    );
    return 'Sincronizaremos $_temp0 cuando vuelvas a estar en línea.';
  }

  @override
  String get syncStatusSyncingTitle => 'Sincronizando cambios';

  @override
  String syncStatusSyncingMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: 'Sincronizando # cambios…',
      one: 'Sincronizando # cambio…',
      zero: 'Terminando tus últimas actualizaciones.',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusPendingTitle => 'Cambios en cola';

  @override
  String syncStatusPendingMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: '# cambios esperando sincronización.',
      one: '# cambio esperando sincronización.',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusDegradedTitle =>
      'Se detectaron problemas de sincronización';

  @override
  String get syncStatusDegradedMessage =>
      'Es posible que algunos datos no estén sincronizados. Toca Reintentar para volver a iniciar la sincronización.';

  @override
  String get backendDisabledTitle => 'Backend deshabilitado';

  @override
  String get backendDisabledMessage =>
      'Modo web sin backend. Firebase/Supabase no están configurados.';

  @override
  String get syncStatusSyncNowButton => 'Sincronizar ahora';

  @override
  String counterLastSynced(Object timestamp) {
    return 'Última sincronización: $timestamp';
  }

  @override
  String counterChangeId(Object changeId) {
    return 'ID de cambio: $changeId';
  }

  @override
  String get syncQueueInspectorButton => 'Ver cola de sincronización';

  @override
  String get syncQueueInspectorEmpty => 'No hay operaciones pendientes.';

  @override
  String get syncQueueInspectorTitle => 'Operaciones pendientes';

  @override
  String syncQueueInspectorOperation(String entity, int attempts) {
    return 'Entidad: $entity, intentos: $attempts';
  }

  @override
  String get exampleTodoListButton => 'Demo de lista de tareas';

  @override
  String get exampleChatListButton => 'Demo de conversaciones';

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
  String get todoListEditAction => 'Editar';

  @override
  String get todoListCompleteAction => 'Completar';

  @override
  String get todoListUndoAction => 'Marcar como activa';

  @override
  String get todoListDeleteDialogTitle => 'Delete todo?';

  @override
  String todoListDeleteDialogMessage(String title) {
    return 'Delete \"$title\"? This cannot be undone.';
  }

  @override
  String get todoListSearchHint => 'Buscar tareas...';

  @override
  String get todoListDeleteUndone => 'Tarea eliminada';

  @override
  String get todoListSortAction => 'Ordenar';

  @override
  String get todoListSortDateDesc => 'Fecha (más reciente primero)';

  @override
  String get todoListSortDateAsc => 'Fecha (más antigua primero)';

  @override
  String get todoListSortTitleAsc => 'Título (A a Z)';

  @override
  String get todoListSortTitleDesc => 'Título (Z a A)';

  @override
  String get todoListSortManual => 'Manual (arrastrar para reordenar)';

  @override
  String get todoListSortPriorityDesc => 'Prioridad (alta a baja)';

  @override
  String get todoListSortPriorityAsc => 'Prioridad (baja a alta)';

  @override
  String get todoListSortDueDateAsc =>
      'Fecha de vencimiento (más próxima primero)';

  @override
  String get todoListSortDueDateDesc =>
      'Fecha de vencimiento (más lejana primero)';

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
  String get todoListNoDueDate => 'Sin fecha de vencimiento';

  @override
  String get todoListClearDueDate => 'Quitar fecha de vencimiento';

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
  String get exampleCameraGalleryButton => 'Demo Cámara y galería';

  @override
  String get cameraGalleryPageTitle => 'Cámara y galería';

  @override
  String get cameraGalleryTakePhoto => 'Tomar foto';

  @override
  String get cameraGalleryPickFromGallery => 'Elegir de la galería';

  @override
  String get cameraGalleryNoImage => 'Ninguna imagen seleccionada';

  @override
  String get cameraGalleryPermissionDenied =>
      'Se denegó el acceso a la cámara o la galería.';

  @override
  String get cameraGalleryCancelled => 'Se canceló la selección.';

  @override
  String get cameraGalleryGenericError =>
      'Algo salió mal. Por favor, inténtelo de nuevo.';

  @override
  String get cameraGalleryFileTooLarge =>
      'Este archivo es demasiado grande. Elija una imagen más pequeña.';

  @override
  String get cameraGalleryCameraUnavailable =>
      'La cámara no está disponible. Use un dispositivo real o elija de la galería.';

  @override
  String get cameraGalleryProcessingLabel => 'Procesamiento en el dispositivo';

  @override
  String get cameraGalleryFilterOriginal => 'Original';

  @override
  String get cameraGalleryFilterGrayscale => 'Escala de grises';

  @override
  String get cameraGalleryFilterSepia => 'Sepia';

  @override
  String get cameraGalleryFilterInvert => 'Invertir';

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
  String get genuiDemoPageTitle => 'Demo GenUI';

  @override
  String get genuiDemoHintText => 'Ingrese un mensaje para generar UI...';

  @override
  String get genuiDemoSendButton => 'Enviar';

  @override
  String get genuiDemoErrorTitle => 'Error';

  @override
  String get genuiDemoNoApiKey =>
      'GEMINI_API_KEY no configurado. Por favor, agréguelo a secrets.json o use --dart-define=GEMINI_API_KEY=...';

  @override
  String get walletconnectAuthTitle => 'Conectar billetera';

  @override
  String get connectWalletButton => 'Conectar billetera';

  @override
  String get walletAddress => 'Dirección de billetera';

  @override
  String get linkToFirebase => 'Vincular a cuenta';

  @override
  String get relinkToAccount => 'Volver a vincular a cuenta';

  @override
  String get disconnectWallet => 'Desconectar';

  @override
  String get walletConnected => 'Billetera conectada';

  @override
  String get walletLinked => 'Billetera vinculada a cuenta';

  @override
  String get walletConnectError => 'Error al conectar billetera';

  @override
  String get walletLinkError => 'Error al vincular billetera a cuenta';

  @override
  String get walletProfileSection => 'Perfil';

  @override
  String get balanceOffChain => 'Saldo (fuera de cadena)';

  @override
  String get balanceOnChain => 'Saldo (en cadena)';

  @override
  String get rewards => 'Recompensas';

  @override
  String get lastClaim => 'Última reclamación';

  @override
  String get lastClaimNever => 'Nunca';

  @override
  String get nfts => 'NFTs';

  @override
  String nftsCount(int count) {
    return '$count NFT(s)';
  }

  @override
  String get playlearnTitle => 'Playlearn';

  @override
  String get playlearnTopicAnimals => 'Animales';

  @override
  String get playlearnListen => 'Escuchar';

  @override
  String get playlearnTapToListen => 'Toca para escuchar';

  @override
  String get playlearnBack => 'Atrás';

  @override
  String get openPlaylearnTooltip => 'Abrir Playlearn';

  @override
  String get openIgamingDemoTooltip => 'Demo iGaming';

  @override
  String get whiteboardChoosePenColor => 'Elegir color del lápiz';

  @override
  String get whiteboardPickColor => 'Elegir un color';

  @override
  String get whiteboardUndo => 'Deshacer';

  @override
  String get whiteboardUndoLastStroke => 'Deshacer último trazo';

  @override
  String get whiteboardRedo => 'Rehacer';

  @override
  String get whiteboardRedoLastStroke => 'Rehacer último trazo deshecho';

  @override
  String get whiteboardClear => 'Borrar';

  @override
  String get whiteboardClearAllStrokes => 'Borrar todos los trazos';

  @override
  String get whiteboardPenColor => 'Color del lápiz';

  @override
  String get whiteboardStrokeWidth => 'Grosor del trazo';

  @override
  String get whiteboardStrokeWidthThin => 'Fino';

  @override
  String get whiteboardStrokeWidthMedium => 'Medio';

  @override
  String get whiteboardStrokeWidthThick => 'Grueso';

  @override
  String get whiteboardStrokeWidthExtra => 'Extra';

  @override
  String get errorUnknown => 'Ha ocurrido un error desconocido';

  @override
  String get errorNetwork =>
      'Error de conexión de red. Compruebe su conexión a internet.';

  @override
  String get errorTimeout =>
      'La solicitud ha tardado demasiado. Inténtelo de nuevo.';

  @override
  String get errorUnauthorized =>
      'Se requiere autenticación. Inicie sesión de nuevo.';

  @override
  String get errorForbidden =>
      'Acceso denegado. No tiene permiso para esta acción.';

  @override
  String get errorNotFound => 'No se encontró el recurso solicitado.';

  @override
  String get errorServer => 'Error del servidor. Inténtelo más tarde.';

  @override
  String get errorGeneric => 'Algo ha ido mal. Inténtelo de nuevo.';

  @override
  String get errorClient =>
      'Error del cliente. Compruebe su solicitud e inténtelo de nuevo.';

  @override
  String get errorTooManyRequests =>
      'Demasiadas solicitudes. Espere antes de intentarlo de nuevo.';

  @override
  String get errorServiceUnavailable =>
      'Servicio no disponible temporalmente. Inténtelo de nuevo en un minuto.';

  @override
  String get igamingDemoLobbyTitle => 'Demo iGaming';

  @override
  String get igamingDemoBalanceLabel => 'Saldo virtual';

  @override
  String get igamingDemoPlayGame => 'Jugar Lucky Spin';

  @override
  String get igamingDemoGameTitle => 'Lucky Spin';

  @override
  String get igamingDemoStakeLabel => 'Apuesta';

  @override
  String get igamingDemoPlayButton => 'Girar';

  @override
  String get igamingDemoResultWin => '¡Has ganado!';

  @override
  String get igamingDemoResultLoss => 'Esta vez no ha habido suerte.';

  @override
  String get igamingDemoPlayAgain => 'Jugar de nuevo';

  @override
  String get igamingDemoBackToLobby => 'Volver al lobby';

  @override
  String get igamingDemoErrorInsufficientBalance => 'Saldo insuficiente';

  @override
  String get igamingDemoErrorLoadBalance => 'No se pudo cargar el saldo';

  @override
  String get igamingDemoSymbolLegendTitle => 'Símbolos';

  @override
  String get igamingDemoSymbolWinHint =>
      'Tres símbolos iguales = Ganas. Símbolos distintos = No ganas.';

  @override
  String get igamingDemoSymbol7 => 'Siete';

  @override
  String get igamingDemoSymbolStar => 'Estrella';

  @override
  String get igamingDemoSymbolDiamond => 'Diamante';

  @override
  String get igamingDemoSymbolCircle => 'Círculo';

  @override
  String get igamingDemoSymbolTriangle => 'Triángulo';

  @override
  String get igamingDemoSymbolGem => 'Gema';

  @override
  String get exampleIgamingDemoButton => 'Demo iGaming';

  @override
  String get exampleFcmDemoButton => 'FCM Demo';

  @override
  String get exampleFirebaseFunctionsButton => 'Probar Firebase Functions';

  @override
  String get firebaseFunctionsTestTitle => 'Firebase Functions';

  @override
  String get firebaseFunctionsCallButton => 'Llamar a helloWorld';

  @override
  String get firebaseFunctionsTokenCallButton =>
      'Llamar issueRenderChatDemoHfReadToken';

  @override
  String get firebaseFunctionsAuthRequired =>
      'Inicia sesión para llamar a la función de token.';

  @override
  String get firebaseFunctionsSafeError =>
      'Falló el callable (detalles ocultos).';

  @override
  String get firebaseFunctionsGenericError => 'Falló el callable.';

  @override
  String get firebaseFunctionsMalformedResponse =>
      'El callable devolvió una carga inesperada.';

  @override
  String get firebaseFunctionsResultLabel => 'Resultado';

  @override
  String get firebaseUnavailableMessage => 'Firebase no está inicializado.';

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
  String get iotDemoPageTitle => 'Demo IoT';

  @override
  String get iotDemoDeviceListEmpty => 'No se encontraron dispositivos';

  @override
  String get iotDemoConnect => 'Conectar';

  @override
  String get iotDemoDisconnect => 'Desconectar';

  @override
  String get iotDemoToggle => 'Alternar';

  @override
  String get iotDemoSetValue => 'Establecer valor';

  @override
  String get iotDemoSetValueHint => 'Valor';

  @override
  String get iotDemoStatusDisconnected => 'Desconectado';

  @override
  String get iotDemoStatusConnecting => 'Conectando';

  @override
  String get iotDemoStatusConnected => 'Conectado';

  @override
  String get iotDemoDeviceTypeLight => 'Luz';

  @override
  String get iotDemoDeviceTypeThermostat => 'Termostato';

  @override
  String get iotDemoDeviceTypePlug => 'Enchufe';

  @override
  String get iotDemoDeviceTypeSensor => 'Sensor';

  @override
  String get iotDemoDeviceTypeSwitch => 'Interruptor';

  @override
  String get iotDemoErrorLoad => 'Error al cargar dispositivos';

  @override
  String get iotDemoErrorConnect => 'Error al conectar';

  @override
  String get iotDemoErrorDisconnect => 'Error al desconectar';

  @override
  String get iotDemoErrorCommand => 'Error al enviar comando';

  @override
  String get iotDemoStateOn => 'Encendido';

  @override
  String get iotDemoStateOff => 'Apagado';

  @override
  String iotDemoCurrentValue(String value) {
    return 'Valor actual: $value';
  }

  @override
  String iotDemoSetValueOutOfRange(String min, String max) {
    return 'El valor debe estar entre $min y $max';
  }

  @override
  String get iotDemoSetValueInvalidNumber => 'Introduzca un número válido';

  @override
  String get iotDemoAddDevice => 'Añadir dispositivo';

  @override
  String get iotDemoAddDeviceNameHint => 'Nombre del dispositivo';

  @override
  String get iotDemoAddDeviceNameRequired => 'El nombre es obligatorio';

  @override
  String iotDemoAddDeviceNameTooLong(String max) {
    return 'El nombre debe tener como máximo $max caracteres';
  }

  @override
  String get iotDemoAddDeviceTypeHint => 'Tipo de dispositivo';

  @override
  String iotDemoAddDeviceInitialValue(String value) {
    return 'Valor inicial: $value';
  }

  @override
  String get iotDemoAddDeviceTooltip => 'Añadir dispositivo';

  @override
  String get iotDemoErrorAdd => 'Error al añadir el dispositivo';

  @override
  String get iotDemoFilterAll => 'Todos';

  @override
  String get iotDemoFilterOnOnly => 'Solo encendidos';

  @override
  String get iotDemoFilterOffOnly => 'Solo apagados';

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
  String get openIotDemoTooltip => 'Abrir demo IoT';

  @override
  String get openRealtimeMarketTooltip =>
      'Abrir demo de mercado en tiempo real';

  @override
  String get searchAllResultsSectionTitle => 'TODOS LOS RESULTADOS';

  @override
  String get searchErrorLoadingResults => 'Error al cargar resultados';

  @override
  String get searchNoResultsFound => 'No se encontraron resultados';

  @override
  String get profileSeeMore => 'VER MÁS';

  @override
  String get moreTooltip => 'Más';

  @override
  String get whiteboardPageTitle => 'Pizarra';

  @override
  String get playlearnNoWords => 'Sin palabras';

  @override
  String get playlearnNoTopics => 'Sin temas';

  @override
  String get commonEmptyStateTryAgain => 'Reintentar';

  @override
  String get profileNoCachedProfile => 'Sin perfil en caché';

  @override
  String get profileCachedProfileDetailsUnavailable =>
      'Perfil en caché (detalles no disponibles)';

  @override
  String get loggedOutPhotoLabel => 'foto';

  @override
  String get sessionExpiredMessage =>
      'Tu sesión ha expirado. Vuelve a iniciar sesión.';

  @override
  String get supabaseAuthTitle => 'Auth de Supabase';

  @override
  String get supabaseAuthSignIn => 'Iniciar sesión';

  @override
  String get supabaseAuthSignUp => 'Registrarse';

  @override
  String get supabaseAuthSignOut => 'Cerrar sesión';

  @override
  String get supabaseAuthEmailLabel => 'Correo';

  @override
  String get supabaseAuthPasswordLabel => 'Contraseña';

  @override
  String get supabaseAuthPasswordMinLength => 'Al menos 6 caracteres';

  @override
  String get supabaseAuthDisplayNameLabel => 'Nombre (opcional)';

  @override
  String get supabaseAuthNotConfigured =>
      'Supabase no está configurado. Añade SUPABASE_URL y SUPABASE_ANON_KEY a secretos o entorno.';

  @override
  String get supabaseAuthErrorInvalidCredentials =>
      'Correo o contraseña inválidos';

  @override
  String get supabaseAuthErrorInvalidEmail =>
      'Introduce una dirección de correo válida.';

  @override
  String get supabaseAuthErrorNetwork => 'Error de red. Comprueba la conexión.';

  @override
  String get supabaseAuthErrorWeakPassword =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get supabaseAuthErrorUserAlreadyExists =>
      'Ya existe una cuenta con este correo. Inicia sesión.';

  @override
  String supabaseAuthSignedInAs(String email) {
    return 'Conectado como $email';
  }

  @override
  String get settingsIntegrationsSection => 'Integraciones';

  @override
  String get settingsSupabaseAuth => 'Auth de Supabase';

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
  String get exampleCaseStudyDemoButton => 'Demo de caso clínico (odontología)';

  @override
  String get caseStudyDemoTitle => 'Demo de caso clínico';

  @override
  String get caseStudyDemoNewCase => 'Nuevo caso';

  @override
  String get caseStudyDemoHistory => 'Historial';

  @override
  String get caseStudyDemoSettings => 'Ajustes';

  @override
  String get caseStudyDemoMetadataTitle => 'Datos del caso';

  @override
  String get caseStudyDoctorNameLabel => 'Nombre del odontólogo';

  @override
  String get caseStudyCaseTypeLabel => 'Tipo de caso';

  @override
  String get caseStudyNotesLabel => 'Notas (opcional)';

  @override
  String get caseStudyContinue => 'Continuar';

  @override
  String get caseStudyCaseTypeImplant => 'Implante';

  @override
  String get caseStudyCaseTypeOrtho => 'Ortodoncia';

  @override
  String get caseStudyCaseTypeCosmetic => 'Estética';

  @override
  String get caseStudyCaseTypeGeneral => 'General';

  @override
  String get caseStudyRecordTitle => 'Grabar respuestas';

  @override
  String caseStudyQuestionProgress(int current, int total) {
    return 'Pregunta $current de $total';
  }

  @override
  String get caseStudyPickVideoCamera => 'Grabar vídeo';

  @override
  String get caseStudyPickVideoGallery => 'Elegir de la galería';

  @override
  String get caseStudyNext => 'Siguiente';

  @override
  String get caseStudyGoToReview => 'Ir a revisión';

  @override
  String get caseStudyBack => 'Atrás';

  @override
  String get caseStudyReviewTitle => 'Revisar y enviar';

  @override
  String get caseStudySubmit => 'Enviar';

  @override
  String get caseStudyAbandon => 'Descartar caso';

  @override
  String get caseStudyAbandonConfirmBody =>
      '¿Descartar este caso y eliminar los vídeos grabados?';

  @override
  String get caseStudyDeleteDialogTitle => '¿Eliminar caso?';

  @override
  String get caseStudyDeleteDialogBody =>
      '¿Eliminar este caso de forma permanente? Esta acción no se puede deshacer.';

  @override
  String get caseStudyUploading => 'Subiendo…';

  @override
  String get caseStudyDataModeLocalOnly => 'Solo local';

  @override
  String get caseStudyDataModeSupabase => 'Supabase';

  @override
  String get caseStudyHistoryTitle => 'Casos enviados';

  @override
  String get caseStudyHistoryEmpty => 'Aún no hay casos enviados.';

  @override
  String get caseStudyHistoryDetailTitle => 'Detalle del caso';

  @override
  String get caseStudySubmittedAt => 'Enviado';

  @override
  String get caseStudyVideoMissing => 'Falta el archivo de vídeo';

  @override
  String get caseStudyErrorGeneric => 'Algo salió mal. Inténtelo de nuevo.';

  @override
  String get caseStudyHistoryDetailNotFound =>
      'No se encontró este caso. Puede haberse eliminado o no tener acceso.';

  @override
  String get caseStudyHistoryDetailUnavailable =>
      'No se pudo cargar este caso. Compruebe la conexión e inténtelo de nuevo.';

  @override
  String get caseStudySubmitLocalHistoryFailed =>
      'El caso se guardó en la nube, pero no se pudo actualizar el historial local en este dispositivo. Use «Reintentar guardar en este dispositivo» abajo o abra Historial para ver los envíos en la nube.';

  @override
  String get caseStudyRetryLocalSave =>
      'Reintentar guardar en este dispositivo';

  @override
  String get caseStudyRefreshDetailTooltip => 'Actualizar';

  @override
  String get caseStudySignedUrlsRefreshHint =>
      'La reproducción usa enlaces temporales (unas 24 horas). Desliza hacia abajo o pulsa actualizar si un vídeo deja de funcionar.';

  @override
  String get caseStudyQuestion1 =>
      'Presente al paciente y el motivo de consulta.';

  @override
  String get caseStudyQuestion2 => 'Describa la historia médica relevante.';

  @override
  String get caseStudyQuestion3 => 'Muestre hallazgos del examen extraoral.';

  @override
  String get caseStudyQuestion4 => 'Muestre hallazgos del examen intraoral.';

  @override
  String get caseStudyQuestion5 => 'Explique los hallazgos radiográficos.';

  @override
  String get caseStudyQuestion6 =>
      'Revise el diagnóstico y la lista de problemas.';

  @override
  String get caseStudyQuestion7 =>
      'Describa las opciones de tratamiento comentadas.';

  @override
  String get caseStudyQuestion8 => 'Detalle el plan de tratamiento elegido.';

  @override
  String get caseStudyQuestion9 =>
      'Muestre el estado postoperatorio inmediato.';

  @override
  String get caseStudyQuestion10 => 'Resuma el seguimiento y el pronóstico.';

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
  String get exampleRealtimeMarketButton => 'Demo mercado en tiempo real';

  @override
  String get realtimeMarketTitle => 'Demo mercado en tiempo real';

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
  String get realtimeMarketStatsHigh24h => 'Máximo 24h';

  @override
  String get realtimeMarketStatsLow24h => 'Mínimo 24h';

  @override
  String get realtimeMarketStatsVolume => 'Volumen';

  @override
  String get realtimeMarketLoadError => 'Could not load market data.';

  @override
  String get realtimeMarketOrderBookColumnPrice => 'Precio';

  @override
  String get realtimeMarketOrderBookColumnAmount => 'Cantidad';

  @override
  String get realtimeMarketTradesEmpty => 'Sin operaciones aún';

  @override
  String get realtimeMarketPullToRefreshHint =>
      'Desliza hacia abajo para actualizar';

  @override
  String get realtimeMarketDisclaimer =>
      'Datos simulados solo para la demo de interfaz — no es un exchange real.';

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
  String get settingsAnalyticsConsentSectionTitle => 'Privacidad';

  @override
  String get settingsAnalyticsConsentTitle => 'Analítica de producto';

  @override
  String get settingsAnalyticsConsentExplanation =>
      'Cuando está activada, la app puede enviar eventos de producto de baja cardinalidad (mode, source, result, variant) tras el consentimiento. Nunca se incluyen tokens, contenido de mensajes ni identificadores. Desactivado por defecto.';

  @override
  String get settingsAnalyticsUnavailable =>
      'El consentimiento de analítica no está disponible temporalmente. Las analíticas de producto permanecen desactivadas.';

  @override
  String get productionReadinessPageTitle => 'Preparación para producción';

  @override
  String get exampleProductionReadinessButton => 'Preparación para producción';

  @override
  String get productionReadinessModeLabel => 'Modo de ejecución';

  @override
  String get productionReadinessModeLive => 'Firebase en vivo';

  @override
  String get productionReadinessModeSimulated => 'Simulado';

  @override
  String get productionReadinessConsentLabel => 'Consentimiento de analítica';

  @override
  String get productionReadinessConsentOn => 'Recolección activada';

  @override
  String get productionReadinessConsentOff =>
      'Recolección desactivada (predeterminado)';

  @override
  String get productionReadinessEventCountLabel => 'Recuento local de eventos';

  @override
  String get productionReadinessReleaseFlagLabel => 'Bandera de release';

  @override
  String get productionReadinessReleaseFlagEnabled => 'Activada';

  @override
  String get productionReadinessReleaseFlagDisabled =>
      'Desactivada (kill-switch)';

  @override
  String get productionReadinessVariantLabel => 'Variante';

  @override
  String get productionReadinessSourceLabel => 'Fuente de configuración';

  @override
  String get productionReadinessCrashlyticsLabel => 'Crashlytics';

  @override
  String get productionReadinessCrashlyticsActive =>
      'Disponible (Firebase inicializado)';

  @override
  String get productionReadinessCrashlyticsUnavailable =>
      'No disponible (simulado / sin Firebase)';

  @override
  String get productionReadinessCrashlyticsEmitNonFatalButton =>
      'Emitir non-fatal de prueba';

  @override
  String get productionReadinessCrashlyticsNonFatalStatusLabel =>
      'Estado non-fatal de prueba';

  @override
  String get productionReadinessCrashlyticsNonFatalIdle => 'Inactivo';

  @override
  String get productionReadinessCrashlyticsNonFatalRecording => 'Registrando…';

  @override
  String get productionReadinessCrashlyticsNonFatalRecordedLocal =>
      'Registrado localmente (simulado)';

  @override
  String get productionReadinessCrashlyticsNonFatalRecordedFirebase =>
      'Registrado en Crashlytics';

  @override
  String get productionReadinessCrashlyticsNonFatalFailed =>
      'Error al registrar';

  @override
  String get productionReadinessFcmLabel => 'Notificaciones push (FCM)';

  @override
  String get productionReadinessFcmModeLabel => 'Modo FCM';

  @override
  String get productionReadinessFcmModeLive => 'En vivo';

  @override
  String get productionReadinessFcmModeSimulated => 'Simulado';

  @override
  String get productionReadinessFcmPermissionLabel => 'Permiso';

  @override
  String get productionReadinessFcmLastSource => 'Última fuente';

  @override
  String get productionReadinessFcmHasTitle => 'Tiene título';

  @override
  String get productionReadinessFcmHasBody => 'Tiene cuerpo';

  @override
  String get productionReadinessFcmDataKeys => 'Claves de datos';

  @override
  String get productionReadinessFcmNoMessage => 'Aún no hay mensajes';

  @override
  String get productionReadinessEmitSimulatedButton =>
      'Emitir notificación simulada';

  @override
  String get productionReadinessFrameTimingLabel => 'Tiempo de fotogramas';

  @override
  String get productionReadinessFrameSampleCount => 'Muestras';

  @override
  String get productionReadinessFrameP90 => 'P90';

  @override
  String get productionReadinessFrameP99 => 'P99';

  @override
  String get productionReadinessFrameMissed => 'Perdidos >16,7 ms';

  @override
  String get productionReadinessKillSwitchBanner =>
      'El kill-switch de release está desactivado. Las demos pueden estar off en producción.';

  @override
  String get productionReadinessSettingsLink => 'Abrir ajustes';

  @override
  String get productionReadinessNativeShowcaseLink =>
      'Escaparate de plataforma nativa';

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
  String get socialFeedDemoCommentsHeading => 'Comentarios';

  @override
  String get socialFeedDemoNoComments => 'Aún no hay comentarios';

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
  String get exampleWeatherDemoButton => 'Demo clima';

  @override
  String get exampleNotesDemoButton => 'Demo notas';

  @override
  String get weatherDemoTitle => 'Clima';

  @override
  String get weatherDemoCityLabel => 'Ciudad';

  @override
  String get weatherDemoCityHint => 'p. ej. Berlín';

  @override
  String get weatherDemoSearchButton => 'Buscar';

  @override
  String get weatherDemoIdleHint => 'Busca una ciudad para el clima.';

  @override
  String get weatherDemoRetryButton => 'Reintentar';

  @override
  String weatherDemoWindLabel(String speed) {
    return 'Viento: $speed km/h';
  }

  @override
  String get weatherDemoHourlyTitle => 'Próximas horas';

  @override
  String get weatherDemoAttribution => 'Datos del clima por Open-Meteo.com';

  @override
  String get notesDemoTitle => 'Notas';

  @override
  String get notesDemoEmpty => 'Aún no hay notas.';

  @override
  String get notesDemoCreateButton => 'Crear nota';

  @override
  String get notesDemoCreateTitle => 'Nueva nota';

  @override
  String get notesDemoEditTitle => 'Editar nota';

  @override
  String get notesDemoTitleLabel => 'Título';

  @override
  String get notesDemoBodyLabel => 'Cuerpo';

  @override
  String get notesDemoCancelButton => 'Cancelar';

  @override
  String get notesDemoSaveButton => 'Guardar';

  @override
  String get notesDemoNoBody => '(Sin cuerpo)';

  @override
  String get exampleAiDecisionDemoButton => 'AI Decision Workbench';

  @override
  String get exampleOnlineTherapyDemoButton => 'Demo de terapia en línea';

  @override
  String get exampleStaffAppDemoButton => 'Demo app de personal';

  @override
  String get openOnlineTherapyDemoTooltip => 'Abrir demo de terapia en línea';

  @override
  String get onlineTherapyDemoTitle => 'Demo de terapia en línea';

  @override
  String get onlineTherapyDemoChooseRole => 'Elegir rol';

  @override
  String get onlineTherapyDemoClientFlow => 'Flujo de cliente';

  @override
  String get onlineTherapyDemoTherapistFlow => 'Flujo de terapeuta';

  @override
  String get onlineTherapyDemoAdminFlow => 'Flujo de admin';

  @override
  String get aiDecisionDemoTitle => 'AI Decision Workbench';

  @override
  String get exampleInterviewSpineSection => 'Empieza aquí';

  @override
  String get exampleDepthDemosSection => 'Más demos';

  @override
  String get exampleArchiveDemosSection => 'Archivo';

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
