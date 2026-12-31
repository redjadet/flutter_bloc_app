// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get onlineTherapyAdminVerified => 'Doğrulandı';

  @override
  String get onlineTherapyAdminUnverified => 'Doğrulanmadı';

  @override
  String get onlineTherapyAdminVerify => 'Doğrula';

  @override
  String get onlineTherapyAdminRevoke => 'Doğrulamayı kaldır';

  @override
  String get onlineTherapyAdminNoCandidates => 'İncelenecek terapist yok';

  @override
  String get onlineTherapyAdminNoEvents => 'Henüz işlem kaydı yok';

  @override
  String get onlineTherapyAdminDenied => 'Yönetici yetkisi gerekli';

  @override
  String get onlineTherapyAdminLoadFailed =>
      'Yönetici görünümü yüklenemedi veya güncellenemedi';

  @override
  String get onlineTherapyAdminAuditBookingCreated => 'Randevu oluşturuldu';

  @override
  String get onlineTherapyAdminAuditBookingCancelled => 'Randevu iptal edildi';

  @override
  String get onlineTherapyAdminAuditVerificationChanged =>
      'Terapist doğrulaması değişti';

  @override
  String get onlineTherapyConnectedTitle => 'Bağlı randevu demosu';

  @override
  String get onlineTherapyConnectedUnavailable =>
      'Bağlı randevu için yapılandırılmış bir demo arka ucu ve Supabase girişi gerekir';

  @override
  String get onlineTherapyConnectedLoadFailed =>
      'Randevular yüklenemedi veya güncellenemedi. Tekrar deneyin';

  @override
  String get onlineTherapyConnectedDate => 'Müsaitlik tarihi (UTC)';

  @override
  String get onlineTherapyConnectedNoSlots => 'Bu tarih için müsait saat yok';

  @override
  String get onlineTherapyConnectedNoAppointments => 'Henüz randevu yok';

  @override
  String get onlineTherapyConnectedMessages => 'Mesajlar';

  @override
  String get onlineTherapyConnectedMessagesEmpty => 'Henüz mesaj yok.';

  @override
  String get onlineTherapyConnectedMessagesUnavailable =>
      'Bu randevunun mesajlarına erişilemiyor.';

  @override
  String get onlineTherapyConnectedMessagesLoadFailed =>
      'Mesajlar yüklenemedi. Tekrar deneyin.';

  @override
  String get onlineTherapyConnectedMessageSendFailed =>
      'Mesajın gönderildiği doğrulanamadı. Tekrar deneyin.';

  @override
  String get onlineTherapyConnectedMessageRejected =>
      'Mesaj gönderilemedi. Metni kontrol edip tekrar deneyin.';

  @override
  String get onlineTherapyConnectedMessageInput => 'Mesaj yazın';

  @override
  String get onlineTherapyConnectedMessageOwn => 'Siz';

  @override
  String get onlineTherapyConnectedMessageDiscard => 'Taslağı sil';

  @override
  String get onlineTherapyConnectedMessageSent => 'Mesaj gönderildi.';

  @override
  String get autoLabel => 'Otomatik';

  @override
  String get pausedLabel => 'Duraklatıldı';

  @override
  String nextAutoDecrementIn(int s) {
    return 'Sonraki otomatik azaltım: ${s}s';
  }

  @override
  String get autoDecrementPaused => 'Otomatik azaltım duraklatıldı';

  @override
  String get lastChangedLabel => 'Son değişiklik:';

  @override
  String get appTitle => 'Flutter BLoC App';

  @override
  String get homeTitle => 'Ana Sayfa';

  @override
  String get pushCountLabel => 'Güncel sayaç:';

  @override
  String get incrementTooltip => '+';

  @override
  String get decrementTooltip => '-';

  @override
  String get loadErrorMessage => 'Kaydedilmiş sayaç yüklenemedi';

  @override
  String get saveErrorMessage => 'Sayaç kaydedilemedi';

  @override
  String get startAutoHint => 'Sayı 0 iken otomatik azalma için +\'ya dokunun';

  @override
  String get cannotGoBelowZero => 'Sayı 0\'ın altına inemez';

  @override
  String get openExampleTooltip => 'Örnek sayfayı aç';

  @override
  String get openCaseStudyDemoTooltip => 'Diş hekimi vaka çalışması demoyu aç';

  @override
  String get openCalculatorTooltip => 'Ödeme hesaplayıcısını aç';

  @override
  String get examplePageTitle => 'Özellik demoları';

  @override
  String get examplePageDescription =>
      'Temel akışları, yerel platform entegrasyonlarını ve diğer özellik demolarını keşfedin. Sayaç, Yapılacaklar, Sohbet ve Ayarlar ile başlayın.';

  @override
  String get exampleBackButtonLabel => 'Sayaca dön';

  @override
  String get exampleNativeInfoButton => 'Yerel bilgileri getir';

  @override
  String get exampleNativeInfoTitle => 'Platform bilgisi';

  @override
  String get exampleNativeInfoError => 'Yerel platform bilgisi alınamadı.';

  @override
  String get exampleNativeInfoDialogTitle => 'Platform ayrıntıları';

  @override
  String get exampleNativeInfoDialogPlatformLabel => 'Platform';

  @override
  String get exampleNativeInfoDialogVersionLabel => 'Sürüm';

  @override
  String get exampleNativeInfoDialogManufacturerLabel => 'Üretici';

  @override
  String get exampleNativeInfoDialogModelLabel => 'Model';

  @override
  String get exampleNativeInfoDialogBatteryLabel => 'Pil seviyesi';

  @override
  String get exampleDialogCloseButton => 'Kapat';

  @override
  String get exampleRunIsolatesButton => 'İzole örneklerini çalıştır';

  @override
  String get exampleIsolateParallelPending =>
      'Paralel görevler çalıştırılıyor...';

  @override
  String exampleIsolateFibonacciLabel(int input, int value) {
    return 'Fibonacci($input) = $value';
  }

  @override
  String exampleIsolateParallelComplete(String values, int milliseconds) {
    return 'Paralel iki kat değerler: $values ($milliseconds ms içinde tamamlandı)';
  }

  @override
  String get calculatorTitle => 'Ödeme hesaplayıcısı';

  @override
  String get calculatorSummaryHeader => 'Ödeme özeti';

  @override
  String get calculatorResultLabel => 'Sonuç';

  @override
  String get calculatorSubtotalLabel => 'Ara toplam';

  @override
  String calculatorTaxLabel(String rate) {
    return 'Vergi ($rate)';
  }

  @override
  String calculatorTipLabel(String rate) {
    return 'Bahşiş ($rate)';
  }

  @override
  String get calculatorTotalLabel => 'Tahsil edilecek tutar';

  @override
  String get calculatorTaxPresetsLabel => 'Vergi seçenekleri';

  @override
  String get calculatorCustomTaxLabel => 'Özel vergi';

  @override
  String get calculatorCustomTaxDialogTitle => 'Özel vergi';

  @override
  String get calculatorCustomTaxFieldLabel => 'Vergi yüzdesi';

  @override
  String get calculatorResetTax => 'Vergiyi sıfırla';

  @override
  String get calculatorTipRateLabel => 'Bahşiş seçenekleri';

  @override
  String get calculatorCustomTipLabel => 'Özel bahşiş';

  @override
  String get calculatorResetTip => 'Bahşişi temizle';

  @override
  String get calculatorCustomTipDialogTitle => 'Özel bahşiş';

  @override
  String get calculatorCustomTipFieldLabel => 'Bahşiş yüzdesi';

  @override
  String get calculatorCancel => 'İptal';

  @override
  String get calculatorApply => 'Uygula';

  @override
  String get calculatorKeypadHeader => 'Tuş takımı';

  @override
  String get calculatorClearLabel => 'Temizle';

  @override
  String get calculatorBackspace => 'Geri sil';

  @override
  String get calculatorPercentCommand => 'Yüzde';

  @override
  String get calculatorToggleSign => 'İşareti değiştir';

  @override
  String get calculatorDecimalPointLabel => 'Ondalık ayırıcı';

  @override
  String get calculatorErrorTitle => 'Hata';

  @override
  String get calculatorErrorDivisionByZero => 'Sıfıra bölme yapılamaz';

  @override
  String get calculatorErrorInvalidResult => 'Sonuç geçerli bir sayı değil';

  @override
  String get calculatorErrorNonPositiveTotal =>
      'Toplam sıfırdan büyük olmalıdır';

  @override
  String get calculatorEquals => 'Toplamı hesapla';

  @override
  String get calculatorPaymentTitle => 'Ödeme özeti';

  @override
  String get calculatorNewCalculation => 'Yeni hesaplama';

  @override
  String get settingsBiometricPrompt =>
      'Ayarları açmak için kimliğinizi doğrulayın';

  @override
  String get settingsBiometricFailed => 'Kimliğiniz doğrulanamadı.';

  @override
  String get settingsBiometricUnavailable =>
      'Biyometrik kimlik doğrulama web’de kullanılamıyor. Ayarlar açılıyor.';

  @override
  String get openChartsTooltip => 'Grafikleri aç';

  @override
  String get openGraphqlTooltip => 'GraphQL örneğini aç';

  @override
  String get openSettingsTooltip => 'Ayarları aç';

  @override
  String get settingsPageTitle => 'Ayarlar';

  @override
  String get settingsThrowTestException => 'Test istisnası fırlat';

  @override
  String get accountSectionTitle => 'Hesap';

  @override
  String accountSignedInAs(String name) {
    return '$name olarak oturum açıldı';
  }

  @override
  String get accountSignedOutLabel => 'Oturum açılmadı.';

  @override
  String get accountSignInButton => 'Oturum aç';

  @override
  String get accountManageButton => 'Hesabı yönet';

  @override
  String get accountGuestLabel => 'Misafir hesabı kullanılıyor';

  @override
  String get accountGuestDescription =>
      'Anonim olarak oturum açtınız. Verilerinizi cihazlar arasında senkronlamak için bir hesap oluşturun.';

  @override
  String get accountUpgradeButton => 'Hesap oluştur veya bağla';

  @override
  String get themeSectionTitle => 'Görünüm';

  @override
  String get themeModeSystem => 'Sistem varsayılanı';

  @override
  String get themeModeLight => 'Açık';

  @override
  String get themeModeDark => 'Koyu';

  @override
  String get languageSectionTitle => 'Dil';

  @override
  String get languageSystemDefault => 'Cihaz dilini kullan';

  @override
  String get languageEnglish => 'İngilizce';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageGerman => 'Almanca';

  @override
  String get languageFrench => 'Fransızca';

  @override
  String get languageSpanish => 'İspanyolca';

  @override
  String get languageArabic => 'Arapça';

  @override
  String get appInfoSectionTitle => 'Uygulama bilgileri';

  @override
  String get settingsRemoteConfigSectionTitle => 'Uzak yapılandırma';

  @override
  String get settingsRemoteConfigStatusIdle => 'İlk veri bekleniyor';

  @override
  String get settingsRemoteConfigStatusLoading =>
      'Güncel değerler yükleniyor...';

  @override
  String get settingsRemoteConfigStatusLoaded => 'Güncel değerler yüklendi';

  @override
  String get settingsRemoteConfigStatusError => 'Uzak yapılandırma alınamadı';

  @override
  String get settingsRemoteConfigErrorLabel => 'Son hata';

  @override
  String get remoteConfigAwesomeFeatureEnabled => 'Awesome özelliği etkin';

  @override
  String get settingsRemoteConfigFlagLabel => 'Awesome özelliği bayrağı';

  @override
  String get settingsRemoteConfigFlagEnabled => 'Etkin';

  @override
  String get settingsRemoteConfigFlagDisabled => 'Devre dışı';

  @override
  String get settingsRemoteConfigTestValueLabel => 'Test değeri';

  @override
  String get settingsRemoteConfigTestValueEmpty => 'Ayarlanmamış';

  @override
  String get settingsRemoteConfigRetryButton => 'Yeniden getir';

  @override
  String get settingsRemoteConfigClearCacheButton =>
      'Yapılandırma önbelleğini temizle';

  @override
  String get settingsSyncDiagnosticsTitle => 'Senkronizasyon tanılama';

  @override
  String get settingsSyncDiagnosticsEmpty =>
      'Henüz senkronizasyon çalıştırması yok.';

  @override
  String settingsSyncLastRunLabel(String timestamp) {
    return 'Son çalıştırma: $timestamp';
  }

  @override
  String settingsSyncOperationsLabel(int processed, int failed) {
    return 'İşlem: $processed tamamlandı, $failed başarısız';
  }

  @override
  String settingsSyncPendingLabel(int count) {
    return 'Başlangıçtaki bekleyen: $count';
  }

  @override
  String settingsSyncPrunedLabel(int count) {
    return 'Temizlenen: $count';
  }

  @override
  String settingsSyncDurationLabel(int ms) {
    return 'Süre: ${ms}ms';
  }

  @override
  String get settingsSyncHistoryTitle => 'Son senkronizasyonlar';

  @override
  String get settingsGraphqlCacheSectionTitle => 'GraphQL önbelleği';

  @override
  String get settingsGraphqlCacheDescription =>
      'GraphQL demo\'sunda kullanılan ülke/kıta önbelleğini temizle. Veriler bir sonraki yüklemede yenilenir.';

  @override
  String get settingsGraphqlCacheClearButton => 'GraphQL önbelleğini temizle';

  @override
  String get settingsGraphqlCacheClearedMessage =>
      'GraphQL önbelleği temizlendi';

  @override
  String get settingsGraphqlCacheErrorMessage =>
      'GraphQL önbelleği temizlenemedi';

  @override
  String get settingsProfileCacheSectionTitle => 'Profil önbelleği';

  @override
  String get settingsProfileCacheDescription =>
      'Profil ekranını çevrimdışı göstermek için kullanılan yerel profil anlık görüntüsünü temizleyin.';

  @override
  String get settingsProfileCacheClearButton => 'Profil önbelleğini temizle';

  @override
  String get settingsProfileCacheClearedMessage =>
      'Profil önbelleği temizlendi';

  @override
  String get settingsProfileCacheErrorMessage =>
      'Profil önbelleği temizlenemedi';

  @override
  String settingsDiagnosticsLastSyncedAt(
    String formattedDate,
    String formattedTime,
  ) {
    return 'Son eşitleme: $formattedDate $formattedTime';
  }

  @override
  String settingsDiagnosticsCacheSizeKb(int kilobytes) {
    return 'Önbellek boyutu: $kilobytes KB';
  }

  @override
  String settingsDiagnosticsDataSource(String name) {
    return 'Kaynak: $name';
  }

  @override
  String get networkRetryingSnackBarMessage => 'Yeniden deneniyor…';

  @override
  String get appInfoVersionLabel => 'Sürüm';

  @override
  String get appInfoBuildNumberLabel => 'Derleme numarası';

  @override
  String get appInfoLoadingLabel => 'Uygulama bilgileri yükleniyor...';

  @override
  String get appInfoLoadErrorLabel => 'Uygulama bilgileri yüklenemedi.';

  @override
  String get appInfoRetryButtonLabel => 'Tekrar dene';

  @override
  String get openChatTooltip => 'Yapay zekâ ile sohbet et';

  @override
  String get openGenuiDemoTooltip => 'GenUI Demo';

  @override
  String get openGoogleMapsTooltip => 'Google Haritalar demosunu aç';

  @override
  String get openWhiteboardTooltip => 'Whiteboard\'u aç';

  @override
  String get openMarkdownEditorTooltip => 'Markdown Düzenleyici\'yi aç';

  @override
  String get openTodoTooltip => 'Todo Listesi\'ni aç';

  @override
  String get openWalletconnectAuthTooltip => 'Cüzdan Bağla';

  @override
  String get chatPageTitle => 'Yapay Zekâ Sohbeti';

  @override
  String get chatTransportSupabase => 'Supabase';

  @override
  String get chatTransportDirect => 'Doğrudan';

  @override
  String get chatTransportSupabaseSemanticsLabel =>
      'Supabase. Yanıtlar Supabase Edge proxy üzerinden gider; Hugging Face sunucuda çalışır.';

  @override
  String get chatTransportDirectSemanticsLabel =>
      'Doğrudan. Uygulama Hugging Face\'i doğrudan çağırır.';

  @override
  String get chatTransportRenderOrchestration => 'Orkestrasyon';

  @override
  String get chatTransportRenderOrchestrationSemanticsLabel =>
      'Orkestrasyon. Yanıtlar Hugging Face\'e yönlendiren FastAPI Cloud hizmetinizi kullanır.';

  @override
  String get chatFastApiCloudBadgeLabel => 'FastAPI Cloud';

  @override
  String get chatFastApiCloudBadgeSemanticsLabel =>
      'FastAPI Cloud. Orkestrasyon FastAPI Cloud üzerinde çalışıyor.';

  @override
  String get chatModelAuto => 'Otomatik';

  @override
  String get chatRenderStrictMode =>
      'FastAPI Cloud demosu katı modda; yedek yol yok.';

  @override
  String get chatAuthRefreshRequired =>
      'FastAPI Cloud sohbet demosuna devam etmek için yeniden oturum aç.';

  @override
  String get chatSessionEnded =>
      'Oturumun sona erdi. Oturum açtıktan sonra yeni bir sohbet başlat.';

  @override
  String get chatSwitchAccount =>
      'FastAPI Cloud demo kimlik bilgilerini yenilemek için hesap değiştir.';

  @override
  String get chatTokenMissing =>
      'Hugging Face jetonu eksik. Bağlantıyı kontrol edip tekrar dene.';

  @override
  String get chatOrchestrationTooltip =>
      'Otomatik seçildiğinde sunucu tarafında model yönlendirmesi.';

  @override
  String get chatOfflineBadgeLabel => 'Çevrimdışı';

  @override
  String get chatOfflineBadgeSemanticsLabel =>
      'Çevrimdışı. Tekrar çevrimiçi olduğunuzda mesajlar senkronize edilir.';

  @override
  String get chatInputHint => 'Asistana bir şey sor...';

  @override
  String get searchHint => 'Ara...';

  @override
  String get retryButtonLabel => 'TEKRAR DENE';

  @override
  String get featureLoadError =>
      'Bu özellik yüklenemedi. Lütfen tekrar deneyin.';

  @override
  String get chatSendButton => 'Mesaj gönder';

  @override
  String get chatEmptyState => 'Sohbete bir mesaj göndererek başla.';

  @override
  String get chatModelLabel => 'Model';

  @override
  String get chatModelGptOss20b => 'GPT-OSS-20B';

  @override
  String get chatModelGptOss120b => 'GPT-OSS-120B';

  @override
  String get chatHistoryShowTooltip => 'Geçmişi göster';

  @override
  String get chatHistoryHideTooltip => 'Geçmişi gizle';

  @override
  String get chatHistoryPanelTitle => 'Sohbet geçmişi';

  @override
  String get chatHistoryStartNew => 'Yeni sohbet başlat';

  @override
  String get chatHistoryClearAll => 'Geçmişi sil';

  @override
  String get chatHistoryDeleteConversation => 'Sohbeti sil';

  @override
  String get chatHistoryClearAllWarning =>
      'Bu işlem tüm kayıtlı sohbetleri kalıcı olarak silecek.';

  @override
  String get chatMessageStatusPending => 'Senkron bekleniyor';

  @override
  String get chatMessageStatusSyncing => 'Senkronize ediliyor…';

  @override
  String get chatMessageStatusOffline =>
      'Çevrimdışı – bağlantı sağlandığında gönderilecek';

  @override
  String get registerTitle => 'Kayıt Ol';

  @override
  String get registerFullNameLabel => 'Ad Soyad';

  @override
  String get registerFullNameHint => 'Ayşe Yılmaz';

  @override
  String get registerEmailLabel => 'E-posta adresi';

  @override
  String get registerEmailHint => 'ayse.yilmaz@example.com';

  @override
  String get registerPhoneLabel => 'Telefon numarası';

  @override
  String get registerPhoneHint => '5551234567';

  @override
  String get registerCountryPickerTitle => 'Ülke kodunuzu seçin';

  @override
  String get registerPasswordLabel => 'Parola';

  @override
  String get registerPasswordHint => 'Parola oluştur';

  @override
  String get registerConfirmPasswordLabel => 'Parolayı doğrula';

  @override
  String get registerConfirmPasswordHint => 'Parolayı tekrar yaz';

  @override
  String get registerSubmitButton => 'İleri';

  @override
  String get registerDialogTitle => 'Kayıt tamamlandı';

  @override
  String registerDialogMessage(String name) {
    return 'Aramıza hoş geldin, $name!';
  }

  @override
  String get registerDialogOk => 'Tamam';

  @override
  String get registerFullNameEmptyError => 'Lütfen adınızı girin';

  @override
  String get registerFullNameTooShortError => 'Ad en az 2 karakter olmalı';

  @override
  String get registerEmailEmptyError => 'Lütfen e-postanızı girin';

  @override
  String get registerEmailInvalidError => 'Lütfen geçerli bir e-posta girin';

  @override
  String get registerPasswordEmptyError => 'Lütfen parolanızı girin';

  @override
  String get registerPasswordTooShortError => 'Parola en az 8 karakter olmalı';

  @override
  String get registerPasswordLettersAndNumbersError => 'Harf ve rakam kullanın';

  @override
  String get registerPasswordWhitespaceError => 'Parola boşluk içeremez';

  @override
  String get registerTermsCheckboxPrefix => 'Şartlar ve Koşulları okudum ve ';

  @override
  String get registerTermsCheckboxSuffix => ' kabul ediyorum.';

  @override
  String get registerTermsLinkLabel => 'Şartlar ve Koşullar';

  @override
  String get registerTermsError =>
      'Devam etmek için şartları kabul etmelisiniz';

  @override
  String get registerTermsDialogTitle => 'Şartlar ve Koşullar';

  @override
  String get registerTermsDialogBody =>
      'Hesap oluşturarak uygulamayı sorumlu bir şekilde kullanmayı, diğer kullanıcılara saygı göstermeyi ve geçerli tüm yasalara uymayı kabul edersiniz. Gizlilik politikamızı kabul ettiğinizi, hizmet erişiminin değişebileceğini ve kuralları ihlal etmeniz durumunda hesabınızın askıya alınabileceğini kabul edersiniz.';

  @override
  String get registerTermsAcceptButton => 'Kabul Et';

  @override
  String get registerTermsRejectButton => 'İptal';

  @override
  String get registerTermsPrompt =>
      'Devam etmeden önce şartları okuyup kabul edin.';

  @override
  String get registerTermsButtonLabel => 'Şartları ve koşulları oku';

  @override
  String get registerTermsSheetTitle => 'Şartlar ve Koşullar';

  @override
  String get registerTermsSheetBody =>
      'Bu demo uygulamasını kullanırken hesap bilgilerinizi korumayı, ilgili tüm yasalara uymayı ve içeriğin yalnızca örnek amaçlı olduğunu kabul edersiniz. Şartları kabul etmiyorsanız kayıt işlemini sonlandırın.';

  @override
  String get registerTermsDialogAcknowledge => 'Şartları okudum';

  @override
  String get registerTermsCheckboxLabel =>
      'Şartları ve koşulları kabul ediyorum';

  @override
  String get registerTermsCheckboxDisabledHint =>
      'Lütfen önce şartları okuyun.';

  @override
  String get registerTermsNotAcceptedError =>
      'Devam etmek için şartları kabul etmelisiniz.';

  @override
  String get registerConfirmPasswordEmptyError =>
      'Lütfen parolanızı doğrulayın';

  @override
  String get registerConfirmPasswordMismatchError => 'Parolalar eşleşmiyor';

  @override
  String get registerPhoneEmptyError => 'Lütfen telefon numaranızı girin';

  @override
  String get registerPhoneInvalidError => '6-15 rakam girin';

  @override
  String get profilePageTitle => 'Profil';

  @override
  String get anonymousSignInButton => 'Misafir olarak devam et';

  @override
  String get anonymousSignInDescription =>
      'Hesap oluşturmadan uygulamayı keşfedebilirsiniz. Daha sonra Ayarlar\'dan yükseltebilirsiniz.';

  @override
  String get anonymousSignInFailed =>
      'Misafir oturumu başlatılamadı. Lütfen tekrar deneyin.';

  @override
  String get anonymousUpgradeHint =>
      'Şu anda misafir oturumundasınız. Verilerinizi korumak için giriş yapın.';

  @override
  String get authErrorInvalidEmail => 'E-posta adresi geçerli görünmüyor.';

  @override
  String get authErrorUserDisabled =>
      'Bu hesap devre dışı bırakılmış. Lütfen destek ile iletişime geçin.';

  @override
  String get authErrorUserNotFound =>
      'Bu bilgilerle eşleşen bir hesap bulunamadı.';

  @override
  String get authErrorWrongPassword =>
      'Parola yanlış. Lütfen kontrol edip tekrar deneyin.';

  @override
  String get authErrorEmailInUse =>
      'Bu e-posta zaten başka bir hesapla ilişkili.';

  @override
  String get authErrorOperationNotAllowed =>
      'Bu giriş yöntemi şu anda devre dışı. Lütfen farklı bir seçenek deneyin.';

  @override
  String get authErrorWeakPassword =>
      'Devam etmeden önce daha güçlü bir parola seçin.';

  @override
  String get authErrorRequiresRecentLogin =>
      'Bu işlemi tamamlamak için lütfen yeniden oturum açın.';

  @override
  String get authErrorCredentialInUse =>
      'Bu kimlik bilgileri zaten başka bir hesapla ilişkili.';

  @override
  String get authErrorInvalidCredential =>
      'Sağlanan kimlik bilgileri geçersiz veya süresi dolmuş.';

  @override
  String get authErrorGeneric => 'İstek tamamlanamadı. Lütfen tekrar deneyin.';

  @override
  String get authErrorNetworkRequestFailed =>
      'Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get authErrorTooManyRequests =>
      'Çok fazla deneme. Tekrar denemeden önce bekleyin.';

  @override
  String chatHistoryDeleteConversationWarning(String title) {
    return '\"$title\" konuşmasını silmek istiyor musun?';
  }

  @override
  String get cancelButtonLabel => 'Vazgeç';

  @override
  String get okButtonLabel => 'Tamam';

  @override
  String get doneButtonLabel => 'Bitti';

  @override
  String get logoutButtonLabel => 'Çıkış';

  @override
  String get sendButtonLabel => 'Gönder';

  @override
  String get retryButtonShortLabel => 'Yeniden dene';

  @override
  String get conversationHintLabel => 'Conversation';

  @override
  String get selectAppointmentHintLabel => 'Randevu seç';

  @override
  String get cameraLabel => 'Kamera';

  @override
  String get microphoneLabel => 'Mikrofon';

  @override
  String get cameraPermissionGrantedLabel => 'Kamera izni verildi';

  @override
  String get microphonePermissionGrantedLabel => 'Mikrofon izni verildi';

  @override
  String get createSessionButtonLabel => 'Oturum oluştur';

  @override
  String get joinButtonLabel => 'Katıl';

  @override
  String get approveButtonLabel => 'Onayla';

  @override
  String get bookButtonLabel => 'Randevu al';

  @override
  String get bookedLabel => 'Alındı';

  @override
  String get cancelledLabel => 'İptal edildi';

  @override
  String get typeMessageHint => 'Mesaj yaz…';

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
  String get onlineTherapyDemoNavAppointments => 'Randevular';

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
      'Terapist doğrulaması';

  @override
  String get onlineTherapyDemoNavAuditFeed => 'İşlem geçmişi';

  @override
  String get deleteButtonLabel => 'Sil';

  @override
  String get chatHistoryEmpty => 'Henüz kayıtlı sohbet yok.';

  @override
  String chatHistoryConversationTitle(int index) {
    return 'Sohbet $index';
  }

  @override
  String chatHistoryUpdatedAt(String timestamp) {
    return '$timestamp tarihinde güncellendi';
  }

  @override
  String get chartPageTitle => 'Bitcoin Fiyatı (USD)';

  @override
  String get chartPageDescription =>
      'Son 7 günün kapanış fiyatı (CoinGecko verisi)';

  @override
  String get chartPageError => 'Grafik verileri yüklenemedi.';

  @override
  String get chartPageEmpty => 'Henüz grafik verisi yok.';

  @override
  String get chartZoomToggleLabel => 'Yakınlaştırmayı etkinleştir';

  @override
  String get chartDataSourceCache => 'Önbellek';

  @override
  String get chartDataSourceSupabaseEdge => 'Supabase (Edge)';

  @override
  String get chartDataSourceSupabaseTables => 'Supabase (Tablolar)';

  @override
  String get chartDataSourceFirebaseCloud => 'Firebase (Bulut)';

  @override
  String get chartDataSourceFirebaseFirestore => 'Firebase (Firestore)';

  @override
  String get chartDataSourceRemote => 'Uzak';

  @override
  String get graphqlSampleTitle => 'GraphQL Ülkeleri';

  @override
  String get graphqlSampleFilterLabel => 'Kıtaya göre filtrele';

  @override
  String get graphqlSampleAllContinents => 'Tüm kıtalar';

  @override
  String get graphqlSampleErrorTitle => 'Bir sorun oluştu';

  @override
  String get graphqlSampleGenericError => 'Şu anda ülkeler yüklenemedi.';

  @override
  String get graphqlSampleRetryButton => 'Tekrar dene';

  @override
  String get graphqlSampleEmpty => 'Seçilen filtrelerle ülke bulunamadı.';

  @override
  String get graphqlSampleCapitalLabel => 'Başkent';

  @override
  String get graphqlSampleCurrencyLabel => 'Para birimi';

  @override
  String get graphqlSampleNetworkError =>
      'Ağ hatası. Bağlantınızı kontrol edip yeniden deneyin.';

  @override
  String get graphqlSampleInvalidRequestError =>
      'İstek reddedildi. Farklı bir filtre deneyin.';

  @override
  String get graphqlSampleServerError =>
      'Hizmet şu anda kullanılamıyor. Lütfen daha sonra tekrar deneyin.';

  @override
  String get graphqlSampleDataError =>
      'Beklenmedik bir yanıt alındı. Lütfen yeniden deneyin.';

  @override
  String get graphqlSampleDataSourceCache => 'Önbellek';

  @override
  String get graphqlSampleDataSourceSupabaseEdge => 'Supabase (Edge)';

  @override
  String get graphqlSampleDataSourceSupabaseTables => 'Supabase (Tablolar)';

  @override
  String get graphqlSampleDataSourceRemote => 'Uzak';

  @override
  String get exampleWebsocketButton => 'WebSocket demosunu aç';

  @override
  String get exampleEventBusDemoButton => 'Event Bus demosunu aç';

  @override
  String get exampleNativePlatformShowcaseButton =>
      'Yerel Platform vitrinini aç';

  @override
  String get nativePlatformShowcaseTitle => 'Yerel platform vitrini';

  @override
  String get nativePlatformShowcaseIntro =>
      'Flutter birçok platformda çalışır. Bu sayfa Dart\'tan Swift, Kotlin ve C/C++ çağırarak Dart dışı kodun depolar ve kanallar arkasında nasıl çalıştığını gösterir.';

  @override
  String get nativePlatformShowcaseInteropTitle =>
      'Canlı yerel birlikte çalışma';

  @override
  String get nativePlatformShowcaseInteropSubtitle =>
      'Her satır, bu cihazda Dart\'tan ana veya yerel koda gerçek bir çağrıdır.';

  @override
  String get nativePlatformShowcaseInteropSwiftLabel =>
      'Dart → Swift (MethodChannel)';

  @override
  String get nativePlatformShowcaseInteropKotlinLabel =>
      'Dart → Kotlin (MethodChannel)';

  @override
  String get nativePlatformShowcaseInteropCppLabel => 'Dart → C/C++ (FFI)';

  @override
  String get nativePlatformShowcaseInteropStatusSuccess => 'Başarılı';

  @override
  String get nativePlatformShowcaseInteropStatusUnavailable =>
      'Bu platformda kullanılamıyor';

  @override
  String get nativePlatformShowcaseInteropStatusFailed => 'Çağrı başarısız';

  @override
  String get nativePlatformShowcaseRuntimePlatformLabel =>
      'Çalışma zamanı platformu';

  @override
  String get nativePlatformShowcaseUiFamilyLabel => 'UI ailesi';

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
      'Yerel görünüm gömme';

  @override
  String get nativePlatformShowcaseCapabilityNativeViewEmbeddingSummary =>
      'Widget\'lar yetmediğinde yerel UI yüzeylerini Flutter düzenlerine gömün.';

  @override
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerTitle =>
      'Platform paketleme';

  @override
  String get nativePlatformShowcaseCapabilityPlatformPackageManagerSummary =>
      'Platform paketlerini Flutter paketiyle birlikte dağıtın ve güncelleyin.';

  @override
  String get nativePlatformShowcaseCapabilityNativeCodeInteropTitle =>
      'Yerel kod birlikte çalışabilirliği';

  @override
  String get nativePlatformShowcaseCapabilityNativeCodeInteropSummary =>
      'Depolar ve platform kanalları arkasında platform dillerini çağırın.';

  @override
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsTitle =>
      'Düşük seviye grafik';

  @override
  String get nativePlatformShowcaseCapabilityLowLevelGraphicsSummary =>
      'Flutter tuvali yetersiz kaldığında GPU destekli API\'lere erişin.';

  @override
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesTitle =>
      'Uyarlanabilir jestler';

  @override
  String get nativePlatformShowcaseCapabilityAdaptiveGesturesSummary =>
      'Hareket, dokunsal geri bildirim ve gezinmeyi platform beklentilerine göre ayarlayın.';

  @override
  String get nativePlatformShowcaseLesson1Title => 'Değiştirmeyin, birleştirin';

  @override
  String get nativePlatformShowcaseLesson1Body =>
      'Flutter, yerel platform görünümlerini değiştirmek yerine onlarla entegre olabilir.';

  @override
  String get nativePlatformShowcaseLesson2Title =>
      'Tasarım sistemlerini ayırın';

  @override
  String get nativePlatformShowcaseLesson2Body =>
      'Tasarım sistemleri çekirdek uygulama mantığından ayrılmalıdır.';

  @override
  String get nativePlatformShowcaseLesson3Title =>
      'Platform davranışını izole edin';

  @override
  String get nativePlatformShowcaseLesson3Body =>
      'Platforma özgü davranış widget\'lara dağılmamalı, izole edilmelidir.';

  @override
  String get nativePlatformShowcaseLesson4Title =>
      'Yerel birlikte çalışmayı soyutlayın';

  @override
  String get nativePlatformShowcaseLesson4Body =>
      'Yerel birlikte çalışma soyutlamaların arkasında kalmalı; uygulama test edilebilir olmalı.';

  @override
  String get nativePlatformShowcaseLoadError =>
      'Platform vitrin verisi yüklenemedi.';

  @override
  String get nativePlatformShowcaseRetry => 'Tekrar dene';

  @override
  String get nativePlatformShowcaseTelemetryTitle => 'Yerel telemetri akışı';

  @override
  String get nativePlatformShowcaseTelemetrySubtitle =>
      'Yüksek frekanslı yerel örnekler ana iş parçacığı dışında toplanır ve sınırlı EventChannel olayları olarak iletilir.';

  @override
  String get nativePlatformShowcaseTelemetryWaiting =>
      'Yerel telemetri bekleniyor…';

  @override
  String get nativePlatformShowcaseTelemetryUnavailable =>
      'Yerel telemetri akışı bu platformda kullanılamıyor.';

  @override
  String get nativePlatformShowcaseTelemetryFailed =>
      'Yerel telemetri akışı başarısız oldu.';

  @override
  String get nativePlatformShowcaseTelemetrySourceRateLabel => 'Kaynak hızı';

  @override
  String get nativePlatformShowcaseTelemetryDeliveredRateLabel => 'İletim hızı';

  @override
  String get nativePlatformShowcaseTelemetrySampleCountLabel =>
      'Olay başına örnek';

  @override
  String get nativePlatformShowcaseTelemetryDroppedCountLabel =>
      'Atılan örnekler';

  @override
  String get nativePlatformShowcaseTelemetryAverageValueLabel => 'Son ortalama';

  @override
  String get nativePlatformShowcaseTelemetryValueAgeLabel => 'Değer yaşı';

  @override
  String get nativePlatformShowcaseTelemetryReceiptAgeLabel => 'Alım yaşı';

  @override
  String get nativePlatformShowcaseTelemetryValueStale =>
      'Gösterilen değer bayat';

  @override
  String get nativePlatformShowcaseTelemetryValueFresh =>
      'Gösterilen değer taze';

  @override
  String get nativePlatformShowcaseTelemetrySourceLive => 'Kaynak canlı';

  @override
  String get nativePlatformShowcaseTelemetrySourceQuiet =>
      'Kaynak alımı zaman aşımına uğradı';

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
      'Yerel platform görünümü';

  @override
  String get nativePlatformShowcasePlatformViewBody =>
      'Bu banner, özel Swift/Kotlin fabrikaları tarafından barındırılan gerçek bir UiKitView veya AndroidView.';

  @override
  String get nativePlatformShowcasePlatformViewUnavailable =>
      'Yerel platform görünümü gömme iOS ve Android cihazlarda kullanılabilir.';

  @override
  String get nativePlatformShowcaseActionsTitle => 'Yerel eylemler';

  @override
  String get nativePlatformShowcaseActionsSubtitle =>
      'Haptik ve sistem paylaşım sayfası için host MethodChannel komutlarını çağırın.';

  @override
  String get nativePlatformShowcaseHapticButton => 'Haptik tetikle';

  @override
  String get nativePlatformShowcaseShareButton => 'Demo metnini paylaş';

  @override
  String get nativePlatformShowcaseShareDemoText =>
      'Flutter yerel platform vitrininden merhaba';

  @override
  String get nativePlatformShowcaseActionSuccess => 'Başarılı';

  @override
  String get nativePlatformShowcaseActionFailed => 'Başarısız';

  @override
  String get nativePlatformShowcaseActionUnavailable => 'Kullanılamıyor';

  @override
  String get nativePlatformShowcaseLastActionLabel => 'Son eylem';

  @override
  String get nativeSecurityShowcaseSectionTitle => 'Yerel güvenlik';

  @override
  String get nativeSecurityShowcaseSectionSubtitle =>
      'Android Keystore/biyometri ve iOS CryptoKit/Keychain/Secure Enclave\'e canlı kripto, güvenli depolama ve doğrulama çağrıları. Dart\'a yalnızca durum, neden kodu ve sayaçlar ulaşır.';

  @override
  String get nativeSecurityCardCryptoTitle => 'Yerel kripto';

  @override
  String get nativeSecurityCardCryptoDescription =>
      'P-256 anahtarları mümkün olduğunda Secure Enclave veya Android Keystore kullanır; AES-GCM anahtarının konumu cihaz bazında gösterilir.';

  @override
  String get nativeSecurityRunP256Label => 'P-256 imzala/doğrula çalıştır';

  @override
  String get nativeSecurityRunAesLabel => 'AES-GCM gidiş-dönüşü çalıştır';

  @override
  String get nativeSecurityCardCertificateTitle =>
      'Sertifika pinleme politikası';

  @override
  String get nativeSecurityCardCertificateDescription =>
      'Uygulamanın yapılandırılmış TLS/SPKI pin politikasının özeti. Pinler asla gösterilmez.';

  @override
  String get nativeSecurityCertificateModeLabel => 'Mod';

  @override
  String get nativeSecurityCertificatePinHashLabel => 'Pin hash türü';

  @override
  String get nativeSecurityCertificateHostCountLabel =>
      'Yapılandırılmış sunucular';

  @override
  String get nativeSecurityCertificatePrimaryPinCountLabel =>
      'Yapılandırılmış pinler';

  @override
  String get nativeSecurityCertificateBackupPinCountLabel => 'Yedek pinler';

  @override
  String get nativeSecurityOpenCertificateDemoLabel =>
      'Değiştirilebilir pin demosunu aç';

  @override
  String get nativeSecurityCertificateMutableDemoUnavailable =>
      'Değiştirilebilir demo bu derlemede kullanılamıyor.';

  @override
  String get nativeSecurityCardStorageTitle => 'Güvenli depolama yaşam döngüsü';

  @override
  String get nativeSecurityCardStorageDescription =>
      'Keystore/Keychain destekli depolamaya bir sınama değeri yazar, geri okur ve siler. Değerin kendisi asla günlüğe kaydedilmez veya gösterilmez.';

  @override
  String get nativeSecurityRunStorageLabel =>
      'Depolama yaşam döngüsünü çalıştır';

  @override
  String get nativeSecurityCardAppCheckTitle => 'App Check doğrulaması';

  @override
  String get nativeSecurityCardAppCheckDescription =>
      'Önbelleğe alınmış bir Firebase App Check jetonunun alınabilir olup olmadığını kontrol eder. Sağlayıcılar Firebase Console\'da kaydedilene kadar bu kontrol \'kurulum gerekli\' döner — bu beklenen davranıştır.';

  @override
  String get nativeSecurityAppCheckDisclaimer =>
      'Jetonun kendisi asla gösterilmez veya saklanmaz. Console kaydı ayrı bir takip adımıdır ve diğer güvenlik kartları için zorunlu değildir.';

  @override
  String get nativeSecurityRunAppCheckLabel => 'App Check jetonunu kontrol et';

  @override
  String get nativeSecurityAppCheckIdleHint =>
      'Firebase Console App Check kaydı henüz yapılmadıysa sonuç \'kurulum gerekli\' olur. Bu demo için normaldir.';

  @override
  String get nativeSecurityAppCheckStatusSetupNeeded => 'Kurulum gerekli';

  @override
  String get nativeSecurityAppCheckSetupGuidance =>
      'Firebase Console\'da App Check sağlayıcılarını kaydedin (yerel derlemeler için Debug; Android\'de Play Integrity, iOS\'ta App Attest), uygulamayı yeniden derleyin ve tekrar kontrol edin. Diğer yerel güvenlik kartları bu adıma bağlı değildir.';

  @override
  String get nativeSecurityAppCheckErrorGuidance =>
      'Bu cihazda doğrulama başarısız oldu. Console kaydı henüz bitmediyse sağlayıcı kurulumunu tamamlayıp yeniden deneyin. Jeton asla gösterilmez.';

  @override
  String nativeSecurityAppCheckIssuedDetail(String provider) {
    return 'Önbellekte jeton alınabilir (yapılandırılmış sağlayıcı: $provider). Jeton içeriği asla gösterilmez.';
  }

  @override
  String get nativeSecurityCardBiometricTitle => 'Biyometrik korumalı işlem';

  @override
  String get nativeSecurityCardBiometricDescription =>
      'Donanım destekli bir anahtara bağlı biyometrik güçlü bir istem arkasında küçük bir kripto işlemi çalıştırır.';

  @override
  String get nativeSecurityRunBiometricLabel => 'Biyometrik işlemi çalıştır';

  @override
  String get nativeSecurityOutcomeIdle => 'Henüz çalıştırılmadı';

  @override
  String get nativeSecurityStatusSuccess => 'Başarılı';

  @override
  String get nativeSecurityStatusUnavailable => 'Kullanılamıyor';

  @override
  String get nativeSecurityStatusDenied => 'Reddedildi';

  @override
  String get nativeSecurityStatusFailed => 'Başarısız';

  @override
  String get nativeSecurityReasonOk => 'Cihazda tamamlandı.';

  @override
  String get nativeSecurityReasonMobileOnly =>
      'Yalnızca iOS ve Android\'de kullanılabilir.';

  @override
  String get nativeSecurityReasonMissingPlugin =>
      'Yerel işleyici bu derlemede kayıtlı değil.';

  @override
  String get nativeSecurityReasonTimeout => 'Yerel çağrı zaman aşımına uğradı.';

  @override
  String get nativeSecurityReasonMalformedReply =>
      'Yerel yanıt hatalı biçimliydi.';

  @override
  String get nativeSecurityReasonPlatformError =>
      'Yerel platform çağrısı başarısız oldu.';

  @override
  String get nativeSecurityReasonSecureEnclaveUnavailable =>
      'Bu cihazda Secure Enclave kullanılamıyor.';

  @override
  String get nativeSecurityReasonKeystoreUnavailable =>
      'Android Keystore bir anahtar oluşturamadı.';

  @override
  String get nativeSecurityReasonBiometricNotEnrolled =>
      'Bu cihazda kayıtlı biyometri yok.';

  @override
  String get nativeSecurityReasonBiometricLockout =>
      'Biyometrik sensör geçici olarak kilitlendi.';

  @override
  String get nativeSecurityReasonBiometricCanceled =>
      'Biyometrik istem iptal edildi.';

  @override
  String get nativeSecurityReasonBiometricUnsupported =>
      'Bu cihazda biyometrik donanım desteklenmiyor.';

  @override
  String get nativeSecurityReasonConcurrentPrompt =>
      'Başka bir biyometrik istem zaten etkin.';

  @override
  String get nativeSecurityReasonNotConfiguredOrTokenNull =>
      'Henüz App Check jetonu yok — Firebase Console kaydı hâlâ bekleniyor.';

  @override
  String get nativeSecurityReasonAppCheckError =>
      'App Check doğrulaması başarısız oldu.';

  @override
  String get eventBusDemoTitle => 'Event Bus demosu';

  @override
  String get eventBusDemoIntro =>
      'Bağlantısız iletişimi simüle eder: giriş paneli olay yayınlar; ana sayfa ve bildirim panelleri birbirine referans vermeden dinler. Uygulama geneli sinyaller için Event Bus\'u ölçülü kullanın — ekran durumunu Cubit/BLoC\'ta tutun.';

  @override
  String get eventBusDemoLoginPanelTitle => 'Giriş ekranı (yayıncı)';

  @override
  String get eventBusDemoHomePanelTitle => 'Ana sayfa (dinleyici)';

  @override
  String get eventBusDemoNotificationPanelTitle =>
      'Bildirim servisi (dinleyici)';

  @override
  String get eventBusDemoUserIdLabel => 'Kullanıcı ID';

  @override
  String get eventBusDemoLoginButton => 'UserLoggedInEvent gönder';

  @override
  String get eventBusDemoLogoutButton => 'UserLoggedOutEvent gönder';

  @override
  String get eventBusDemoHomeWaiting => 'UserLoggedInEvent bekleniyor…';

  @override
  String eventBusDemoHomeActive(String userId, int count) {
    return 'Kullanıcı $userId aktif. Ana sayfa $count kez yenilendi.';
  }

  @override
  String get eventBusDemoNotificationIdle => 'Push kanalı boşta.';

  @override
  String eventBusDemoNotificationConnected(String userId) {
    return 'Kullanıcı $userId için push bağlandı.';
  }

  @override
  String get eventBusDemoGuidance =>
      'Uygun: analitik, tostlar, gevşek modül kancaları. Kaçının: birincil UI durumu ve iş akışları — bunun yerine Cubit/BLoC kullanın. dispose() içinde abonelikleri her zaman iptal edin.';

  @override
  String get exampleGoogleMapsButton => 'Google Haritalar demosunu aç';

  @override
  String exampleNativeBatteryLabel(int percent) {
    return 'Pil seviyesi: %$percent';
  }

  @override
  String get websocketDemoTitle => 'WebSocket demosu';

  @override
  String get websocketDemoWebUnsupported =>
      'WebSocket demosu web derlemelerinde henüz kullanılabilir değil.';

  @override
  String get websocketReconnectTooltip => 'Yeniden bağlan';

  @override
  String get websocketEmptyState =>
      'Henüz mesaj yok. Başlamak için bir mesaj gönderin.';

  @override
  String get websocketMessageHint => 'Bir mesaj yazın';

  @override
  String get websocketSendButton => 'Gönder';

  @override
  String websocketStatusConnected(String endpoint) {
    return '$endpoint adresine bağlandı';
  }

  @override
  String websocketStatusConnecting(String endpoint) {
    return '$endpoint adresine bağlanılıyor...';
  }

  @override
  String websocketErrorLabel(String error) {
    return 'WebSocket hatası: $error';
  }

  @override
  String get googleMapsPageTitle => 'Google Haritalar demosu';

  @override
  String get googleMapsPageGenericError => 'Harita verileri yüklenemedi.';

  @override
  String get googleMapsPageControlsHeading => 'Harita kontrolleri';

  @override
  String get googleMapsPageMapTypeNormal => 'Standart haritayı göster';

  @override
  String get googleMapsPageMapTypeHybrid => 'Hibrit haritayı göster';

  @override
  String get googleMapsPageTrafficToggle => 'Canlı trafiği göster';

  @override
  String get googleMapsPageApiKeyHelp =>
      'Canlı döşemeleri görebilmek için Google Haritalar API anahtarlarını yerel projelere ekleyin.';

  @override
  String get googleMapsPageEmptyLocations => 'Gösterilecek konum yok.';

  @override
  String get googleMapsPageLocationsHeading => 'Öne çıkan konumlar';

  @override
  String get googleMapsPageFocusButton => 'Odaklan';

  @override
  String get googleMapsPageSelectedBadge => 'Seçildi';

  @override
  String get googleMapsPageMissingKeyTitle =>
      'Google Haritalar API anahtarı ekle';

  @override
  String get googleMapsPageMissingKeyDescription =>
      'Bu demoyu kullanmak için yerel projelere geçerli Google Haritalar API anahtarlarını ekleyin.';

  @override
  String get googleMapsPageUnsupportedDescription =>
      'Google Haritalar demosu yalnızca Android ve iOS derlemelerinde kullanılabilir.';

  @override
  String get syncStatusOfflineTitle => 'Çevrimdışısın';

  @override
  String syncStatusOfflineMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: '# değişikliği',
      one: '# değişikliği',
      zero: 'Değişikliklerini',
    );
    return '$_temp0 çevrimiçi olduğunda senkronize edeceğiz.';
  }

  @override
  String get syncStatusSyncingTitle => 'Değişiklikler senkronize ediliyor';

  @override
  String syncStatusSyncingMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: '# değişiklik senkronize ediliyor…',
      one: '# değişiklik senkronize ediliyor…',
      zero: 'Son güncellemeler tamamlanıyor.',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusPendingTitle => 'Bekleyen değişiklikler';

  @override
  String syncStatusPendingMessage(int pendingCount) {
    String _temp0 = intl.Intl.pluralLogic(
      pendingCount,
      locale: localeName,
      other: 'Senkronizasyon bekleyen # değişiklik.',
      one: 'Senkronizasyon bekleyen # değişiklik.',
    );
    return '$_temp0';
  }

  @override
  String get syncStatusDegradedTitle => 'Senkronizasyon sorunları algılandı';

  @override
  String get syncStatusDegradedMessage =>
      'Bazı veriler senkronize edilmemiş olabilir. Senkronizasyonu yeniden denemek için tekrar dene.';

  @override
  String get backendDisabledTitle => 'Backend devre dışı';

  @override
  String get backendDisabledMessage =>
      'Backend olmadan web modu. Firebase/Supabase yapılandırılmadı.';

  @override
  String get syncStatusSyncNowButton => 'Şimdi senkronize et';

  @override
  String counterLastSynced(Object timestamp) {
    return 'Son senkronizasyon: $timestamp';
  }

  @override
  String counterChangeId(Object changeId) {
    return 'Değişiklik kimliği: $changeId';
  }

  @override
  String get syncQueueInspectorButton => 'Senkron kuyruğunu göster';

  @override
  String get syncQueueInspectorEmpty => 'Bekleyen işlem yok.';

  @override
  String get syncQueueInspectorTitle => 'Bekleyen senkron işlemleri';

  @override
  String syncQueueInspectorOperation(String entity, int attempts) {
    return 'Varlık: $entity, deneme: $attempts';
  }

  @override
  String get exampleTodoListButton => 'Yapılacaklar demosu';

  @override
  String get exampleChatListButton => 'Sohbet demosu';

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
  String get todoListEditAction => 'Düzenle';

  @override
  String get todoListCompleteAction => 'Tamamla';

  @override
  String get todoListUndoAction => 'Aktif yap';

  @override
  String get todoListDeleteDialogTitle => 'Delete todo?';

  @override
  String todoListDeleteDialogMessage(String title) {
    return 'Delete \"$title\"? This cannot be undone.';
  }

  @override
  String get todoListSearchHint => 'Görevleri ara...';

  @override
  String get todoListDeleteUndone => 'Görev silindi';

  @override
  String get todoListSortAction => 'Sırala';

  @override
  String get todoListSortDateDesc => 'Tarih (en yeni önce)';

  @override
  String get todoListSortDateAsc => 'Tarih (en eski önce)';

  @override
  String get todoListSortTitleAsc => 'Başlık (A\'dan Z\'ye)';

  @override
  String get todoListSortTitleDesc => 'Başlık (Z\'den A\'ya)';

  @override
  String get todoListSortManual => 'Manuel (sürükleyerek yeniden sırala)';

  @override
  String get todoListSortPriorityDesc => 'Öncelik (yüksekten düşüğe)';

  @override
  String get todoListSortPriorityAsc => 'Öncelik (düşükten yükseğe)';

  @override
  String get todoListSortDueDateAsc => 'Son tarih (en erken önce)';

  @override
  String get todoListSortDueDateDesc => 'Son tarih (en geç önce)';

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
  String get todoListNoDueDate => 'Son tarih yok';

  @override
  String get todoListClearDueDate => 'Son tarihi kaldır';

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
  String get exampleCameraGalleryButton => 'Kamera ve Galeri Demo';

  @override
  String get cameraGalleryPageTitle => 'Kamera ve Galeri';

  @override
  String get cameraGalleryTakePhoto => 'Fotoğraf çek';

  @override
  String get cameraGalleryPickFromGallery => 'Galeriden seç';

  @override
  String get cameraGalleryNoImage => 'Resim seçilmedi';

  @override
  String get cameraGalleryPermissionDenied =>
      'Kamera veya galeri erişimi reddedildi.';

  @override
  String get cameraGalleryCancelled => 'Seçim iptal edildi.';

  @override
  String get cameraGalleryGenericError =>
      'Bir şeyler yanlış gitti. Lütfen tekrar deneyin.';

  @override
  String get cameraGalleryFileTooLarge =>
      'Bu dosya çok büyük. Daha küçük bir görsel seçin.';

  @override
  String get cameraGalleryCameraUnavailable =>
      'Kamera kullanılamıyor. Gerçek cihaz kullanın veya galeriden seçin.';

  @override
  String get cameraGalleryProcessingLabel => 'Cihaz üzerinde işleme';

  @override
  String get cameraGalleryFilterOriginal => 'Orijinal';

  @override
  String get cameraGalleryFilterGrayscale => 'Gri tonlama';

  @override
  String get cameraGalleryFilterSepia => 'Sepya';

  @override
  String get cameraGalleryFilterInvert => 'Ters çevir';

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
  String get genuiDemoHintText => 'UI oluşturmak için bir mesaj girin...';

  @override
  String get genuiDemoSendButton => 'Gönder';

  @override
  String get genuiDemoErrorTitle => 'Hata';

  @override
  String get genuiDemoNoApiKey =>
      'GEMINI_API_KEY yapılandırılmamış. Lütfen secrets.json\'a ekleyin veya --dart-define=GEMINI_API_KEY=... kullanın';

  @override
  String get walletconnectAuthTitle => 'Cüzdan Bağla';

  @override
  String get connectWalletButton => 'Cüzdan Bağla';

  @override
  String get walletAddress => 'Cüzdan Adresi';

  @override
  String get linkToFirebase => 'Hesaba Bağla';

  @override
  String get relinkToAccount => 'Hesaba Yeniden Bağla';

  @override
  String get disconnectWallet => 'Bağlantıyı Kes';

  @override
  String get walletConnected => 'Cüzdan Bağlandı';

  @override
  String get walletLinked => 'Cüzdan Hesaba Bağlandı';

  @override
  String get walletConnectError => 'Cüzdan bağlantısı başarısız';

  @override
  String get walletLinkError => 'Cüzdan hesaba bağlanamadı';

  @override
  String get walletProfileSection => 'Profil';

  @override
  String get balanceOffChain => 'Bakiye (zincir dışı)';

  @override
  String get balanceOnChain => 'Bakiye (zincir üzeri)';

  @override
  String get rewards => 'Ödüller';

  @override
  String get lastClaim => 'Son talep';

  @override
  String get lastClaimNever => 'Hiç';

  @override
  String get nfts => 'NFT\'ler';

  @override
  String nftsCount(int count) {
    return '$count NFT';
  }

  @override
  String get playlearnTitle => 'Playlearn';

  @override
  String get playlearnTopicAnimals => 'Hayvanlar';

  @override
  String get playlearnListen => 'Dinle';

  @override
  String get playlearnTapToListen => 'Dinlemek için dokun';

  @override
  String get playlearnBack => 'Geri';

  @override
  String get openPlaylearnTooltip => 'Playlearn\'i Aç';

  @override
  String get openIgamingDemoTooltip => 'iGaming Demo';

  @override
  String get whiteboardChoosePenColor => 'Kalem rengi seç';

  @override
  String get whiteboardPickColor => 'Renk seç';

  @override
  String get whiteboardUndo => 'Geri al';

  @override
  String get whiteboardUndoLastStroke => 'Son çizgiyi geri al';

  @override
  String get whiteboardRedo => 'Yinele';

  @override
  String get whiteboardRedoLastStroke => 'Geri alınan çizgiyi yinele';

  @override
  String get whiteboardClear => 'Temizle';

  @override
  String get whiteboardClearAllStrokes => 'Tüm çizgileri temizle';

  @override
  String get whiteboardPenColor => 'Kalem rengi';

  @override
  String get whiteboardStrokeWidth => 'Çizgi kalınlığı';

  @override
  String get whiteboardStrokeWidthThin => 'İnce';

  @override
  String get whiteboardStrokeWidthMedium => 'Orta';

  @override
  String get whiteboardStrokeWidthThick => 'Kalın';

  @override
  String get whiteboardStrokeWidthExtra => 'Ekstra';

  @override
  String get errorUnknown => 'Bilinmeyen bir hata oluştu';

  @override
  String get errorNetwork =>
      'Ağ bağlantı hatası. İnternet bağlantınızı kontrol edin.';

  @override
  String get errorTimeout =>
      'İstek zaman aşımına uğradı. Lütfen tekrar deneyin.';

  @override
  String get errorUnauthorized =>
      'Kimlik doğrulama gerekli. Lütfen tekrar giriş yapın.';

  @override
  String get errorForbidden => 'Erişim reddedildi. Bu işlem için yetkiniz yok.';

  @override
  String get errorNotFound => 'İstenen kaynak bulunamadı.';

  @override
  String get errorServer => 'Sunucu hatası. Lütfen daha sonra tekrar deneyin.';

  @override
  String get errorGeneric => 'Bir şeyler yanlış gitti. Lütfen tekrar deneyin.';

  @override
  String get errorClient =>
      'İstemci hatası. İsteğinizi kontrol edip tekrar deneyin.';

  @override
  String get errorTooManyRequests =>
      'Çok fazla istek. Tekrar denemeden önce bekleyin.';

  @override
  String get errorServiceUnavailable =>
      'Hizmet geçici olarak kullanılamıyor. Lütfen bir dakika sonra tekrar deneyin.';

  @override
  String get igamingDemoLobbyTitle => 'iGaming Demo';

  @override
  String get igamingDemoBalanceLabel => 'Sanal bakiye';

  @override
  String get igamingDemoPlayGame => 'Şans Çarkı Oyna';

  @override
  String get igamingDemoGameTitle => 'Şans Çarkı';

  @override
  String get igamingDemoStakeLabel => 'Bahis';

  @override
  String get igamingDemoPlayButton => 'Çevir';

  @override
  String get igamingDemoResultWin => 'Kazandınız!';

  @override
  String get igamingDemoResultLoss => 'Bu sefer kazanamadınız.';

  @override
  String get igamingDemoPlayAgain => 'Tekrar oyna';

  @override
  String get igamingDemoBackToLobby => 'Lobiye dön';

  @override
  String get igamingDemoErrorInsufficientBalance => 'Bakiye yetersiz';

  @override
  String get igamingDemoErrorLoadBalance => 'Bakiye yüklenemedi';

  @override
  String get igamingDemoSymbolLegendTitle => 'Semboller';

  @override
  String get igamingDemoSymbolWinHint =>
      'Üç aynı sembol = Kazanç. Farklı semboller = Kazanç yok.';

  @override
  String get igamingDemoSymbol7 => 'Yedi';

  @override
  String get igamingDemoSymbolStar => 'Yıldız';

  @override
  String get igamingDemoSymbolDiamond => 'Elmas';

  @override
  String get igamingDemoSymbolCircle => 'Daire';

  @override
  String get igamingDemoSymbolTriangle => 'Üçgen';

  @override
  String get igamingDemoSymbolGem => 'Taş';

  @override
  String get exampleIgamingDemoButton => 'iGaming Demo';

  @override
  String get exampleFcmDemoButton => 'FCM Demo';

  @override
  String get exampleFirebaseFunctionsButton => 'Firebase Functions testi';

  @override
  String get firebaseFunctionsTestTitle => 'Firebase Functions';

  @override
  String get firebaseFunctionsCallButton => 'helloWorld çağır';

  @override
  String get firebaseFunctionsTokenCallButton =>
      'issueRenderChatDemoHfReadToken çağır';

  @override
  String get firebaseFunctionsAuthRequired =>
      'Jeton fonksiyonunu çağırmak için oturum açın.';

  @override
  String get firebaseFunctionsSafeError =>
      'Callable başarısız (ayrıntılar gizli).';

  @override
  String get firebaseFunctionsGenericError => 'Callable başarısız.';

  @override
  String get firebaseFunctionsMalformedResponse =>
      'Callable beklenmeyen bir yanıt döndürdü.';

  @override
  String get firebaseFunctionsResultLabel => 'Sonuç';

  @override
  String get firebaseUnavailableMessage => 'Firebase başlatılmadı.';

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
  String get iotDemoDeviceListEmpty => 'Cihaz bulunamadı';

  @override
  String get iotDemoConnect => 'Bağlan';

  @override
  String get iotDemoDisconnect => 'Bağlantıyı kes';

  @override
  String get iotDemoToggle => 'Değiştir';

  @override
  String get iotDemoSetValue => 'Değer ayarla';

  @override
  String get iotDemoSetValueHint => 'Değer';

  @override
  String get iotDemoStatusDisconnected => 'Bağlı değil';

  @override
  String get iotDemoStatusConnecting => 'Bağlanıyor';

  @override
  String get iotDemoStatusConnected => 'Bağlı';

  @override
  String get iotDemoDeviceTypeLight => 'Işık';

  @override
  String get iotDemoDeviceTypeThermostat => 'Termostat';

  @override
  String get iotDemoDeviceTypePlug => 'Priz';

  @override
  String get iotDemoDeviceTypeSensor => 'Sensör';

  @override
  String get iotDemoDeviceTypeSwitch => 'Anahtar';

  @override
  String get iotDemoErrorLoad => 'Cihazlar yüklenemedi';

  @override
  String get iotDemoErrorConnect => 'Bağlantı başarısız';

  @override
  String get iotDemoErrorDisconnect => 'Bağlantı kesilemedi';

  @override
  String get iotDemoErrorCommand => 'Komut gönderilemedi';

  @override
  String get iotDemoStateOn => 'Açık';

  @override
  String get iotDemoStateOff => 'Kapalı';

  @override
  String iotDemoCurrentValue(String value) {
    return 'Mevcut değer: $value';
  }

  @override
  String iotDemoSetValueOutOfRange(String min, String max) {
    return 'Değer $min ile $max arasında olmalıdır';
  }

  @override
  String get iotDemoSetValueInvalidNumber => 'Geçerli bir sayı girin';

  @override
  String get iotDemoAddDevice => 'Cihaz ekle';

  @override
  String get iotDemoAddDeviceNameHint => 'Cihaz adı';

  @override
  String get iotDemoAddDeviceNameRequired => 'Ad zorunludur';

  @override
  String iotDemoAddDeviceNameTooLong(String max) {
    return 'Ad en fazla $max karakter olabilir';
  }

  @override
  String get iotDemoAddDeviceTypeHint => 'Cihaz türü';

  @override
  String iotDemoAddDeviceInitialValue(String value) {
    return 'Başlangıç değeri: $value';
  }

  @override
  String get iotDemoAddDeviceTooltip => 'Cihaz ekle';

  @override
  String get iotDemoErrorAdd => 'Cihaz eklenemedi';

  @override
  String get iotDemoFilterAll => 'Tümü';

  @override
  String get iotDemoFilterOnOnly => 'Sadece açık';

  @override
  String get iotDemoFilterOffOnly => 'Sadece kapalı';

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
  String get openIotDemoTooltip => 'IoT demosunu aç';

  @override
  String get openRealtimeMarketTooltip => 'Gerçek zamanlı piyasa demosunu aç';

  @override
  String get searchAllResultsSectionTitle => 'TÜM SONUÇLAR';

  @override
  String get searchErrorLoadingResults => 'Sonuçlar yüklenirken hata oluştu';

  @override
  String get searchNoResultsFound => 'Sonuç bulunamadı';

  @override
  String get profileSeeMore => 'DAHA FAZLA';

  @override
  String get moreTooltip => 'Daha fazla';

  @override
  String get whiteboardPageTitle => 'Beyaz tahta';

  @override
  String get playlearnNoWords => 'Kelime yok';

  @override
  String get playlearnNoTopics => 'Konu yok';

  @override
  String get commonEmptyStateTryAgain => 'Tekrar dene';

  @override
  String get profileNoCachedProfile => 'Önbelleğe alınmış profil yok';

  @override
  String get profileCachedProfileDetailsUnavailable =>
      'Profil önbellekte (ayrıntılar kullanılamıyor)';

  @override
  String get loggedOutPhotoLabel => 'fotoğraf';

  @override
  String get sessionExpiredMessage =>
      'Oturumunun süresi doldu. Lütfen yeniden oturum aç.';

  @override
  String get supabaseAuthTitle => 'Supabase Kimlik Doğrulama';

  @override
  String get supabaseAuthSignIn => 'Giriş yap';

  @override
  String get supabaseAuthSignUp => 'Kayıt ol';

  @override
  String get supabaseAuthSignOut => 'Çıkış yap';

  @override
  String get supabaseAuthEmailLabel => 'E-posta';

  @override
  String get supabaseAuthPasswordLabel => 'Parola';

  @override
  String get supabaseAuthPasswordMinLength => 'En az 6 karakter';

  @override
  String get supabaseAuthDisplayNameLabel => 'Görünen ad (isteğe bağlı)';

  @override
  String get supabaseAuthNotConfigured =>
      'Supabase yapılandırılmamış. SUPABASE_URL ve SUPABASE_ANON_KEY değerlerini gizlilere veya ortam değişkenine ekleyin.';

  @override
  String get supabaseAuthErrorInvalidCredentials =>
      'Geçersiz e-posta veya parola';

  @override
  String get supabaseAuthErrorInvalidEmail =>
      'Lütfen geçerli bir e-posta adresi girin.';

  @override
  String get supabaseAuthErrorNetwork =>
      'Ağ hatası. Bağlantınızı kontrol edin.';

  @override
  String get supabaseAuthErrorWeakPassword =>
      'Parola en az 6 karakter olmalıdır.';

  @override
  String get supabaseAuthErrorUserAlreadyExists =>
      'Bu e-posta ile zaten bir hesap var. Giriş yapmayı deneyin.';

  @override
  String supabaseAuthSignedInAs(String email) {
    return '$email olarak giriş yapıldı';
  }

  @override
  String get settingsIntegrationsSection => 'Entegrasyonlar';

  @override
  String get settingsSupabaseAuth => 'Supabase Kimlik Doğrulama';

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
  String get exampleCaseStudyDemoButton => 'Vaka çalışması demosu (diş hekimi)';

  @override
  String get caseStudyDemoTitle => 'Vaka çalışması demosu';

  @override
  String get caseStudyDemoNewCase => 'Yeni vaka';

  @override
  String get caseStudyDemoHistory => 'Geçmiş';

  @override
  String get caseStudyDemoSettings => 'Ayarlar';

  @override
  String get caseStudyDemoMetadataTitle => 'Vaka ayrıntıları';

  @override
  String get caseStudyDoctorNameLabel => 'Hekim adı';

  @override
  String get caseStudyCaseTypeLabel => 'Vaka tipi';

  @override
  String get caseStudyNotesLabel => 'Notlar (isteğe bağlı)';

  @override
  String get caseStudyContinue => 'Devam';

  @override
  String get caseStudyCaseTypeImplant => 'İmplant';

  @override
  String get caseStudyCaseTypeOrtho => 'Ortodonti';

  @override
  String get caseStudyCaseTypeCosmetic => 'Estetik';

  @override
  String get caseStudyCaseTypeGeneral => 'Genel';

  @override
  String get caseStudyRecordTitle => 'Yanıtları kaydet';

  @override
  String caseStudyQuestionProgress(int current, int total) {
    return 'Soru $current / $total';
  }

  @override
  String get caseStudyPickVideoCamera => 'Video kaydet';

  @override
  String get caseStudyPickVideoGallery => 'Galeriden seç';

  @override
  String get caseStudyNext => 'İleri';

  @override
  String get caseStudyGoToReview => 'İncelemeye geç';

  @override
  String get caseStudyBack => 'Geri';

  @override
  String get caseStudyReviewTitle => 'İncele ve gönder';

  @override
  String get caseStudySubmit => 'Gönder';

  @override
  String get caseStudyAbandon => 'Vakayı bırak';

  @override
  String get caseStudyAbandonConfirmBody =>
      'Bu vaka kaydı silinsin ve çekilen tüm klipler silinsin mi?';

  @override
  String get caseStudyDeleteDialogTitle => 'Vaka silinsin mi?';

  @override
  String get caseStudyDeleteDialogBody =>
      'Bu vaka kalıcı olarak silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get caseStudyUploading => 'Yükleniyor…';

  @override
  String get caseStudyDataModeLocalOnly => 'Sadece yerel';

  @override
  String get caseStudyDataModeSupabase => 'Supabase';

  @override
  String get caseStudyHistoryTitle => 'Gönderilen vakalar';

  @override
  String get caseStudyHistoryEmpty => 'Henüz gönderilmiş vaka yok.';

  @override
  String get caseStudyHistoryDetailTitle => 'Vaka detayı';

  @override
  String get caseStudySubmittedAt => 'Gönderildi';

  @override
  String get caseStudyVideoMissing => 'Video dosyası bulunamadı';

  @override
  String get caseStudyErrorGeneric => 'Bir sorun oluştu. Yeniden deneyin.';

  @override
  String get caseStudyHistoryDetailNotFound =>
      'Bu vaka bulunamadı. Kaldırılmış olabilir veya erişiminiz olmayabilir.';

  @override
  String get caseStudyHistoryDetailUnavailable =>
      'Bu vaka yüklenemedi. Bağlantınızı kontrol edip yeniden deneyin.';

  @override
  String get caseStudySubmitLocalHistoryFailed =>
      'Vaka bulutta kaydedildi ancak bu cihazdaki yerel geçmiş güncellenemedi. Aşağıdan «Bu cihazda yeniden kaydet»i kullanın veya buluttaki gönderiler için Geçmiş’e bakın.';

  @override
  String get caseStudyRetryLocalSave => 'Bu cihazda yeniden kaydet';

  @override
  String get caseStudyRefreshDetailTooltip => 'Yenile';

  @override
  String get caseStudySignedUrlsRefreshHint =>
      'Oynatma geçici bağlantılar kullanır (yaklaşık 24 saat). Bir video çalışmazsa aşağı çekin veya yenileye dokunun.';

  @override
  String get caseStudyQuestion1 => 'Hastayı ve baş şikâyeti tanıtın.';

  @override
  String get caseStudyQuestion2 => 'İlgili tıbbi öyküyü anlatın.';

  @override
  String get caseStudyQuestion3 => 'Ekstraoral muayene bulgularını gösterin.';

  @override
  String get caseStudyQuestion4 => 'İntraoral muayene bulgularını gösterin.';

  @override
  String get caseStudyQuestion5 => 'Radyografik bulguları açıklayın.';

  @override
  String get caseStudyQuestion6 => 'Tanı ve sorun listesini özetleyin.';

  @override
  String get caseStudyQuestion7 => 'Görüşülen tedavi seçeneklerini anlatın.';

  @override
  String get caseStudyQuestion8 => 'Seçilen tedavi planını detaylandırın.';

  @override
  String get caseStudyQuestion9 => 'Acil postoperatif durumu gösterin.';

  @override
  String get caseStudyQuestion10 => 'Takip ve prognozu özetleyin.';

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
  String get exampleRealtimeMarketButton => 'Gerçek zamanlı piyasa demosu';

  @override
  String get realtimeMarketTitle => 'Gerçek zamanlı piyasa demosu';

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
  String get realtimeMarketStatsHigh24h => '24s yüksek';

  @override
  String get realtimeMarketStatsLow24h => '24s düşük';

  @override
  String get realtimeMarketStatsVolume => 'Hacim';

  @override
  String get realtimeMarketLoadError => 'Could not load market data.';

  @override
  String get realtimeMarketOrderBookColumnPrice => 'Fiyat';

  @override
  String get realtimeMarketOrderBookColumnAmount => 'Miktar';

  @override
  String get realtimeMarketTradesEmpty => 'Henüz işlem yok';

  @override
  String get realtimeMarketPullToRefreshHint => 'Yenilemek için aşağı çekin';

  @override
  String get realtimeMarketDisclaimer =>
      'Yalnızca arayüz demosu için simüle veri — gerçek borsa değil.';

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
  String get settingsAnalyticsConsentSectionTitle => 'Gizlilik';

  @override
  String get settingsAnalyticsConsentTitle => 'Ürün analitiği';

  @override
  String get settingsAnalyticsConsentExplanation =>
      'Açıkken uygulama yalnızca düşük kardinaliteli ürün olayları (mode, source, result, variant) gönderebilir. Jeton, mesaj içeriği ve kimlikler asla dahil edilmez. Varsayılan kapalıdır.';

  @override
  String get settingsAnalyticsUnavailable =>
      'Analitik onayı geçici olarak kullanılamıyor. Ürün analitikleri kapalı kalır.';

  @override
  String get productionReadinessPageTitle => 'Üretim hazırlığı';

  @override
  String get exampleProductionReadinessButton => 'Üretim hazırlığı';

  @override
  String get productionReadinessModeLabel => 'Çalışma modu';

  @override
  String get productionReadinessModeLive => 'Canlı Firebase';

  @override
  String get productionReadinessModeSimulated => 'Simüle';

  @override
  String get productionReadinessConsentLabel => 'Analitik onayı';

  @override
  String get productionReadinessConsentOn => 'Toplama açık';

  @override
  String get productionReadinessConsentOff => 'Toplama kapalı (varsayılan)';

  @override
  String get productionReadinessEventCountLabel => 'Yerel olay sayısı';

  @override
  String get productionReadinessReleaseFlagLabel => 'Sürüm bayrağı';

  @override
  String get productionReadinessReleaseFlagEnabled => 'Açık';

  @override
  String get productionReadinessReleaseFlagDisabled => 'Kapalı (kill-switch)';

  @override
  String get productionReadinessVariantLabel => 'Varyant';

  @override
  String get productionReadinessSourceLabel => 'Yapılandırma kaynağı';

  @override
  String get productionReadinessCrashlyticsLabel => 'Crashlytics';

  @override
  String get productionReadinessCrashlyticsActive =>
      'Kullanılabilir (Firebase başlatıldı)';

  @override
  String get productionReadinessCrashlyticsUnavailable =>
      'Kullanılamıyor (simüle / Firebase yok)';

  @override
  String get productionReadinessCrashlyticsEmitNonFatalButton =>
      'Test non-fatal gönder';

  @override
  String get productionReadinessCrashlyticsNonFatalStatusLabel =>
      'Test non-fatal durumu';

  @override
  String get productionReadinessCrashlyticsNonFatalIdle => 'Boşta';

  @override
  String get productionReadinessCrashlyticsNonFatalRecording => 'Kaydediliyor…';

  @override
  String get productionReadinessCrashlyticsNonFatalRecordedLocal =>
      'Yerel kaydedildi (simüle)';

  @override
  String get productionReadinessCrashlyticsNonFatalRecordedFirebase =>
      'Crashlytics\'e kaydedildi';

  @override
  String get productionReadinessCrashlyticsNonFatalFailed => 'Kayıt başarısız';

  @override
  String get productionReadinessFcmLabel => 'Anlık bildirimler (FCM)';

  @override
  String get productionReadinessFcmModeLabel => 'FCM modu';

  @override
  String get productionReadinessFcmModeLive => 'Canlı';

  @override
  String get productionReadinessFcmModeSimulated => 'Simüle';

  @override
  String get productionReadinessFcmPermissionLabel => 'İzin';

  @override
  String get productionReadinessFcmLastSource => 'Son kaynak';

  @override
  String get productionReadinessFcmHasTitle => 'Başlık var';

  @override
  String get productionReadinessFcmHasBody => 'Gövde var';

  @override
  String get productionReadinessFcmDataKeys => 'Veri anahtarları';

  @override
  String get productionReadinessFcmNoMessage => 'Henüz mesaj alınmadı';

  @override
  String get productionReadinessEmitSimulatedButton => 'Simüle bildirim gönder';

  @override
  String get productionReadinessFrameTimingLabel => 'Kare zamanlaması';

  @override
  String get productionReadinessFrameSampleCount => 'Örnekler';

  @override
  String get productionReadinessFrameP90 => 'P90';

  @override
  String get productionReadinessFrameP99 => 'P99';

  @override
  String get productionReadinessFrameMissed => '>16,7 ms kaçan';

  @override
  String get productionReadinessKillSwitchBanner =>
      'Sürüm kill-switch kapalı. Üretimde demo özellikleri kapalı olabilir.';

  @override
  String get productionReadinessSettingsLink => 'Ayarları aç';

  @override
  String get productionReadinessNativeShowcaseLink => 'Yerel platform vitrini';

  @override
  String get exampleSocialFeedDemoButton => 'Sosyal akış demosu';

  @override
  String get socialFeedDemoTitle => 'Sosyal akış demosu';

  @override
  String get socialFeedDemoEmpty => 'Henüz gönderi yok';

  @override
  String get socialFeedDemoOffline => 'Simüle çevrimdışı — önbellek yok';

  @override
  String get socialFeedDemoMalformed => 'Bozuk akış verisi';

  @override
  String get socialFeedDemoPageError => 'Daha fazla gönderi yüklenemedi';

  @override
  String get socialFeedDemoRetry => 'Yeniden dene';

  @override
  String get socialFeedDemoUnknownError => 'Bir şeyler ters gitti';

  @override
  String get socialFeedDemoLiked => 'Beğenildi';

  @override
  String get socialFeedDemoNotLiked => 'Beğenilmedi';

  @override
  String get socialFeedDemoComment => 'Yorum';

  @override
  String get socialFeedDemoSubmitComment => 'Yorum gönder';

  @override
  String get socialFeedDemoCommentsHeading => 'Yorumlar';

  @override
  String get socialFeedDemoNoComments => 'Henüz yorum yok';

  @override
  String get socialFeedDemoPending => 'Bekliyor';

  @override
  String get socialFeedDemoMutationRejected => 'İşlem reddedildi';

  @override
  String get socialFeedDemoSimulatedOffline => 'Simüle çevrimdışı';

  @override
  String get socialFeedDemoSimulatedOnline => 'Simüle çevrimiçi';

  @override
  String socialFeedDemoStaleCache(int minutes) {
    return 'Önbellek verisi ($minutes dk)';
  }

  @override
  String socialFeedDemoPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bekleyen işlem',
      one: '1 bekleyen işlem',
    );
    return '$_temp0';
  }

  @override
  String socialFeedDemoNeedsAttentionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dikkat gerektiriyor',
      one: '1 dikkat gerektiriyor',
    );
    return '$_temp0';
  }

  @override
  String get socialFeedDemoReconnecting => 'Gerçek zamanlı yeniden bağlanıyor…';

  @override
  String socialFeedDemoNewPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yeni gönderi',
      one: '1 yeni gönderi',
    );
    return '$_temp0';
  }

  @override
  String get socialFeedDemoScenarioTitle => 'Senaryo kontrolleri (simüle)';

  @override
  String get socialFeedDemoEmitNewPosts => '3 yeni gönderi yayınla';

  @override
  String get socialFeedDemoReset => 'Geçerli izleyici demosunu sıfırla';

  @override
  String get socialFeedDemoResetTitle => 'İzleyici demosu sıfırlansın mı?';

  @override
  String socialFeedDemoResetBody(String viewer) {
    return 'Yalnızca $viewer için önbellek ve kuyruğu temizler.';
  }

  @override
  String get socialFeedDemoCancel => 'İptal';

  @override
  String get socialFeedDemoConfirm => 'Sıfırla';

  @override
  String get exampleSecureMessagingDemoButton => 'Güvenli mesajlaşma demosu';

  @override
  String get secureMessagingDemoTitle => 'Güvenli mesajlaşma demosu';

  @override
  String get secureMessagingDemoSecurityWarning =>
      'Yalnızca demo: AES anahtarı süreç ömrüne bağlıdır. Yeniden başlatmadan sonra şifre çözülemez. Üretim mesajlaşma güvenliği değildir.';

  @override
  String get secureMessagingDemoUnavailable =>
      'Yerel çekirdek bu platformda kullanılamıyor';

  @override
  String secureMessagingDemoVersionLabel(String version) {
    return 'Çekirdek sürümü: $version';
  }

  @override
  String get secureMessagingDemoPlaintextLabel => 'Mesaj';

  @override
  String get secureMessagingDemoEncryptButton => 'Şifrele';

  @override
  String get secureMessagingDemoDecryptButton => 'Çöz';

  @override
  String get secureMessagingDemoResetButton => 'Sıfırla';

  @override
  String get secureMessagingDemoSuccessLabel => 'Tur eşleşti';

  @override
  String get secureMessagingDemoErrorInvalidInput =>
      'Boş olmayan bir mesaj girin';

  @override
  String get secureMessagingDemoErrorMalformed => 'Şifreli metin bozuk';

  @override
  String get secureMessagingDemoErrorAuthFailed => 'Kimlik doğrulama başarısız';

  @override
  String get secureMessagingDemoErrorUnsupportedVersion =>
      'Desteklenmeyen zarf sürümü';

  @override
  String get secureMessagingDemoErrorInternal => 'Yerel çekirdek hatası';

  @override
  String get secureMessagingDemoErrorMismatch =>
      'Kurtarılan düz metin eşleşmedi';

  @override
  String get exampleWeatherDemoButton => 'Hava Demo';

  @override
  String get exampleNotesDemoButton => 'Notlar Demo';

  @override
  String get weatherDemoTitle => 'Hava';

  @override
  String get weatherDemoCityLabel => 'Şehir';

  @override
  String get weatherDemoCityHint => 'örn. Berlin';

  @override
  String get weatherDemoSearchButton => 'Ara';

  @override
  String get weatherDemoIdleHint => 'Canlı hava için bir şehir arayın.';

  @override
  String get weatherDemoRetryButton => 'Yeniden dene';

  @override
  String weatherDemoWindLabel(String speed) {
    return 'Rüzgar: $speed km/s';
  }

  @override
  String get weatherDemoHourlyTitle => 'Sonraki saatler';

  @override
  String get weatherDemoAttribution => 'Hava verisi Open-Meteo.com';

  @override
  String get notesDemoTitle => 'Notlar';

  @override
  String get notesDemoEmpty => 'Henüz not yok.';

  @override
  String get notesDemoCreateButton => 'Not oluştur';

  @override
  String get notesDemoCreateTitle => 'Yeni not';

  @override
  String get notesDemoEditTitle => 'Notu düzenle';

  @override
  String get notesDemoTitleLabel => 'Başlık';

  @override
  String get notesDemoBodyLabel => 'İçerik';

  @override
  String get notesDemoCancelButton => 'İptal';

  @override
  String get notesDemoSaveButton => 'Kaydet';

  @override
  String get notesDemoNoBody => '(İçerik yok)';

  @override
  String get exampleAiDecisionDemoButton => 'AI Karar Çalışma Alanı';

  @override
  String get exampleOnlineTherapyDemoButton => 'Online Terapi Demosu';

  @override
  String get exampleStaffAppDemoButton => 'Personel Uygulama Demosu';

  @override
  String get openOnlineTherapyDemoTooltip => 'Online Terapi Demosunu aç';

  @override
  String get onlineTherapyDemoTitle => 'Online Terapi Demosu';

  @override
  String get onlineTherapyDemoChooseRole => 'Rol seç';

  @override
  String get onlineTherapyDemoClientFlow => 'Danışan akışı';

  @override
  String get onlineTherapyDemoTherapistFlow => 'Terapist akışı';

  @override
  String get onlineTherapyDemoAdminFlow => 'Yönetici akışı';

  @override
  String get aiDecisionDemoTitle => 'AI Karar Çalışma Alanı';

  @override
  String get exampleInterviewSpineSection => 'Buradan başlayın';

  @override
  String get exampleDepthDemosSection => 'Diğer demolar';

  @override
  String get exampleArchiveDemosSection => 'Arşiv';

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
