/// AppStrings holds all application text to support i18n
/// and avoid hardcoded strings as per @clean-code and @i18n-localization.
class AppStrings {
  AppStrings._();

  // App
  static const String appName = 'FitCoach';

  // Splash
  static const String splashTagline = 'Limitsiz Potensialınızı Kəşf Edin';
  static const String splashLoading = 'Məlumatlar yüklənir...';
  static const String splashSubtext = 'POWERED BY AI';

  // Onboarding
  static const String skip = 'Keç';
  static const String next = 'İrəli';
  static const String start = 'Başla';

  // Auth
  static const String loginTitle = 'Giriş / Qeydiyyat';
  static const String email = 'E-poçt';
  static const String password = 'Şifrə';
  static const String forgotPassword = 'Şifrəni unutmusunuz?';
  static const String login = 'Daxil ol';
  static const String register = 'Qeydiyyat';
  static const String noAccount = 'Hesabınız yoxdur?';
  static const String orContinueWith = 'və ya';

  // Auth — Phase 3 (Supabase)
  static const String registerTitle = 'Yeni Hesab Yarat';
  static const String fullName = 'Ad Soyad';
  static const String selectRole = 'Rolunuzu seçin';
  static const String athlete = 'İdmançı';
  static const String coach = 'Məşqçi';
  static const String registerButton = 'Qeydiyyatdan keç';
  static const String loginSuccess = 'Uğurla daxil oldunuz!';
  static const String loginError = 'Giriş uğursuz oldu. Məlumatları yoxlayın.';
  static const String registerSuccess = 'Hesab uğurla yaradıldı!';
  static const String logoutConfirm = 'Çıxmaq istəyirsiniz?';
  static const String fillAllFields = 'Bütün sahələri doldurun';

  // Dashboard Contexts
  static const String dashboard = 'Panel';
  static const String workouts = 'Məşqlər';
  static const String nutrition = 'Qidalanma';
  static const String profile = 'Profil';
  static const String marketplace = 'Market';
  static const String subscription = 'Abunəlik';

  // Coach Dashboard (Faz 2)
  static const String coachWelcome = 'Xoş gəldiniz';
  static const String activeAthletes = 'Aktiv İdmançılar';
  static const String monthlyIncome = 'Aylıq Gəlir';
  static const String incomeStats = 'Gəlir Statistikası';
  static const String weeklySchedule = 'Həftəlik Cədvəl';
  static const String myAthletes = 'İdmançılarım';
  static const String toolsPanel = 'Alətlər Paneli';
  static const String nutritionEditor = 'Qidalanma Redaktoru';
  static const String uploadVideo = 'Video Yüklə';
  static const String incomingQuestions = 'Gələn Suallar';
  static const String prices = 'Qiymətlər';

  // Nutrition (Faz 2)
  static const String nutritionPlan = 'Qidalanma Planı';
  static const String dailyCalorie = 'Gündəlik Kalori';
  static const String breakfast = 'Səhər yəməyi';
  static const String lunch = 'Nahar';
  static const String dinner = 'Şam yəməyi';
  static const String snacks = 'Qəlyanaltı';
  static const String proteins = 'Zülal';
  static const String carbs = 'Karbohidrat';
  static const String fats = 'Yağlar';

  // Marketplace (Faz 2)
  static const String searchProducts = 'Məhsul axtar...';
  static const String categories = 'Kateqoriyalar';
  static const String popularProducts = 'Populyar məhsullar';
  static const String supplements = 'Əlavələr';
  static const String equipment = 'Avadanlıq';
  static const String apparel = 'Geyim';
  static const String addToCart = 'Səbətə at';

  // Subscription (Faz 2)
  static const String choosePlan = 'Plan Seçin';
  static const String monthly = 'Aylıq';
  static const String yearly = 'İllik';
  static const String premiumAccess = 'Premium Giriş';
  static const String unlockAllFeatures = 'Bütün xüsusiyyətlərə giriş əldə et';
  static const String subscribeNow = 'İndi Abunə Ol';
  static const String cancelAnytime = 'İstənilən vaxt ləğv etmək olar';

  // Coaching & Videos (Faz 4)
  static const String manageAthletes = 'İdmançıları İdarə Et';
  static const String athleteEmail = 'İdmançı e-poçtu...';
  static const String athleteAdded = 'İdmançı uğurla əlavə edildi!';
  static const String noAthletesYet = 'Hələ heç bir idmançınız yoxdur';
  static const String unknownAthlete = 'Naməlum İdmançı';
  static const String activeStatus = 'Aktiv';
  static const String pendingStatus = 'Gözləmədə';
  static const String myVideos = 'Mənim Videolarım';
  static const String noVideosAssigned = 'Hələ heç bir video təyin edilməyib';
  static const String watched = 'Baxılıb';
  static const String assignVideo = 'Video Təyin Et';
  static const String selectAthlete = 'İdmançını seçin';
  static const String chooseAthlete = 'İdmançı seçin...';
  static const String gumletAssetId = 'Gumlet Video ID';
  static const String videoTitle = 'Video Başlığı';
  static const String videoTitleHint = 'Məs: Squat Texnikası';
  static const String videoDescription = 'Təsvir (İstəyə bağlı)';
  static const String videoDescriptionHint = 'Video haqqında qısa izah...';
  static const String assignVideoButton = 'Videonu Təyin Et';
  static const String videoAssigned = 'Video uğurla təyin edildi!';
}
