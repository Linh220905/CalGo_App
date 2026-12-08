import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('hr'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get tabAnalytics;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @analysisEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Analysis'**
  String get analysisEyebrow;

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressTitle;

  /// No description provided for @settingsEyebrow.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsEyebrow;

  /// No description provided for @profileHeading.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileHeading;

  /// No description provided for @accountSection.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountSection;

  /// No description provided for @preferencesSection.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferencesSection;

  /// No description provided for @trackingSection.
  ///
  /// In en, this message translates to:
  /// **'Goals & Tracking'**
  String get trackingSection;

  /// No description provided for @supportSection.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportSection;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @caloriesLeft.
  ///
  /// In en, this message translates to:
  /// **'Calories left'**
  String get caloriesLeft;

  /// No description provided for @proteinLeft.
  ///
  /// In en, this message translates to:
  /// **'Protein left'**
  String get proteinLeft;

  /// No description provided for @carbsLeft.
  ///
  /// In en, this message translates to:
  /// **'Carbs left'**
  String get carbsLeft;

  /// No description provided for @fatsLeft.
  ///
  /// In en, this message translates to:
  /// **'Fats left'**
  String get fatsLeft;

  /// No description provided for @recentlyUploaded.
  ///
  /// In en, this message translates to:
  /// **'Recently uploaded'**
  String get recentlyUploaded;

  /// No description provided for @noMealsUploaded.
  ///
  /// In en, this message translates to:
  /// **'No meals uploaded yet'**
  String get noMealsUploaded;

  /// No description provided for @tapToScanMeal.
  ///
  /// In en, this message translates to:
  /// **'Tap to scan your first meal with AI'**
  String get tapToScanMeal;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal Account'**
  String get profileTitle;

  /// No description provided for @personalInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInfoTitle;

  /// No description provided for @personalInfoName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get personalInfoName;

  /// No description provided for @personalInfoAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get personalInfoAge;

  /// No description provided for @personalInfoHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get personalInfoHeight;

  /// No description provided for @personalInfoCurrentWeight.
  ///
  /// In en, this message translates to:
  /// **'Current weight'**
  String get personalInfoCurrentWeight;

  /// No description provided for @personalInfoTargetWeight.
  ///
  /// In en, this message translates to:
  /// **'Target weight'**
  String get personalInfoTargetWeight;

  /// No description provided for @personalInfoGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get personalInfoGender;

  /// No description provided for @personalInfoNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get personalInfoNotSet;

  /// No description provided for @creditsLabel.
  ///
  /// In en, this message translates to:
  /// **'Scan credits'**
  String get creditsLabel;

  /// No description provided for @scannedCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Meals scanned'**
  String get scannedCountLabel;

  /// No description provided for @buyCredits.
  ///
  /// In en, this message translates to:
  /// **'Buy Credits'**
  String get buyCredits;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get statistics;

  /// No description provided for @calorieTarget.
  ///
  /// In en, this message translates to:
  /// **'Calorie Goal'**
  String get calorieTarget;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageDisplayName.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageDisplayName;

  /// No description provided for @userGuide.
  ///
  /// In en, this message translates to:
  /// **'User Guide'**
  String get userGuide;

  /// No description provided for @customerSupport.
  ///
  /// In en, this message translates to:
  /// **'Customer Support'**
  String get customerSupport;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logout;

  /// No description provided for @selectLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguageTitle;

  /// No description provided for @scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan Meal'**
  String get scanTitle;

  /// No description provided for @scanInstructionHeader.
  ///
  /// In en, this message translates to:
  /// **'Keep food within the frame'**
  String get scanInstructionHeader;

  /// No description provided for @scanInstructionSub.
  ///
  /// In en, this message translates to:
  /// **'Ensure proper lighting for accurate AI recognition'**
  String get scanInstructionSub;

  /// No description provided for @selectFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Select from Gallery'**
  String get selectFromGallery;

  /// No description provided for @outOfCreditsTitle.
  ///
  /// In en, this message translates to:
  /// **'Out of Scan Credits!'**
  String get outOfCreditsTitle;

  /// No description provided for @outOfCreditsMessage.
  ///
  /// In en, this message translates to:
  /// **'You have used all your scan credits. Top up to continue tracking nutrition!'**
  String get outOfCreditsMessage;

  /// No description provided for @buyMore.
  ///
  /// In en, this message translates to:
  /// **'Buy More'**
  String get buyMore;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @pricingTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade & Credits'**
  String get pricingTitle;

  /// No description provided for @pricingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose the best plan to unlock full AI capabilities'**
  String get pricingSubtitle;

  /// No description provided for @creditPacksTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan Credit Packages'**
  String get creditPacksTitle;

  /// No description provided for @noExpiryBadge.
  ///
  /// In en, this message translates to:
  /// **'No Expiry'**
  String get noExpiryBadge;

  /// No description provided for @popularBadge.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get popularBadge;

  /// No description provided for @subscriptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pro Subscriptions'**
  String get subscriptionsTitle;

  /// No description provided for @payButton.
  ///
  /// In en, this message translates to:
  /// **'Pay Now'**
  String get payButton;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @openOnline.
  ///
  /// In en, this message translates to:
  /// **'Open online'**
  String get openOnline;

  /// No description provided for @onlineGuide.
  ///
  /// In en, this message translates to:
  /// **'Online guide'**
  String get onlineGuide;

  /// No description provided for @deleteAccountSubscriptionWarning.
  ///
  /// In en, this message translates to:
  /// **'Deleting your CalGo account does not cancel a Google Play subscription. If you have Premium, cancel it separately in Google Play to avoid a renewal charge.'**
  String get deleteAccountSubscriptionWarning;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get restorePurchases;

  /// No description provided for @privacyPolicyContent.
  ///
  /// In en, this message translates to:
  /// **'CalGo Privacy Policy (updated 5 Aug 2026):\n\n1. Data we collect: account email, display name, Google sign-in identifier, onboarding nutrition information, meal photos, scan results, meal history, purchase metadata, app/device diagnostics and notification preferences.\n2. How permissions are used: camera and photo access are requested only when you choose to capture or select a meal photo; notifications are used only when enabled.\n3. How data is used: to provide AI nutrition analysis, sync your account, process Google Play purchases, prevent abuse, provide support and improve reliability. Photos may be processed by our hosting and AI service providers.\n4. Sharing and security: we do not sell your personal data or meal photos. Necessary providers such as hosting, AI processing, Google Sign-In and Google Play Billing may process limited data. We use HTTPS and access controls, but no system is completely secure.\n5. Retention and deletion: account data and meal history are deleted when you delete your account, except data that must be retained for fraud prevention, disputes or legal obligations. Backups may take a reasonable time to expire.\n6. Your rights: delete your account in Profile or visit https://calgo.tech/delete-account. For access, correction or questions, contact support@calgo.tech. Full policy: https://calgo.tech/privacy.'**
  String get privacyPolicyContent;

  /// No description provided for @termsOfServiceContent.
  ///
  /// In en, this message translates to:
  /// **'CalGo Terms of Service:\n\n1. Service and medical disclaimer: AI nutrition results are estimates for reference only and do not replace professional medical advice. CalGo is not a medical device.\n2. Payments: credit packs are one-time digital purchases. Premium weekly, monthly and annual plans are auto-renewing Google Play subscriptions unless cancelled before the next renewal. Manage or cancel at https://play.google.com/store/account/subscriptions.\n3. Refunds and deletion: Google Play handles Android billing and refunds. Deleting a CalGo account does not cancel a Google Play subscription.\n4. Content and intellectual property: you retain ownership of uploaded photos; CalGo receives a limited license to process them to provide and improve the service. CalGo owns its app, branding and software.\n5. Contact: support@calgo.tech. Full terms: https://calgo.tech/terms.'**
  String get termsOfServiceContent;

  /// No description provided for @deleteAccountConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to permanently delete your CalGo account and all calorie log data? This action cannot be undone.'**
  String get deleteAccountConfirmMessage;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal History'**
  String get historyTitle;

  /// No description provided for @historySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your nutrition journey'**
  String get historySubtitle;

  /// No description provided for @mealsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get mealsCountLabel;

  /// No description provided for @streakDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streakDaysLabel;

  /// No description provided for @kcalPerDay.
  ///
  /// In en, this message translates to:
  /// **'Kcal/day'**
  String get kcalPerDay;

  /// No description provided for @proteinPerDay.
  ///
  /// In en, this message translates to:
  /// **'Protein/day'**
  String get proteinPerDay;

  /// No description provided for @noMealsHistory.
  ///
  /// In en, this message translates to:
  /// **'No meals logged yet'**
  String get noMealsHistory;

  /// No description provided for @scanFirstMealPrompt.
  ///
  /// In en, this message translates to:
  /// **'Scan your first meal to start\nyour nutrition journey'**
  String get scanFirstMealPrompt;

  /// No description provided for @scanFirstMealButton.
  ///
  /// In en, this message translates to:
  /// **'Scan First Meal'**
  String get scanFirstMealButton;

  /// No description provided for @deleteMealConfirm.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this meal?'**
  String get deleteMealConfirm;

  /// No description provided for @cannotDeleteMeal.
  ///
  /// In en, this message translates to:
  /// **'Could not delete meal. Please try again.'**
  String get cannotDeleteMeal;

  /// No description provided for @photoGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Food Photos'**
  String get photoGalleryTitle;

  /// No description provided for @noPhotosYet.
  ///
  /// In en, this message translates to:
  /// **'No food scan photos yet'**
  String get noPhotosYet;

  /// No description provided for @takePhotosPrompt.
  ///
  /// In en, this message translates to:
  /// **'Snap photos of your meals to build your collection!'**
  String get takePhotosPrompt;

  /// No description provided for @scanFoodNow.
  ///
  /// In en, this message translates to:
  /// **'Scan Food Now'**
  String get scanFoodNow;

  /// No description provided for @welcomeTo.
  ///
  /// In en, this message translates to:
  /// **'Welcome to'**
  String get welcomeTo;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @snapPhotoAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Snap a photo. Let AI work.'**
  String get snapPhotoAiTitle;

  /// No description provided for @snapPhotoAiDesc.
  ///
  /// In en, this message translates to:
  /// **'AI automatically recognizes food and calculates calories in seconds.'**
  String get snapPhotoAiDesc;

  /// No description provided for @trackEasilyTitle.
  ///
  /// In en, this message translates to:
  /// **'Track with ease.'**
  String get trackEasilyTitle;

  /// No description provided for @trackEasilyDesc.
  ///
  /// In en, this message translates to:
  /// **'Track calories, protein, carbs, and fat every day.'**
  String get trackEasilyDesc;

  /// No description provided for @reachGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reach goals faster.'**
  String get reachGoalsTitle;

  /// No description provided for @reachGoalsDesc.
  ///
  /// In en, this message translates to:
  /// **'Get personalized targets and track fat loss progress.'**
  String get reachGoalsDesc;

  /// No description provided for @nextStepButton.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextStepButton;

  /// No description provided for @goalStepTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your goal?'**
  String get goalStepTitle;

  /// No description provided for @goalStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Helps CalGo build a plan that fits you'**
  String get goalStepSubtitle;

  /// No description provided for @goalLoseWeight.
  ///
  /// In en, this message translates to:
  /// **'Lose Weight'**
  String get goalLoseWeight;

  /// No description provided for @goalLoseWeightDesc.
  ///
  /// In en, this message translates to:
  /// **'Burn fat efficiently, tone body'**
  String get goalLoseWeightDesc;

  /// No description provided for @goalLoseWeightReason.
  ///
  /// In en, this message translates to:
  /// **'This helps us build a fat-loss plan that protects muscle and stays sustainable.'**
  String get goalLoseWeightReason;

  /// No description provided for @goalGainMuscle.
  ///
  /// In en, this message translates to:
  /// **'Gain Muscle'**
  String get goalGainMuscle;

  /// No description provided for @goalGainMuscleDesc.
  ///
  /// In en, this message translates to:
  /// **'Build muscle and increase strength'**
  String get goalGainMuscleDesc;

  /// No description provided for @goalGainMuscleReason.
  ///
  /// In en, this message translates to:
  /// **'This helps us build a muscle-gain plan around your training and protein needs.'**
  String get goalGainMuscleReason;

  /// No description provided for @goalMaintain.
  ///
  /// In en, this message translates to:
  /// **'Maintain Weight'**
  String get goalMaintain;

  /// No description provided for @goalMaintainDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep your balanced physique'**
  String get goalMaintainDesc;

  /// No description provided for @goalMaintainReason.
  ///
  /// In en, this message translates to:
  /// **'This helps us build a balanced plan that fits your life long term.'**
  String get goalMaintainReason;

  /// No description provided for @nameStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Your name is...'**
  String get nameStepTitle;

  /// No description provided for @nameStepHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get nameStepHint;

  /// No description provided for @demoStepTitle.
  ///
  /// In en, this message translates to:
  /// **'See CalGo in Action'**
  String get demoStepTitle;

  /// No description provided for @genderStepTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your gender?'**
  String get genderStepTitle;

  /// No description provided for @genderStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'For accurate calculations'**
  String get genderStepSubtitle;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @genderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get genderOther;

  /// No description provided for @ageStepTitle.
  ///
  /// In en, this message translates to:
  /// **'How old are you?'**
  String get ageStepTitle;

  /// No description provided for @heightStepTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your height?'**
  String get heightStepTitle;

  /// No description provided for @weightStepTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your current weight?'**
  String get weightStepTitle;

  /// No description provided for @targetWeightStepTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your target weight?'**
  String get targetWeightStepTitle;

  /// No description provided for @activityStepTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your activity level?'**
  String get activityStepTitle;

  /// No description provided for @dietStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you follow any specific diet?'**
  String get dietStepTitle;

  /// No description provided for @analysisTitle.
  ///
  /// In en, this message translates to:
  /// **'Analyzing your data...'**
  String get analysisTitle;

  /// No description provided for @accountStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account to Save Your Plan'**
  String get accountStepTitle;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @continueWithApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// No description provided for @heightStepDesc.
  ///
  /// In en, this message translates to:
  /// **'Helps calculate BMI and accurate calorie needs'**
  String get heightStepDesc;

  /// No description provided for @weightStepDesc.
  ///
  /// In en, this message translates to:
  /// **'Helps determine your personalized nutrition goals'**
  String get weightStepDesc;

  /// No description provided for @currentHeightHeader.
  ///
  /// In en, this message translates to:
  /// **'Current Height'**
  String get currentHeightHeader;

  /// No description provided for @currentWeightHeader.
  ///
  /// In en, this message translates to:
  /// **'Current Weight'**
  String get currentWeightHeader;

  /// No description provided for @bmiIndexTitle.
  ///
  /// In en, this message translates to:
  /// **'BMI Index'**
  String get bmiIndexTitle;

  /// No description provided for @bmiUnderweight.
  ///
  /// In en, this message translates to:
  /// **'Underweight'**
  String get bmiUnderweight;

  /// No description provided for @bmiNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get bmiNormal;

  /// No description provided for @bmiOverweight.
  ///
  /// In en, this message translates to:
  /// **'Overweight'**
  String get bmiOverweight;

  /// No description provided for @bmiObese.
  ///
  /// In en, this message translates to:
  /// **'Obese'**
  String get bmiObese;

  /// No description provided for @targetWeightDesc.
  ///
  /// In en, this message translates to:
  /// **'Helps set your personal nutritional targets'**
  String get targetWeightDesc;

  /// No description provided for @goalMaintainLabel.
  ///
  /// In en, this message translates to:
  /// **'Maintain physique'**
  String get goalMaintainLabel;

  /// No description provided for @goalLoseLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight loss'**
  String get goalLoseLabel;

  /// No description provided for @goalGainLabel.
  ///
  /// In en, this message translates to:
  /// **'Muscle gain'**
  String get goalGainLabel;

  /// No description provided for @goalMaintainHint.
  ///
  /// In en, this message translates to:
  /// **'Target equals your current weight'**
  String get goalMaintainHint;

  /// Localized UI text: goalLoseDiffText
  ///
  /// In en, this message translates to:
  /// **'Target: Lose {kg} kg'**
  String goalLoseDiffText(String kg);

  /// Localized UI text: goalGainDiffText
  ///
  /// In en, this message translates to:
  /// **'Target: Gain {kg} kg'**
  String goalGainDiffText(String kg);

  /// No description provided for @paceStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Pace per week?'**
  String get paceStepTitle;

  /// No description provided for @paceStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a comfortable rate for your lifestyle'**
  String get paceStepSubtitle;

  /// No description provided for @activityStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Affects your daily calorie expenditure'**
  String get activityStepSubtitle;

  /// No description provided for @dietStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'CalGo recommends meals best suited for your body and goals.'**
  String get dietStepSubtitle;

  /// No description provided for @socialProofTitle.
  ///
  /// In en, this message translates to:
  /// **'What the community says about CalGo'**
  String get socialProofTitle;

  /// No description provided for @socialProofSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Authentic reviews from real members'**
  String get socialProofSubtitle;

  /// No description provided for @ratingTag.
  ///
  /// In en, this message translates to:
  /// **'5★ Rating'**
  String get ratingTag;

  /// No description provided for @referralStepTitle.
  ///
  /// In en, this message translates to:
  /// **'How did you hear about CalGo?'**
  String get referralStepTitle;

  /// No description provided for @referralStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Helps us understand your journey'**
  String get referralStepSubtitle;

  /// No description provided for @referralFriend.
  ///
  /// In en, this message translates to:
  /// **'Friend recommendation'**
  String get referralFriend;

  /// No description provided for @sportsStepTitle.
  ///
  /// In en, this message translates to:
  /// **'What sports do you play?'**
  String get sportsStepTitle;

  /// No description provided for @sportsStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select activities you do regularly'**
  String get sportsStepSubtitle;

  /// No description provided for @accountStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Secure information & sync personal progress'**
  String get accountStepSubtitle;

  /// No description provided for @dataPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Your data is strictly encrypted & confidential'**
  String get dataPrivacyNote;

  /// Localized UI text: analysisHello
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String analysisHello(String name);

  /// No description provided for @analysisPlanReady.
  ///
  /// In en, this message translates to:
  /// **'Your plan is ready'**
  String get analysisPlanReady;

  /// No description provided for @dailyCalorieTargetTitle.
  ///
  /// In en, this message translates to:
  /// **'DAILY CALORIE TARGET'**
  String get dailyCalorieTargetTitle;

  /// No description provided for @kcalPerDayUnit.
  ///
  /// In en, this message translates to:
  /// **'kcal / day'**
  String get kcalPerDayUnit;

  /// No description provided for @workoutLabel.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get workoutLabel;

  /// Localized UI text: workoutDaysText
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String workoutDaysText(String days);

  /// No description provided for @perWeekText.
  ///
  /// In en, this message translates to:
  /// **'per week'**
  String get perWeekText;

  /// No description provided for @yourJourneyTitle.
  ///
  /// In en, this message translates to:
  /// **'YOUR JOURNEY'**
  String get yourJourneyTitle;

  /// No description provided for @journeyCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get journeyCurrent;

  /// No description provided for @journeyTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get journeyTarget;

  /// No description provided for @journeyTimeframe.
  ///
  /// In en, this message translates to:
  /// **'Timeframe'**
  String get journeyTimeframe;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'{weeks} weeks'**
  String weeksUnit(int weeks);

  /// Localized UI text: completedPercent
  ///
  /// In en, this message translates to:
  /// **'{p}% completed'**
  String completedPercent(int p);

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to CalGo'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to sync your nutrition data'**
  String get loginSubtitle;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alreadyHaveAccount;

  /// No description provided for @loginAction.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get loginAction;

  /// No description provided for @loginGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get loginGoogle;

  /// No description provided for @loginApple.
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get loginApple;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed: {error}'**
  String loginFailed(String error);

  /// No description provided for @appleComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in is coming soon!'**
  String get appleComingSoon;

  /// No description provided for @loginRequired.
  ///
  /// In en, this message translates to:
  /// **'Please sign in with Google to protect and sync your data.'**
  String get loginRequired;

  /// No description provided for @loginRequiredButton.
  ///
  /// In en, this message translates to:
  /// **'Sign-in is required to sync data'**
  String get loginRequiredButton;

  /// No description provided for @progressLabel.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressLabel;

  /// No description provided for @dataLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load data'**
  String get dataLoadFailed;

  /// No description provided for @deleteMealQuestion.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this meal?'**
  String get deleteMealQuestion;

  /// No description provided for @deleteMealFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the meal. Please try again.'**
  String get deleteMealFailed;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @mealTypeBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mealTypeBreakfast;

  /// No description provided for @mealTypeLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mealTypeLunch;

  /// No description provided for @mealTypeDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mealTypeDinner;

  /// No description provided for @mealTypeSnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get mealTypeSnack;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @aiCoachAlmostGoal.
  ///
  /// In en, this message translates to:
  /// **'Almost hit your goal! Keep going!'**
  String get aiCoachAlmostGoal;

  /// No description provided for @aiCoachPlentyCalories.
  ///
  /// In en, this message translates to:
  /// **'Plenty of calories left today. Eat well!'**
  String get aiCoachPlentyCalories;

  /// No description provided for @aiCoachMomentum.
  ///
  /// In en, this message translates to:
  /// **'Keep up the good momentum!'**
  String get aiCoachMomentum;

  /// No description provided for @mascotGoalTipWater.
  ///
  /// In en, this message translates to:
  /// **'Drink a sip of water to stay refreshed!'**
  String get mascotGoalTipWater;

  /// No description provided for @mascotGoalTipSlow.
  ///
  /// In en, this message translates to:
  /// **'Eating slowly and listening to your body is awesome.'**
  String get mascotGoalTipSlow;

  /// No description provided for @mascotGoalTipGreat.
  ///
  /// In en, this message translates to:
  /// **'You did great today ✨'**
  String get mascotGoalTipGreat;

  /// No description provided for @mascotGoalReached.
  ///
  /// In en, this message translates to:
  /// **'Calorie goal reached for today! Keeping this pace is top tier ✨'**
  String get mascotGoalReached;

  /// No description provided for @mascotGuidanceIntro.
  ///
  /// In en, this message translates to:
  /// **'I picked some nice meals for you today. Tap to check them out!'**
  String get mascotGuidanceIntro;

  /// No description provided for @mascotGuidanceOpen.
  ///
  /// In en, this message translates to:
  /// **'The recommended dishes are still in the suggestion screen!'**
  String get mascotGuidanceOpen;

  /// No description provided for @mascotGuidanceTipWater.
  ///
  /// In en, this message translates to:
  /// **'Did you drink enough water? Have a sip to refresh!'**
  String get mascotGuidanceTipWater;

  /// No description provided for @mascotGuidanceTipSlow.
  ///
  /// In en, this message translates to:
  /// **'Eat slowly, you will feel full longer!'**
  String get mascotGuidanceTipSlow;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'You are {calories} kcal over. I picked light meals for you!'**
  String mascotGuidanceOverTarget(int calories);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'You need {calories} kcal more to hit your goal. Check out my picks!'**
  String mascotGuidanceRemaining(int calories);

  /// No description provided for @mascotTipHydration.
  ///
  /// In en, this message translates to:
  /// **'Hydrated yet? Take a sip of water to stay sharp ✨'**
  String get mascotTipHydration;

  /// No description provided for @mascotTipChew.
  ///
  /// In en, this message translates to:
  /// **'Chew slowly, it helps digestion and keeps you full'**
  String get mascotTipChew;

  /// No description provided for @mascotTipConsistency.
  ///
  /// In en, this message translates to:
  /// **'Consistency every day builds a great physique'**
  String get mascotTipConsistency;

  /// No description provided for @mascotNoMeals.
  ///
  /// In en, this message translates to:
  /// **'Haven\'t logged anything yet? Snap a food photo to show me!'**
  String get mascotNoMeals;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Over your target by about {calories} kcal today. No worries, go light and high protein for your next meal!'**
  String mascotOverTarget(int calories);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Still missing {calories} kcal today. Go grab something delicious!'**
  String mascotMissingCalories(int calories);

  /// No description provided for @mascotOnTrack.
  ///
  /// In en, this message translates to:
  /// **'Flawless discipline! Calories hit right on point!'**
  String get mascotOnTrack;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No meals} =1 {1 meal} other {{count} meals}}'**
  String mealCount(int count);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0 {No ingredients} =1 {1 ingredient} other {{count} ingredients}}'**
  String ingredientCount(int count);

  /// Localized UI text for ingredients without a nutrition match
  ///
  /// In en, this message translates to:
  /// **'Nutrition data was not found for: {ingredients}. Please add them manually.'**
  String unmatchedIngredientsNote(String ingredients);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 dish} other {{count} dishes}}'**
  String dishCount(int count);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Month {month}'**
  String monthFallback(int month);

  /// No description provided for @scanProcessingRecognizing.
  ///
  /// In en, this message translates to:
  /// **'Recognizing your meal...'**
  String get scanProcessingRecognizing;

  /// No description provided for @scanProcessingRecognized.
  ///
  /// In en, this message translates to:
  /// **'Meal recognized'**
  String get scanProcessingRecognized;

  /// No description provided for @scanProcessingIngredients.
  ///
  /// In en, this message translates to:
  /// **'Analyzing ingredients...'**
  String get scanProcessingIngredients;

  /// No description provided for @scanProcessingNutrition.
  ///
  /// In en, this message translates to:
  /// **'Identifying nutrition facts...'**
  String get scanProcessingNutrition;

  /// No description provided for @scanProcessingCalories.
  ///
  /// In en, this message translates to:
  /// **'Calculating calories...'**
  String get scanProcessingCalories;

  /// No description provided for @scanProcessingPortion.
  ///
  /// In en, this message translates to:
  /// **'Estimating portion size...'**
  String get scanProcessingPortion;

  /// No description provided for @scanProcessingSummary.
  ///
  /// In en, this message translates to:
  /// **'AI is compiling your result...'**
  String get scanProcessingSummary;

  /// No description provided for @scanProcessingReport.
  ///
  /// In en, this message translates to:
  /// **'Preparing report...'**
  String get scanProcessingReport;

  /// No description provided for @cameraPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera permission was denied. Open Settings and allow camera access for CalGo!'**
  String get cameraPermissionDenied;

  /// No description provided for @cameraPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'CalGo needs camera permission to scan meals.'**
  String get cameraPermissionRequired;

  /// No description provided for @noCamera.
  ///
  /// In en, this message translates to:
  /// **'No camera found'**
  String get noCamera;

  /// No description provided for @cameraStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start the camera. Close this screen and try again!'**
  String get cameraStartFailed;

  /// No description provided for @scanInProgress.
  ///
  /// In en, this message translates to:
  /// **'Another meal is being analyzed. Please wait a moment!'**
  String get scanInProgress;

  /// No description provided for @notLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'You are not signed in. Sign in with Google to use this feature!'**
  String get notLoggedIn;

  /// No description provided for @cameraPermissionMissing.
  ///
  /// In en, this message translates to:
  /// **'Camera permission is not enabled. Allow camera access for CalGo in phone Settings!'**
  String get cameraPermissionMissing;

  /// No description provided for @networkTimeout.
  ///
  /// In en, this message translates to:
  /// **'The network is slow or timed out. Check your connection and try again!'**
  String get networkTimeout;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Could not analyze the photo ({error}). Please try again!'**
  String scanFailed(String error);

  /// No description provided for @scanAgain.
  ///
  /// In en, this message translates to:
  /// **'Scan again'**
  String get scanAgain;

  /// No description provided for @nutritionTitle.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get nutritionTitle;

  /// No description provided for @guidanceRecoverySubtitle.
  ///
  /// In en, this message translates to:
  /// **'A gentle adjustment'**
  String get guidanceRecoverySubtitle;

  /// No description provided for @guidanceLoggedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Based on your latest meal'**
  String get guidanceLoggedSubtitle;

  /// No description provided for @guidanceRefreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'New suggestions'**
  String get guidanceRefreshTooltip;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'{calories} kcal remaining'**
  String guidanceCaloriesRemaining(int calories);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'{grams}g protein needed'**
  String guidanceProteinRemaining(int grams);

  /// No description provided for @guidanceAlternativesTitle.
  ///
  /// In en, this message translates to:
  /// **'Or choose one of these meals'**
  String get guidanceAlternativesTitle;

  /// No description provided for @guidanceOtherMeal.
  ///
  /// In en, this message translates to:
  /// **'I plan to eat something else'**
  String get guidanceOtherMeal;

  /// No description provided for @guidanceSeeMore.
  ///
  /// In en, this message translates to:
  /// **'See more'**
  String get guidanceSeeMore;

  /// No description provided for @guidanceDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Suggestions are for reference only. Scan the actual meal to log it accurately.'**
  String get guidanceDisclaimer;

  /// No description provided for @guidanceFamiliarTag.
  ///
  /// In en, this message translates to:
  /// **'FAMILIAR'**
  String get guidanceFamiliarTag;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'{calories} kcal'**
  String guidanceDishCalories(int calories);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'P {grams}g'**
  String guidanceDishProtein(int grams);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'C {grams}g'**
  String guidanceDishCarbs(int grams);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String guidancePrepTime(int minutes);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'~{price}k'**
  String guidancePrice(String price);

  /// No description provided for @guidanceFitGreat.
  ///
  /// In en, this message translates to:
  /// **'Great fit'**
  String get guidanceFitGreat;

  /// No description provided for @guidanceFitAdjust.
  ///
  /// In en, this message translates to:
  /// **'Needs adjustment'**
  String get guidanceFitAdjust;

  /// No description provided for @guidanceFitGood.
  ///
  /// In en, this message translates to:
  /// **'Good fit'**
  String get guidanceFitGood;

  /// No description provided for @guidanceAppleTitle.
  ///
  /// In en, this message translates to:
  /// **'Let Tao calculate with you'**
  String get guidanceAppleTitle;

  /// No description provided for @guidanceFirstScanAction.
  ///
  /// In en, this message translates to:
  /// **'Scan your first meal'**
  String get guidanceFirstScanAction;

  /// No description provided for @guidanceAppleSuggestionTitle.
  ///
  /// In en, this message translates to:
  /// **'Tao\'s suggestions'**
  String get guidanceAppleSuggestionTitle;

  /// No description provided for @guidanceNextMealAction.
  ///
  /// In en, this message translates to:
  /// **'Scan your next meal'**
  String get guidanceNextMealAction;

  /// No description provided for @guidanceGoalReachedTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s goal is complete!'**
  String get guidanceGoalReachedTitle;

  /// No description provided for @guidanceScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'What should you eat?'**
  String get guidanceScreenTitle;

  /// No description provided for @guidanceUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'No suggestions yet'**
  String get guidanceUnavailableTitle;

  /// No description provided for @guidanceUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Try again after scanning a meal.'**
  String get guidanceUnavailableMessage;

  /// No description provided for @guidanceScanMeal.
  ///
  /// In en, this message translates to:
  /// **'Scan a meal'**
  String get guidanceScanMeal;

  /// No description provided for @guidanceConsiderMeals.
  ///
  /// In en, this message translates to:
  /// **'Meals to consider'**
  String get guidanceConsiderMeals;

  /// No description provided for @guidanceScanForAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Scan to log accurately'**
  String get guidanceScanForAccuracy;

  /// No description provided for @guidanceSwapWith.
  ///
  /// In en, this message translates to:
  /// **'Or switch it up with'**
  String get guidanceSwapWith;

  /// No description provided for @guidanceChangeSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Change suggestion'**
  String get guidanceChangeSuggestion;

  /// No description provided for @guidancePremiumSwapTitle.
  ///
  /// In en, this message translates to:
  /// **'Changing suggestions is a Premium feature'**
  String get guidancePremiumSwapTitle;

  /// No description provided for @guidancePremiumSwapMessage.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium to change meal suggestions without limits based on your goals.'**
  String get guidancePremiumSwapMessage;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @upgradePremium.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get upgradePremium;

  /// No description provided for @guidanceTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal suggestions for today'**
  String get guidanceTodayTitle;

  /// No description provided for @guidanceTodaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a meal that fits your macros, then scan the real meal before logging it.'**
  String get guidanceTodaySubtitle;

  /// No description provided for @guidanceScanRealMeal.
  ///
  /// In en, this message translates to:
  /// **'Scan the real meal'**
  String get guidanceScanRealMeal;

  /// No description provided for @guidanceNextMealGoal.
  ///
  /// In en, this message translates to:
  /// **'GOAL FOR YOUR NEXT MEAL'**
  String get guidanceNextMealGoal;

  /// No description provided for @remainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remainingLabel;

  /// No description provided for @proteinNeededLabel.
  ///
  /// In en, this message translates to:
  /// **'Protein needed'**
  String get proteinNeededLabel;

  /// No description provided for @familiarMacroLabel.
  ///
  /// In en, this message translates to:
  /// **'FAMILIAR · MACRO FIT'**
  String get familiarMacroLabel;

  /// No description provided for @numberOneChoice.
  ///
  /// In en, this message translates to:
  /// **'CHOICE NUMBER 1'**
  String get numberOneChoice;

  /// No description provided for @energyLabel.
  ///
  /// In en, this message translates to:
  /// **'ENERGY'**
  String get energyLabel;

  /// No description provided for @familiarLabel.
  ///
  /// In en, this message translates to:
  /// **'FAMILIAR'**
  String get familiarLabel;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Tip: {adjustment}'**
  String dishTip(String adjustment);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'{calories} kcal · {protein}g protein'**
  String dishMacroSummary(int calories, String protein);

  /// No description provided for @fitGoalGreat.
  ///
  /// In en, this message translates to:
  /// **'Great for your goal'**
  String get fitGoalGreat;

  /// No description provided for @fitGoalAdjust.
  ///
  /// In en, this message translates to:
  /// **'Should be adjusted'**
  String get fitGoalAdjust;

  /// No description provided for @fitGoalGood.
  ///
  /// In en, this message translates to:
  /// **'Fits your goal'**
  String get fitGoalGood;

  /// No description provided for @goalSpecificGainTitle.
  ///
  /// In en, this message translates to:
  /// **'How often do you train each week?'**
  String get goalSpecificGainTitle;

  /// No description provided for @goalSpecificGainNone.
  ///
  /// In en, this message translates to:
  /// **'I do not train yet'**
  String get goalSpecificGainNone;

  /// No description provided for @goalSpecificGain12.
  ///
  /// In en, this message translates to:
  /// **'1–2 sessions'**
  String get goalSpecificGain12;

  /// No description provided for @goalSpecificGain34.
  ///
  /// In en, this message translates to:
  /// **'3–4 sessions'**
  String get goalSpecificGain34;

  /// No description provided for @goalSpecificGain5.
  ///
  /// In en, this message translates to:
  /// **'5+ sessions'**
  String get goalSpecificGain5;

  /// No description provided for @goalSpecificMaintainTitle.
  ///
  /// In en, this message translates to:
  /// **'What matters most for maintaining your shape?'**
  String get goalSpecificMaintainTitle;

  /// No description provided for @goalSpecificStable.
  ///
  /// In en, this message translates to:
  /// **'Keep my weight stable'**
  String get goalSpecificStable;

  /// No description provided for @goalSpecificBalanced.
  ///
  /// In en, this message translates to:
  /// **'Eat more balanced meals'**
  String get goalSpecificBalanced;

  /// No description provided for @goalSpecificHabits.
  ///
  /// In en, this message translates to:
  /// **'Build long-term habits'**
  String get goalSpecificHabits;

  /// No description provided for @goalSpecificWeekends.
  ///
  /// In en, this message translates to:
  /// **'Stay on track on weekends'**
  String get goalSpecificWeekends;

  /// No description provided for @goalSpecificLoseTitle.
  ///
  /// In en, this message translates to:
  /// **'What makes fat loss hardest for you?'**
  String get goalSpecificLoseTitle;

  /// No description provided for @goalSpecificHunger.
  ///
  /// In en, this message translates to:
  /// **'I get hungry often'**
  String get goalSpecificHunger;

  /// No description provided for @goalSpecificPortions.
  ///
  /// In en, this message translates to:
  /// **'Portion control'**
  String get goalSpecificPortions;

  /// No description provided for @goalSpecificChoices.
  ///
  /// In en, this message translates to:
  /// **'I do not know what to eat'**
  String get goalSpecificChoices;

  /// No description provided for @goalSpecificLogging.
  ///
  /// In en, this message translates to:
  /// **'Logging feels difficult'**
  String get goalSpecificLogging;

  /// No description provided for @goalSpecificOvereat.
  ///
  /// In en, this message translates to:
  /// **'I overeat at night'**
  String get goalSpecificOvereat;

  /// No description provided for @goalSpecificWeekendsHard.
  ///
  /// In en, this message translates to:
  /// **'Weekends are difficult'**
  String get goalSpecificWeekendsHard;

  /// No description provided for @avoidFoodsTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you have allergies to any foods or ingredients?'**
  String get avoidFoodsTitle;

  /// No description provided for @foodSeafood.
  ///
  /// In en, this message translates to:
  /// **'Seafood'**
  String get foodSeafood;

  /// No description provided for @foodRedMeat.
  ///
  /// In en, this message translates to:
  /// **'Red meat'**
  String get foodRedMeat;

  /// No description provided for @foodEggs.
  ///
  /// In en, this message translates to:
  /// **'Eggs'**
  String get foodEggs;

  /// No description provided for @foodDairy.
  ///
  /// In en, this message translates to:
  /// **'Milk & cheese'**
  String get foodDairy;

  /// No description provided for @foodFried.
  ///
  /// In en, this message translates to:
  /// **'Fried food'**
  String get foodFried;

  /// No description provided for @foodSpicy.
  ///
  /// In en, this message translates to:
  /// **'Spicy food'**
  String get foodSpicy;

  /// No description provided for @challengeTitle.
  ///
  /// In en, this message translates to:
  /// **'What is the hardest part for you?'**
  String get challengeTitle;

  /// No description provided for @challengeCalories.
  ///
  /// In en, this message translates to:
  /// **'I do not know the calories in my food'**
  String get challengeCalories;

  /// No description provided for @challengeSweets.
  ///
  /// In en, this message translates to:
  /// **'Resisting sweets'**
  String get challengeSweets;

  /// No description provided for @challengePortions.
  ///
  /// In en, this message translates to:
  /// **'Portion control'**
  String get challengePortions;

  /// No description provided for @challengeBetweenMeals.
  ///
  /// In en, this message translates to:
  /// **'Getting hungry between meals'**
  String get challengeBetweenMeals;

  /// No description provided for @challengeCookingTime.
  ///
  /// In en, this message translates to:
  /// **'Not having time to cook'**
  String get challengeCookingTime;

  /// No description provided for @challengeMotivation.
  ///
  /// In en, this message translates to:
  /// **'Staying motivated'**
  String get challengeMotivation;

  /// No description provided for @budgetTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your budget for one meal?'**
  String get budgetTitle;

  /// No description provided for @budgetNote.
  ///
  /// In en, this message translates to:
  /// **'CalGo asks so it can suggest meals that fit your goals and budget.'**
  String get budgetNote;

  /// No description provided for @budgetLow.
  ///
  /// In en, this message translates to:
  /// **'Under \$5'**
  String get budgetLow;

  /// No description provided for @budgetLowNote.
  ///
  /// In en, this message translates to:
  /// **'Simple, budget-friendly meals'**
  String get budgetLowNote;

  /// No description provided for @budgetMid.
  ///
  /// In en, this message translates to:
  /// **'\$5 – \$12'**
  String get budgetMid;

  /// No description provided for @budgetMidNote.
  ///
  /// In en, this message translates to:
  /// **'Typical budget for a meal'**
  String get budgetMidNote;

  /// No description provided for @budgetHigh.
  ///
  /// In en, this message translates to:
  /// **'\$12 – \$25'**
  String get budgetHigh;

  /// No description provided for @budgetHighNote.
  ///
  /// In en, this message translates to:
  /// **'More room for quality'**
  String get budgetHighNote;

  /// No description provided for @budgetAny.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get budgetAny;

  /// No description provided for @budgetAnyNote.
  ///
  /// In en, this message translates to:
  /// **'Prioritize nutrition goals'**
  String get budgetAnyNote;

  /// No description provided for @prepTitle.
  ///
  /// In en, this message translates to:
  /// **'How much time do you have to prepare one meal?'**
  String get prepTitle;

  /// No description provided for @prepNote.
  ///
  /// In en, this message translates to:
  /// **'CalGo asks so it can suggest meals that fit your schedule.'**
  String get prepNote;

  /// No description provided for @prepShort.
  ///
  /// In en, this message translates to:
  /// **'Under 10 minutes'**
  String get prepShort;

  /// No description provided for @prepShortNote.
  ///
  /// In en, this message translates to:
  /// **'Quick and convenient when busy'**
  String get prepShortNote;

  /// No description provided for @prepMedium.
  ///
  /// In en, this message translates to:
  /// **'10–20 minutes'**
  String get prepMedium;

  /// No description provided for @prepMediumNote.
  ///
  /// In en, this message translates to:
  /// **'Enough for a simple meal'**
  String get prepMediumNote;

  /// No description provided for @prepLong.
  ///
  /// In en, this message translates to:
  /// **'Over 20 minutes'**
  String get prepLong;

  /// No description provided for @prepLongNote.
  ///
  /// In en, this message translates to:
  /// **'More time to prepare carefully'**
  String get prepLongNote;

  /// No description provided for @prepAny.
  ///
  /// In en, this message translates to:
  /// **'No preference'**
  String get prepAny;

  /// No description provided for @prepAnyNote.
  ///
  /// In en, this message translates to:
  /// **'As long as it fits my goals'**
  String get prepAnyNote;

  /// No description provided for @nutritionPriorityTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you prioritize in a meal?'**
  String get nutritionPriorityTitle;

  /// No description provided for @nutritionPriorityNote.
  ///
  /// In en, this message translates to:
  /// **'CalGo asks so it does not give you generic suggestions.'**
  String get nutritionPriorityNote;

  /// No description provided for @priorityProtein.
  ///
  /// In en, this message translates to:
  /// **'High protein'**
  String get priorityProtein;

  /// No description provided for @priorityProteinNote.
  ///
  /// In en, this message translates to:
  /// **'Supports fullness and muscle recovery'**
  String get priorityProteinNote;

  /// No description provided for @priorityLight.
  ///
  /// In en, this message translates to:
  /// **'Light calories'**
  String get priorityLight;

  /// No description provided for @priorityLightNote.
  ///
  /// In en, this message translates to:
  /// **'Easy to balance throughout the day'**
  String get priorityLightNote;

  /// No description provided for @priorityBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get priorityBalanced;

  /// No description provided for @priorityBalancedNote.
  ///
  /// In en, this message translates to:
  /// **'A sensible mix of calories and macros'**
  String get priorityBalancedNote;

  /// No description provided for @priorityFilling.
  ///
  /// In en, this message translates to:
  /// **'Keep me full'**
  String get priorityFilling;

  /// No description provided for @priorityFillingNote.
  ///
  /// In en, this message translates to:
  /// **'Prioritize protein and enough carbs'**
  String get priorityFillingNote;

  /// No description provided for @habitTitle.
  ///
  /// In en, this message translates to:
  /// **'What are your eating habits?'**
  String get habitTitle;

  /// No description provided for @habitNote.
  ///
  /// In en, this message translates to:
  /// **'CalGo asks so it can suggest meals that fit your lifestyle.'**
  String get habitNote;

  /// No description provided for @habitRegular.
  ///
  /// In en, this message translates to:
  /// **'I eat regular, balanced meals'**
  String get habitRegular;

  /// No description provided for @habitSnacking.
  ///
  /// In en, this message translates to:
  /// **'I snack often'**
  String get habitSnacking;

  /// No description provided for @habitSkipBreakfast.
  ///
  /// In en, this message translates to:
  /// **'I often skip breakfast'**
  String get habitSkipBreakfast;

  /// No description provided for @habitLateNight.
  ///
  /// In en, this message translates to:
  /// **'I eat late at night'**
  String get habitLateNight;

  /// No description provided for @habitEatingOut.
  ///
  /// In en, this message translates to:
  /// **'I eat out often'**
  String get habitEatingOut;

  /// No description provided for @habitCook.
  ///
  /// In en, this message translates to:
  /// **'I cook at home'**
  String get habitCook;

  /// No description provided for @motivationTitle.
  ///
  /// In en, this message translates to:
  /// **'What makes you want to change?'**
  String get motivationTitle;

  /// No description provided for @motivationHealth.
  ///
  /// In en, this message translates to:
  /// **'Better health'**
  String get motivationHealth;

  /// No description provided for @motivationMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get motivationMuscle;

  /// No description provided for @motivationClothes.
  ///
  /// In en, this message translates to:
  /// **'Look better in clothes'**
  String get motivationClothes;

  /// No description provided for @motivationWeight.
  ///
  /// In en, this message translates to:
  /// **'Lose weight'**
  String get motivationWeight;

  /// No description provided for @motivationEnergy.
  ///
  /// In en, this message translates to:
  /// **'Feel healthy and energized'**
  String get motivationEnergy;

  /// No description provided for @motivationOther.
  ///
  /// In en, this message translates to:
  /// **'Other reason'**
  String get motivationOther;

  /// No description provided for @painTitle.
  ///
  /// In en, this message translates to:
  /// **'Have you ever...'**
  String get painTitle;

  /// No description provided for @painNote.
  ///
  /// In en, this message translates to:
  /// **'Choose the things you have experienced'**
  String get painNote;

  /// No description provided for @painEatLess.
  ///
  /// In en, this message translates to:
  /// **'Eat very little but still not lose weight'**
  String get painEatLess;

  /// No description provided for @painCardio.
  ///
  /// In en, this message translates to:
  /// **'Do lots of cardio'**
  String get painCardio;

  /// No description provided for @painGiveUp.
  ///
  /// In en, this message translates to:
  /// **'Give up after a few days'**
  String get painGiveUp;

  /// No description provided for @painUnknownCalories.
  ///
  /// In en, this message translates to:
  /// **'Not know how many calories I eat'**
  String get painUnknownCalories;

  /// No description provided for @painHungry.
  ///
  /// In en, this message translates to:
  /// **'Get hungry halfway through'**
  String get painHungry;

  /// No description provided for @painStressEating.
  ///
  /// In en, this message translates to:
  /// **'Stress eating'**
  String get painStressEating;

  /// No description provided for @emotionalTitle.
  ///
  /// In en, this message translates to:
  /// **'If you continue eating as you do now...'**
  String get emotionalTitle;

  /// No description provided for @emotionalCurrent.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get emotionalCurrent;

  /// No description provided for @emotionalAfterSixMonths.
  ///
  /// In en, this message translates to:
  /// **'After 6 months'**
  String get emotionalAfterSixMonths;

  /// No description provided for @emotionalStillWeight.
  ///
  /// In en, this message translates to:
  /// **'You may stay around your current weight. With CalGo, you can change.'**
  String get emotionalStillWeight;

  /// No description provided for @emotionalHelpChange.
  ///
  /// In en, this message translates to:
  /// **'I will help you change'**
  String get emotionalHelpChange;

  /// No description provided for @referralX.
  ///
  /// In en, this message translates to:
  /// **'X (Twitter)'**
  String get referralX;

  /// No description provided for @referralOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get referralOther;

  /// No description provided for @sportsRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get sportsRunning;

  /// No description provided for @sportsCycling.
  ///
  /// In en, this message translates to:
  /// **'Cycling'**
  String get sportsCycling;

  /// No description provided for @sportsSwimming.
  ///
  /// In en, this message translates to:
  /// **'Swimming'**
  String get sportsSwimming;

  /// No description provided for @sportsFootball.
  ///
  /// In en, this message translates to:
  /// **'Football'**
  String get sportsFootball;

  /// No description provided for @sportsBadminton.
  ///
  /// In en, this message translates to:
  /// **'Badminton'**
  String get sportsBadminton;

  /// No description provided for @sportsBasketball.
  ///
  /// In en, this message translates to:
  /// **'Basketball'**
  String get sportsBasketball;

  /// No description provided for @sportsOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get sportsOther;

  /// No description provided for @durationTitle.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationTitle;

  /// No description provided for @durationNote.
  ///
  /// In en, this message translates to:
  /// **'Choose a timeframe that feels right for you'**
  String get durationNote;

  /// No description provided for @dailyCalorieGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily Calorie Goal'**
  String get dailyCalorieGoal;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Your current goal is {calories} kcal/day. You can change it in onboarding settings or contact support.'**
  String dailyCalorieGoalMessage(int calories);

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @reminderNotifications.
  ///
  /// In en, this message translates to:
  /// **'Reminder notifications'**
  String get reminderNotifications;

  /// No description provided for @reminderNotificationsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Meal reminders and daily calorie tracking notifications have been enabled automatically.'**
  String get reminderNotificationsEnabled;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @userGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'How to use CalGo'**
  String get userGuideTitle;

  /// No description provided for @userGuideContent.
  ///
  /// In en, this message translates to:
  /// **'1. Tap Scan (+) to capture or select a meal photo.\n2. AI automatically analyzes calories and nutrition.\n3. Edit amounts or add ingredients before saving.\n4. Review your meal history in the History tab.'**
  String get userGuideContent;

  /// No description provided for @great.
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get great;

  /// No description provided for @customerSupportMessage.
  ///
  /// In en, this message translates to:
  /// **'For help or product feedback, email us at: support@calgo.tech'**
  String get customerSupportMessage;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the account. See the online guide or contact support.'**
  String get deleteAccountFailed;

  /// No description provided for @galleryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the photo collection'**
  String get galleryLoadFailed;

  /// No description provided for @viewResult.
  ///
  /// In en, this message translates to:
  /// **'View result details'**
  String get viewResult;

  /// No description provided for @shareMemoryCard.
  ///
  /// In en, this message translates to:
  /// **'Share Memory Card'**
  String get shareMemoryCard;

  /// No description provided for @deletePhoto.
  ///
  /// In en, this message translates to:
  /// **'Delete this photo'**
  String get deletePhoto;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Confirm deletion'**
  String get confirmDelete;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete the meal photo \"{meal}\"?'**
  String deletePhotoMessage(String meal);

  /// No description provided for @mealDeleted.
  ///
  /// In en, this message translates to:
  /// **'Meal removed from your collection'**
  String get mealDeleted;

  /// No description provided for @deleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete it. Please try again.'**
  String get deleteFailed;

  /// No description provided for @paymentProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing payment through Google Play...'**
  String get paymentProcessing;

  /// No description provided for @paymentOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open Google Play payment. Please try again.'**
  String get paymentOpenFailed;

  /// No description provided for @paymentVerificationFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment could not be completed. Please try again.'**
  String get paymentVerificationFailed;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorWithDetails(String error);

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Includes {count} AI nutrition scans'**
  String packIncludes(int count);

  /// No description provided for @permanentCredits.
  ///
  /// In en, this message translates to:
  /// **'Scans never expire'**
  String get permanentCredits;

  /// No description provided for @testingFreeCredits.
  ///
  /// In en, this message translates to:
  /// **'Testing build: Premium scans are free. No Google Play payment is made.'**
  String get testingFreeCredits;

  /// No description provided for @restoreSuccess.
  ///
  /// In en, this message translates to:
  /// **'Purchase restoration checked successfully!'**
  String get restoreSuccess;

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not restore Google Play purchases.'**
  String get restoreFailed;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String restoreFailedWithDetails(String error);

  /// No description provided for @moreScanCredits.
  ///
  /// In en, this message translates to:
  /// **'Buy more AI meal scans'**
  String get moreScanCredits;

  /// No description provided for @shareCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the card image. Please try again!'**
  String get shareCreateFailed;

  /// No description provided for @shareExported.
  ///
  /// In en, this message translates to:
  /// **'Memory Card exported successfully!'**
  String get shareExported;

  /// No description provided for @shareResult.
  ///
  /// In en, this message translates to:
  /// **'Share result'**
  String get shareResult;

  /// No description provided for @shareNutritionLabel.
  ///
  /// In en, this message translates to:
  /// **'The image will be saved with nutrition labels'**
  String get shareNutritionLabel;

  /// No description provided for @saveImage.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get saveImage;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Could not load the analysis result (ID: {id}). Please try again!'**
  String resultLoadFailed(String id);

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @healthScore.
  ///
  /// In en, this message translates to:
  /// **'Health score'**
  String get healthScore;

  /// No description provided for @dishesInPhoto.
  ///
  /// In en, this message translates to:
  /// **'Dishes in photo'**
  String get dishesInPhoto;

  /// No description provided for @ingredientsInDish.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get ingredientsInDish;

  /// No description provided for @addIngredient.
  ///
  /// In en, this message translates to:
  /// **'Add ingredient'**
  String get addIngredient;

  /// No description provided for @feedbackThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your feedback!'**
  String get feedbackThanks;

  /// No description provided for @feedbackPrompt.
  ///
  /// In en, this message translates to:
  /// **'Was the AI scan inaccurate? Tell us what happened:'**
  String get feedbackPrompt;

  /// No description provided for @feedbackHint.
  ///
  /// In en, this message translates to:
  /// **'Example: wrong dish name, missing vegetables...'**
  String get feedbackHint;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sending;

  /// No description provided for @sendFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get sendFeedback;

  /// No description provided for @newIngredient.
  ///
  /// In en, this message translates to:
  /// **'New ingredient'**
  String get newIngredient;

  /// No description provided for @choosePortion.
  ///
  /// In en, this message translates to:
  /// **'Choose portion'**
  String get choosePortion;

  /// No description provided for @searchNutritionLibrary.
  ///
  /// In en, this message translates to:
  /// **'Search nutrition library'**
  String get searchNutritionLibrary;

  /// No description provided for @adjustBeforeAdding.
  ///
  /// In en, this message translates to:
  /// **'Adjust the amount before adding'**
  String get adjustBeforeAdding;

  /// No description provided for @ingredientSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search beef, eggs, rice...'**
  String get ingredientSearchHint;

  /// No description provided for @ingredientNotFound.
  ///
  /// In en, this message translates to:
  /// **'Ingredient not found'**
  String get ingredientNotFound;

  /// No description provided for @ingredientSearchTip.
  ///
  /// In en, this message translates to:
  /// **'Try a shorter or more common name'**
  String get ingredientSearchTip;

  /// No description provided for @unitPiece.
  ///
  /// In en, this message translates to:
  /// **'piece'**
  String get unitPiece;

  /// No description provided for @defaultUserName.
  ///
  /// In en, this message translates to:
  /// **'you'**
  String get defaultUserName;

  /// No description provided for @analyzingMessage1.
  ///
  /// In en, this message translates to:
  /// **'Analyzing your profile information...'**
  String get analyzingMessage1;

  /// No description provided for @analyzingMessage2.
  ///
  /// In en, this message translates to:
  /// **'Calculating daily calorie targets...'**
  String get analyzingMessage2;

  /// No description provided for @analyzingMessage3.
  ///
  /// In en, this message translates to:
  /// **'Designing personalized goals...'**
  String get analyzingMessage3;

  /// No description provided for @analyzingMessage4.
  ///
  /// In en, this message translates to:
  /// **'Building nutrition strategy...'**
  String get analyzingMessage4;

  /// No description provided for @analyzingMessage5.
  ///
  /// In en, this message translates to:
  /// **'Almost ready...'**
  String get analyzingMessage5;

  /// No description provided for @dietNormal.
  ///
  /// In en, this message translates to:
  /// **'Regular eating'**
  String get dietNormal;

  /// No description provided for @dietClean.
  ///
  /// In en, this message translates to:
  /// **'Eat Clean'**
  String get dietClean;

  /// No description provided for @dietKeto.
  ///
  /// In en, this message translates to:
  /// **'Keto'**
  String get dietKeto;

  /// No description provided for @dietLowCarb.
  ///
  /// In en, this message translates to:
  /// **'Low Carb'**
  String get dietLowCarb;

  /// No description provided for @dietVegetarian.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get dietVegetarian;

  /// No description provided for @dietVegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get dietVegan;

  /// No description provided for @activitySedentary.
  ///
  /// In en, this message translates to:
  /// **'Sedentary'**
  String get activitySedentary;

  /// No description provided for @activitySedentaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Desk work, little movement'**
  String get activitySedentaryDesc;

  /// No description provided for @activityLight.
  ///
  /// In en, this message translates to:
  /// **'Light walking'**
  String get activityLight;

  /// No description provided for @activityLightDesc.
  ///
  /// In en, this message translates to:
  /// **'Light movement 1–2 times/week'**
  String get activityLightDesc;

  /// No description provided for @activityModerate.
  ///
  /// In en, this message translates to:
  /// **'Train 1–3 times'**
  String get activityModerate;

  /// No description provided for @activityModerateDesc.
  ///
  /// In en, this message translates to:
  /// **'Exercise 1–3 days/week'**
  String get activityModerateDesc;

  /// No description provided for @activityActive.
  ///
  /// In en, this message translates to:
  /// **'Train 4–5 times'**
  String get activityActive;

  /// No description provided for @activityActiveDesc.
  ///
  /// In en, this message translates to:
  /// **'Exercise 4–5 days/week'**
  String get activityActiveDesc;

  /// No description provided for @activityVeryActive.
  ///
  /// In en, this message translates to:
  /// **'Train daily'**
  String get activityVeryActive;

  /// No description provided for @activityVeryActiveDesc.
  ///
  /// In en, this message translates to:
  /// **'Hard exercise every day'**
  String get activityVeryActiveDesc;

  /// No description provided for @paceSlow.
  ///
  /// In en, this message translates to:
  /// **'🐢  Slow — 0.25 kg/week'**
  String get paceSlow;

  /// No description provided for @paceLight.
  ///
  /// In en, this message translates to:
  /// **'🚶  Light — 0.5 kg/week (Popular)'**
  String get paceLight;

  /// No description provided for @paceMedium.
  ///
  /// In en, this message translates to:
  /// **'🏃  Medium — 0.75 kg/week'**
  String get paceMedium;

  /// No description provided for @paceHigh.
  ///
  /// In en, this message translates to:
  /// **'🔥  High — 1 kg/week'**
  String get paceHigh;

  /// No description provided for @paceHighest.
  ///
  /// In en, this message translates to:
  /// **'⚡  Highest — 1.25–1.5 kg/week'**
  String get paceHighest;

  /// No description provided for @weekUnit.
  ///
  /// In en, this message translates to:
  /// **'week'**
  String get weekUnit;

  /// No description provided for @sportsGym.
  ///
  /// In en, this message translates to:
  /// **'Gym'**
  String get sportsGym;

  /// No description provided for @sportsYoga.
  ///
  /// In en, this message translates to:
  /// **'Yoga'**
  String get sportsYoga;

  /// No description provided for @scanResultUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This meal could not be analyzed'**
  String get scanResultUnavailable;

  /// No description provided for @scanResultRetryHint.
  ///
  /// In en, this message translates to:
  /// **'Try scanning it again.'**
  String get scanResultRetryHint;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'F {grams}g'**
  String guidanceDishFat(int grams);

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @defaultProfileName.
  ///
  /// In en, this message translates to:
  /// **'CalGo user'**
  String get defaultProfileName;

  /// No description provided for @premiumMembership.
  ///
  /// In en, this message translates to:
  /// **'Premium membership'**
  String get premiumMembership;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'{count} credits'**
  String creditsCount(int count);

  /// No description provided for @paymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Payment through Google Play / App Store'**
  String get paymentMethods;

  /// No description provided for @deleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// No description provided for @proteinLabel.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get proteinLabel;

  /// No description provided for @onboardingSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save your nutrition goal. Please try again.'**
  String get onboardingSaveFailed;

  /// No description provided for @onboardingSaveNetworkFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save your nutrition goal. Check your connection and try again.'**
  String get onboardingSaveNetworkFailed;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed: {error}'**
  String googleSignInFailed(String error);

  /// No description provided for @appleSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in failed. Please check your Apple ID account and internet connection.'**
  String get appleSignInFailed;

  /// No description provided for @appleSignInPending.
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in is still being completed. Please use Google for now.'**
  String get appleSignInPending;

  /// No description provided for @firstScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready to scan your first meal?'**
  String get firstScanTitle;

  /// No description provided for @firstScanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap Scan below to get started'**
  String get firstScanSubtitle;

  /// No description provided for @scanLabel.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scanLabel;

  /// No description provided for @startScanning.
  ///
  /// In en, this message translates to:
  /// **'Start scanning'**
  String get startScanning;

  /// No description provided for @socialProofOneTag.
  ///
  /// In en, this message translates to:
  /// **'Lost 6.5 kg'**
  String get socialProofOneTag;

  /// No description provided for @socialProofOneTime.
  ///
  /// In en, this message translates to:
  /// **'2 days ago'**
  String get socialProofOneTime;

  /// No description provided for @socialProofOneTitle.
  ///
  /// In en, this message translates to:
  /// **'Vietnamese food recognition is spot on!'**
  String get socialProofOneTitle;

  /// No description provided for @socialProofOneBody.
  ///
  /// In en, this message translates to:
  /// **'I used to struggle tracking pho and bun cha in foreign apps. CalGo recognizes Vietnamese dishes and calories accurately from a photo. 10/10!'**
  String get socialProofOneBody;

  /// No description provided for @socialProofTwoTag.
  ///
  /// In en, this message translates to:
  /// **'Gained 4 kg muscle'**
  String get socialProofTwoTag;

  /// No description provided for @socialProofTwoTime.
  ///
  /// In en, this message translates to:
  /// **'5 days ago'**
  String get socialProofTwoTime;

  /// No description provided for @socialProofTwoTitle.
  ///
  /// In en, this message translates to:
  /// **'Smooth UI and accurate TDEE'**
  String get socialProofTwoTitle;

  /// No description provided for @socialProofTwoBody.
  ///
  /// In en, this message translates to:
  /// **'The BMI tracking and macro suggestions are detailed. I train and track calories every day, and my body looks stronger after a month.'**
  String get socialProofTwoBody;

  /// No description provided for @socialProofThreeTag.
  ///
  /// In en, this message translates to:
  /// **'Maintained my shape'**
  String get socialProofThreeTag;

  /// No description provided for @socialProofThreeTime.
  ///
  /// In en, this message translates to:
  /// **'1 week ago'**
  String get socialProofThreeTime;

  /// No description provided for @socialProofThreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Building healthy eating habits'**
  String get socialProofThreeTitle;

  /// No description provided for @socialProofThreeBody.
  ///
  /// In en, this message translates to:
  /// **'Tao\'s reminders are adorable. The app never pushes extreme dieting; it guides me toward balanced nutrition.'**
  String get socialProofThreeBody;

  /// No description provided for @premiumActivatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Premium is active. Enjoy your meals!'**
  String get premiumActivatedMessage;

  /// No description provided for @premiumPaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open Premium payment.'**
  String get premiumPaymentFailed;

  /// No description provided for @continueFreePremium.
  ///
  /// In en, this message translates to:
  /// **'Continue · Free Premium'**
  String get continueFreePremium;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @premiumFreeUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Premium unlocked for free'**
  String get premiumFreeUnlocked;

  /// No description provided for @premiumActivated.
  ///
  /// In en, this message translates to:
  /// **'Premium activated'**
  String get premiumActivated;

  /// No description provided for @processingShort.
  ///
  /// In en, this message translates to:
  /// **'Processing…'**
  String get processingShort;

  /// No description provided for @subscribePremium.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to Premium'**
  String get subscribePremium;

  /// No description provided for @premiumTestingNote.
  ///
  /// In en, this message translates to:
  /// **'Testing build: Premium is free. No payment is made.'**
  String get premiumTestingNote;

  /// No description provided for @premiumNoChargeNote.
  ///
  /// In en, this message translates to:
  /// **'You will not be charged at this step.'**
  String get premiumNoChargeNote;

  /// No description provided for @premiumAutoRenewNote.
  ///
  /// In en, this message translates to:
  /// **'Auto-renews. Cancel anytime.'**
  String get premiumAutoRenewNote;

  /// No description provided for @premiumHeadlineBefore.
  ///
  /// In en, this message translates to:
  /// **'Change starts from '**
  String get premiumHeadlineBefore;

  /// No description provided for @todayLower.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get todayLower;

  /// No description provided for @yourExperience.
  ///
  /// In en, this message translates to:
  /// **'Your\nexperience'**
  String get yourExperience;

  /// No description provided for @premiumBenefitCalories.
  ///
  /// In en, this message translates to:
  /// **'Know your calories instantly — unlimited AI scans'**
  String get premiumBenefitCalories;

  /// No description provided for @premiumBenefitSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Unlimited meal suggestions tailored to your daily goal'**
  String get premiumBenefitSuggestions;

  /// No description provided for @premiumBenefitDescriptions.
  ///
  /// In en, this message translates to:
  /// **'AI meal descriptions without manual entry'**
  String get premiumBenefitDescriptions;

  /// No description provided for @premiumBenefitProgress.
  ///
  /// In en, this message translates to:
  /// **'Track your body progress every day'**
  String get premiumBenefitProgress;

  /// No description provided for @premiumBenefitSupport.
  ///
  /// In en, this message translates to:
  /// **'Priority support whenever you need it'**
  String get premiumBenefitSupport;

  /// No description provided for @planWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get planWeek;

  /// No description provided for @planYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get planYear;

  /// No description provided for @planMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get planMonth;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @weeklyPayment.
  ///
  /// In en, this message translates to:
  /// **'weekly payment'**
  String get weeklyPayment;

  /// No description provided for @popularMost.
  ///
  /// In en, this message translates to:
  /// **'60% OFF'**
  String get popularMost;

  /// No description provided for @testingAccess.
  ///
  /// In en, this message translates to:
  /// **'testing access'**
  String get testingAccess;

  /// No description provided for @restoreChecked.
  ///
  /// In en, this message translates to:
  /// **'Purchase restoration checked.'**
  String get restoreChecked;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String restoreException(String error);

  /// No description provided for @manageSubscription.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get manageSubscription;

  /// No description provided for @manageSubscriptionFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open subscription management.'**
  String get manageSubscriptionFailed;

  /// No description provided for @scanCreditsExhausted.
  ///
  /// In en, this message translates to:
  /// **'You have no scan credits left.'**
  String get scanCreditsExhausted;

  /// No description provided for @scanSpamDetectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Unusual activity detected'**
  String get scanSpamDetectedTitle;

  /// No description provided for @scanSpamDetectedMessage.
  ///
  /// In en, this message translates to:
  /// **'Unusual activity detected, please contact support for assistance.'**
  String get scanSpamDetectedMessage;

  /// No description provided for @networkRetry.
  ///
  /// In en, this message translates to:
  /// **'The connection is slow. Try again.'**
  String get networkRetry;

  /// No description provided for @scanUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This image could not be analyzed.'**
  String get scanUnavailable;

  /// No description provided for @notificationChannelName.
  ///
  /// In en, this message translates to:
  /// **'Daily meal reminders'**
  String get notificationChannelName;

  /// No description provided for @notificationChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Reminders to scan breakfast, lunch and dinner with CalGo'**
  String get notificationChannelDescription;

  /// No description provided for @notificationBreakfastTitle.
  ///
  /// In en, this message translates to:
  /// **'CalGo Breakfast'**
  String get notificationBreakfastTitle;

  /// No description provided for @notificationBreakfastBody.
  ///
  /// In en, this message translates to:
  /// **'Good morning. Remember to scan breakfast so you have enough energy for the day.'**
  String get notificationBreakfastBody;

  /// No description provided for @notificationLunchTitle.
  ///
  /// In en, this message translates to:
  /// **'CalGo Lunch'**
  String get notificationLunchTitle;

  /// No description provided for @notificationLunchBody.
  ///
  /// In en, this message translates to:
  /// **'It is lunch break. Scan your meal in CalGo to track calories accurately.'**
  String get notificationLunchBody;

  /// No description provided for @notificationDinnerTitle.
  ///
  /// In en, this message translates to:
  /// **'CalGo Dinner'**
  String get notificationDinnerTitle;

  /// No description provided for @notificationDinnerBody.
  ///
  /// In en, this message translates to:
  /// **'When dinner is ready, scan it to stay on track with your goals.'**
  String get notificationDinnerBody;

  /// No description provided for @notificationDirectChannel.
  ///
  /// In en, this message translates to:
  /// **'Direct notifications'**
  String get notificationDirectChannel;

  /// No description provided for @caloriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get caloriesLabel;

  /// No description provided for @carbsLabel.
  ///
  /// In en, this message translates to:
  /// **'Carbs'**
  String get carbsLabel;

  /// No description provided for @fatLabel.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get fatLabel;

  /// No description provided for @guidanceTodayShortSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View suggestions for today\'s goal'**
  String get guidanceTodayShortSubtitle;

  /// No description provided for @ingredientBeef.
  ///
  /// In en, this message translates to:
  /// **'Fresh beef'**
  String get ingredientBeef;

  /// No description provided for @ingredientChicken.
  ///
  /// In en, this message translates to:
  /// **'Pan-seared chicken breast'**
  String get ingredientChicken;

  /// No description provided for @ingredientEgg.
  ///
  /// In en, this message translates to:
  /// **'Egg'**
  String get ingredientEgg;

  /// No description provided for @ingredientRiceNoodles.
  ///
  /// In en, this message translates to:
  /// **'Fresh pho noodles'**
  String get ingredientRiceNoodles;

  /// No description provided for @ingredientRice.
  ///
  /// In en, this message translates to:
  /// **'White rice'**
  String get ingredientRice;

  /// No description provided for @ingredientBun.
  ///
  /// In en, this message translates to:
  /// **'Fresh rice vermicelli'**
  String get ingredientBun;

  /// No description provided for @ingredientSalad.
  ///
  /// In en, this message translates to:
  /// **'Lettuce & tomato'**
  String get ingredientSalad;

  /// No description provided for @ingredientCheddar.
  ///
  /// In en, this message translates to:
  /// **'Cheddar cheese'**
  String get ingredientCheddar;

  /// No description provided for @ingredientPassionSauce.
  ///
  /// In en, this message translates to:
  /// **'Passion fruit sauce'**
  String get ingredientPassionSauce;

  /// No description provided for @ingredientPork.
  ///
  /// In en, this message translates to:
  /// **'Lean pork'**
  String get ingredientPork;

  /// No description provided for @mockPhoTitle.
  ///
  /// In en, this message translates to:
  /// **'Rare beef pho with brisket'**
  String get mockPhoTitle;

  /// No description provided for @mockPhoNoodles.
  ///
  /// In en, this message translates to:
  /// **'Fresh pho noodles'**
  String get mockPhoNoodles;

  /// No description provided for @mockPhoRareBeef.
  ///
  /// In en, this message translates to:
  /// **'Rare beef'**
  String get mockPhoRareBeef;

  /// No description provided for @mockPhoBrisket.
  ///
  /// In en, this message translates to:
  /// **'Beef brisket'**
  String get mockPhoBrisket;

  /// No description provided for @mockPhoBroth.
  ///
  /// In en, this message translates to:
  /// **'Pho broth & scallions'**
  String get mockPhoBroth;

  /// No description provided for @mockRiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Broken rice with grilled pork, pork skin and egg cake'**
  String get mockRiceTitle;

  /// No description provided for @mockRice.
  ///
  /// In en, this message translates to:
  /// **'Broken rice'**
  String get mockRice;

  /// No description provided for @mockGrilledPork.
  ///
  /// In en, this message translates to:
  /// **'Grilled pork ribs'**
  String get mockGrilledPork;

  /// No description provided for @mockEggCake.
  ///
  /// In en, this message translates to:
  /// **'Steamed egg cake'**
  String get mockEggCake;

  /// No description provided for @mockFriedEgg.
  ///
  /// In en, this message translates to:
  /// **'Fried egg'**
  String get mockFriedEgg;

  /// No description provided for @mockSaladTitle.
  ///
  /// In en, this message translates to:
  /// **'Chicken salad with passion fruit dressing'**
  String get mockSaladTitle;

  /// No description provided for @mockChicken.
  ///
  /// In en, this message translates to:
  /// **'Pan-seared chicken breast'**
  String get mockChicken;

  /// No description provided for @mockSalad.
  ///
  /// In en, this message translates to:
  /// **'Lettuce & cherry tomatoes'**
  String get mockSalad;

  /// No description provided for @mockPassionSauce.
  ///
  /// In en, this message translates to:
  /// **'Passion fruit dressing'**
  String get mockPassionSauce;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'You are only {remaining} kg from your goal. Small daily habits work better than extreme diets.'**
  String motivationAdviceLose(String remaining);

  /// No description provided for @motivationAdviceGain.
  ///
  /// In en, this message translates to:
  /// **'Your calorie goal is optimized to build lean muscle while limiting excess fat.'**
  String get motivationAdviceGain;

  /// No description provided for @motivationAdviceMaintain.
  ///
  /// In en, this message translates to:
  /// **'Your current weight is in a healthy range. Let us build habits that help you feel your best every day.'**
  String get motivationAdviceMaintain;

  /// No description provided for @motivationAdviceDefault.
  ///
  /// In en, this message translates to:
  /// **'Let us reach your health goal together with sustainable habits.'**
  String get motivationAdviceDefault;

  /// No description provided for @taoAdviceLabel.
  ///
  /// In en, this message translates to:
  /// **'TAO\'S TIP'**
  String get taoAdviceLabel;

  /// No description provided for @taoReminder.
  ///
  /// In en, this message translates to:
  /// **'Tao will remind you every day'**
  String get taoReminder;

  /// No description provided for @packBasic.
  ///
  /// In en, this message translates to:
  /// **'Starter'**
  String get packBasic;

  /// No description provided for @packPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get packPopular;

  /// No description provided for @packPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get packPremium;

  /// Localized UI text
  ///
  /// In en, this message translates to:
  /// **'{count} credits • {unit}'**
  String creditPackageSummary(int count, String unit);

  /// No description provided for @perScan.
  ///
  /// In en, this message translates to:
  /// **'/scan'**
  String get perScan;

  /// No description provided for @caloriesValue.
  ///
  /// In en, this message translates to:
  /// **'{calories} kcal'**
  String caloriesValue(int calories);

  /// No description provided for @caloriesPer100g.
  ///
  /// In en, this message translates to:
  /// **'{calories} kcal / 100g'**
  String caloriesPer100g(int calories);

  /// No description provided for @gramsValue.
  ///
  /// In en, this message translates to:
  /// **'{grams}g'**
  String gramsValue(int grams);

  /// No description provided for @weightKgValue.
  ///
  /// In en, this message translates to:
  /// **'{weight} kg'**
  String weightKgValue(String weight);

  /// No description provided for @galleryMacroSummary.
  ///
  /// In en, this message translates to:
  /// **'{calories} kcal • C:{carbs}g P:{protein}g F:{fat}g'**
  String galleryMacroSummary(
    int calories,
    String carbs,
    String protein,
    String fat,
  );

  /// No description provided for @sharePayload.
  ///
  /// In en, this message translates to:
  /// **'🔥 {dish} · {calories} kcal | CalGo'**
  String sharePayload(String dish, int calories);

  /// No description provided for @connectAppleHealthTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect to Apple Health'**
  String get connectAppleHealthTitle;

  /// No description provided for @connectAppleHealthDesc.
  ///
  /// In en, this message translates to:
  /// **'Sync your daily activity between CalGo and the Health app to have the most thorough data.'**
  String get connectAppleHealthDesc;

  /// No description provided for @weightUpdateSuccess.
  ///
  /// In en, this message translates to:
  /// **'Weight updated successfully'**
  String get weightUpdateSuccess;

  /// No description provided for @weightUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save weight. Please try again.'**
  String get weightUpdateFailed;

  /// No description provided for @nutritionSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Nutrition'**
  String get nutritionSectionHeader;

  /// No description provided for @healthSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get healthSectionHeader;

  /// No description provided for @currentWeightKicker.
  ///
  /// In en, this message translates to:
  /// **'Current Weight'**
  String get currentWeightKicker;

  /// No description provided for @logWeightButton.
  ///
  /// In en, this message translates to:
  /// **'Log Weight'**
  String get logWeightButton;

  /// No description provided for @startLabel.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startLabel;

  /// No description provided for @targetLabel.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get targetLabel;

  /// No description provided for @weightProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight Progress'**
  String get weightProgressTitle;

  /// No description provided for @ofTargetPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of goal'**
  String ofTargetPercent(String percent);

  /// No description provided for @notEnoughWeightData.
  ///
  /// In en, this message translates to:
  /// **'Not enough weight data'**
  String get notEnoughWeightData;

  /// No description provided for @calorieNutritionStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Calorie & Nutrition Stats'**
  String get calorieNutritionStatsTitle;

  /// No description provided for @consumedAvgLabel.
  ///
  /// In en, this message translates to:
  /// **'Consumed (Avg)'**
  String get consumedAvgLabel;

  /// No description provided for @targetLabelUpper.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get targetLabelUpper;

  /// No description provided for @differenceLabelUpper.
  ///
  /// In en, this message translates to:
  /// **'Difference'**
  String get differenceLabelUpper;

  /// No description provided for @consumedLabel.
  ///
  /// In en, this message translates to:
  /// **'Consumed'**
  String get consumedLabel;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @lastWeek.
  ///
  /// In en, this message translates to:
  /// **'Last week'**
  String get lastWeek;

  /// No description provided for @twoWeeksAgo.
  ///
  /// In en, this message translates to:
  /// **'2 weeks ago'**
  String get twoWeeksAgo;

  /// No description provided for @threeWeeksAgo.
  ///
  /// In en, this message translates to:
  /// **'3 weeks ago'**
  String get threeWeeksAgo;

  /// No description provided for @weeklyEnergyTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly Energy'**
  String get weeklyEnergyTitle;

  /// No description provided for @consumedLabelUpper.
  ///
  /// In en, this message translates to:
  /// **'Consumed'**
  String get consumedLabelUpper;

  /// No description provided for @loggedActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Logged Activity'**
  String get loggedActivityTitle;

  /// No description provided for @daysWithData.
  ///
  /// In en, this message translates to:
  /// **'{logged}/{total} days with data'**
  String daysWithData(int logged, int total);

  /// No description provided for @lessLabel.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get lessLabel;

  /// No description provided for @moreLabel.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreLabel;

  /// No description provided for @weightTargetForecastTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight Goal Forecast'**
  String get weightTargetForecastTitle;

  /// No description provided for @levelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String levelLabel(int level);

  /// No description provided for @maxLevelReached.
  ///
  /// In en, this message translates to:
  /// **'You reached max level!'**
  String get maxLevelReached;

  /// No description provided for @expToNextLevel.
  ///
  /// In en, this message translates to:
  /// **'{exp} EXP to next level'**
  String expToNextLevel(int exp);

  /// No description provided for @scansTodaySummary.
  ///
  /// In en, this message translates to:
  /// **'Scanned {scansToday} meals today · {totalScans} total'**
  String scansTodaySummary(int scansToday, int totalScans);

  /// No description provided for @milestonesHeader.
  ///
  /// In en, this message translates to:
  /// **'MILESTONES'**
  String get milestonesHeader;

  /// No description provided for @noMilestoneData.
  ///
  /// In en, this message translates to:
  /// **'No milestone data yet.'**
  String get noMilestoneData;

  /// No description provided for @notEnoughNutritionData.
  ///
  /// In en, this message translates to:
  /// **'Not enough nutrition data'**
  String get notEnoughNutritionData;

  /// No description provided for @noEnergyData.
  ///
  /// In en, this message translates to:
  /// **'No energy data'**
  String get noEnergyData;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get noData;

  /// No description provided for @weightChangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight Changes'**
  String get weightChangeTitle;

  /// No description provided for @logWeightEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Log weight at least twice to track your progress.'**
  String get logWeightEmptyDesc;

  /// No description provided for @logWeightNow.
  ///
  /// In en, this message translates to:
  /// **'Log Weight Now'**
  String get logWeightNow;

  /// No description provided for @weightDecreased.
  ///
  /// In en, this message translates to:
  /// **'Lost'**
  String get weightDecreased;

  /// No description provided for @weightIncreased.
  ///
  /// In en, this message translates to:
  /// **'Gained'**
  String get weightIncreased;

  /// No description provided for @weightUnchanged.
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get weightUnchanged;

  /// No description provided for @dateColumnHeader.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateColumnHeader;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add Photo'**
  String get addPhoto;

  /// No description provided for @photoSelected.
  ///
  /// In en, this message translates to:
  /// **'Photo selected'**
  String get photoSelected;

  /// No description provided for @photoOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get photoOptional;

  /// No description provided for @lastLogWeight.
  ///
  /// In en, this message translates to:
  /// **'Last logged: {weight} kg'**
  String lastLogWeight(String weight);

  /// No description provided for @selectedDateText.
  ///
  /// In en, this message translates to:
  /// **'{month}/{day}/{year}'**
  String selectedDateText(int day, int month, int year);

  /// No description provided for @nutritionTargetModalTitle.
  ///
  /// In en, this message translates to:
  /// **'Nutrition Goal'**
  String get nutritionTargetModalTitle;

  /// No description provided for @dailyCalorieGoalKicker.
  ///
  /// In en, this message translates to:
  /// **'DAILY CALORIE GOAL'**
  String get dailyCalorieGoalKicker;

  /// No description provided for @macroDistributionKicker.
  ///
  /// In en, this message translates to:
  /// **'MACRO DISTRIBUTION'**
  String get macroDistributionKicker;

  /// No description provided for @proteinMacroLabel.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get proteinMacroLabel;

  /// No description provided for @carbMacroLabel.
  ///
  /// In en, this message translates to:
  /// **'Carbs'**
  String get carbMacroLabel;

  /// No description provided for @fatMacroLabel.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get fatMacroLabel;

  /// No description provided for @recalculateTargetButton.
  ///
  /// In en, this message translates to:
  /// **'Recalculate Goal'**
  String get recalculateTargetButton;

  /// No description provided for @burnedCaloriesPill.
  ///
  /// In en, this message translates to:
  /// **'+{calories} kcal burned'**
  String burnedCaloriesPill(int calories);

  /// No description provided for @burnedLabelUpper.
  ///
  /// In en, this message translates to:
  /// **'Burned'**
  String get burnedLabelUpper;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get filterFood;

  /// No description provided for @filterWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout'**
  String get filterWorkout;

  /// No description provided for @noWorkoutLoggedToday.
  ///
  /// In en, this message translates to:
  /// **'No workouts logged today'**
  String get noWorkoutLoggedToday;

  /// No description provided for @noFoodLoggedToday.
  ///
  /// In en, this message translates to:
  /// **'No food logged today'**
  String get noFoodLoggedToday;

  /// No description provided for @noLogsYet.
  ///
  /// In en, this message translates to:
  /// **'No logs yet'**
  String get noLogsYet;

  /// No description provided for @targetTimelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimated Time to Goal'**
  String get targetTimelineTitle;

  /// No description provided for @weeksFormat.
  ///
  /// In en, this message translates to:
  /// **'{weeks} weeks'**
  String weeksFormat(int weeks);

  /// No description provided for @forecastProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Goal Progress Forecast'**
  String get forecastProgressTitle;

  /// No description provided for @forecastPremiumUnlockDesc.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium to unlock charts & estimated weeks to reach weight goal!'**
  String get forecastPremiumUnlockDesc;

  /// No description provided for @unlockPremiumButton.
  ///
  /// In en, this message translates to:
  /// **'Unlock Premium'**
  String get unlockPremiumButton;

  /// No description provided for @currentLabel.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get currentLabel;

  /// No description provided for @weekAbbrev.
  ///
  /// In en, this message translates to:
  /// **'W{weeks}'**
  String weekAbbrev(int weeks);

  /// No description provided for @logWorkoutTile.
  ///
  /// In en, this message translates to:
  /// **'Log workout'**
  String get logWorkoutTile;

  /// No description provided for @scanMealTile.
  ///
  /// In en, this message translates to:
  /// **'Scan meal'**
  String get scanMealTile;

  /// No description provided for @chooseExerciseTypeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select activity type to calculate burned calories.'**
  String get chooseExerciseTypeSubtitle;

  /// No description provided for @exerciseRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get exerciseRunning;

  /// No description provided for @exerciseRunningDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimated by pace, weight, and duration'**
  String get exerciseRunningDesc;

  /// No description provided for @exerciseWalking.
  ///
  /// In en, this message translates to:
  /// **'Walking'**
  String get exerciseWalking;

  /// No description provided for @exerciseWalkingDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimated by casual or brisk walking speed'**
  String get exerciseWalkingDesc;

  /// No description provided for @exerciseCycling.
  ///
  /// In en, this message translates to:
  /// **'Cycling'**
  String get exerciseCycling;

  /// No description provided for @exerciseCyclingDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimated by casual or vigorous cycling speed'**
  String get exerciseCyclingDesc;

  /// No description provided for @exerciseSwimming.
  ///
  /// In en, this message translates to:
  /// **'Swimming'**
  String get exerciseSwimming;

  /// No description provided for @exerciseSwimmingDesc.
  ///
  /// In en, this message translates to:
  /// **'Freestyle or breaststroke by effort level'**
  String get exerciseSwimmingDesc;

  /// No description provided for @exerciseWorkout.
  ///
  /// In en, this message translates to:
  /// **'Workout (Gym)'**
  String get exerciseWorkout;

  /// No description provided for @exerciseWorkoutDesc.
  ///
  /// In en, this message translates to:
  /// **'Resistance or circuit training by intensity'**
  String get exerciseWorkoutDesc;

  /// No description provided for @exerciseManual.
  ///
  /// In en, this message translates to:
  /// **'Manual entry'**
  String get exerciseManual;

  /// No description provided for @exerciseManualDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter calories from gym machines or devices'**
  String get exerciseManualDesc;

  /// No description provided for @intensityTitle.
  ///
  /// In en, this message translates to:
  /// **'Intensity'**
  String get intensityTitle;

  /// No description provided for @burnedCaloriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Calories burned'**
  String get burnedCaloriesTitle;

  /// No description provided for @kcalSuffix.
  ///
  /// In en, this message translates to:
  /// **'kcal'**
  String get kcalSuffix;

  /// No description provided for @minutesSuffix.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutesSuffix;

  /// No description provided for @manualCaloriesHint.
  ///
  /// In en, this message translates to:
  /// **'Enter calories from machine or device'**
  String get manualCaloriesHint;

  /// No description provided for @durationHint.
  ///
  /// In en, this message translates to:
  /// **'Exercise duration'**
  String get durationHint;

  /// No description provided for @willAddToToday.
  ///
  /// In en, this message translates to:
  /// **'Will add to today'**
  String get willAddToToday;

  /// No description provided for @estimatedActiveCalories.
  ///
  /// In en, this message translates to:
  /// **'Estimated active calories'**
  String get estimatedActiveCalories;

  /// No description provided for @exerciseCalcWeightNote.
  ///
  /// In en, this message translates to:
  /// **'Calculated for {weight} kg weight & MET from Adult Compendium 2024. Wearables may be more precise.'**
  String exerciseCalcWeightNote(String weight);

  /// No description provided for @exerciseUpdateWeightPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please update your weight in your profile so CalGo can estimate calories.'**
  String get exerciseUpdateWeightPrompt;

  /// No description provided for @exerciseHealthSyncWarning.
  ///
  /// In en, this message translates to:
  /// **'If Apple Health already recorded this workout, do not log here to avoid double counting.'**
  String get exerciseHealthSyncWarning;

  /// No description provided for @saveWorkoutButton.
  ///
  /// In en, this message translates to:
  /// **'Save workout'**
  String get saveWorkoutButton;

  /// No description provided for @intensityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get intensityLow;

  /// No description provided for @intensityModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get intensityModerate;

  /// No description provided for @intensityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get intensityHigh;

  /// No description provided for @exerciseRunLowDesc.
  ///
  /// In en, this message translates to:
  /// **'Light jog 6.4–6.8 km/h · ~9:20 min/km'**
  String get exerciseRunLowDesc;

  /// No description provided for @exerciseRunModDesc.
  ///
  /// In en, this message translates to:
  /// **'Steady run 9.7–10.1 km/h · ~6:10 min/km'**
  String get exerciseRunModDesc;

  /// No description provided for @exerciseRunHighDesc.
  ///
  /// In en, this message translates to:
  /// **'Fast run 12.9 km/h · ~4:40 min/km'**
  String get exerciseRunHighDesc;

  /// No description provided for @exerciseWalkLowDesc.
  ///
  /// In en, this message translates to:
  /// **'Casual stroll 4.0 km/h'**
  String get exerciseWalkLowDesc;

  /// No description provided for @exerciseWalkModDesc.
  ///
  /// In en, this message translates to:
  /// **'Brisk walk 5.6 km/h'**
  String get exerciseWalkModDesc;

  /// No description provided for @exerciseWalkHighDesc.
  ///
  /// In en, this message translates to:
  /// **'Very fast walk / light incline 6.4–7.2 km/h'**
  String get exerciseWalkHighDesc;

  /// No description provided for @exerciseCycleLowDesc.
  ///
  /// In en, this message translates to:
  /// **'Light cycling 16–19 km/h'**
  String get exerciseCycleLowDesc;

  /// No description provided for @exerciseCycleModDesc.
  ///
  /// In en, this message translates to:
  /// **'Moderate cycling 19–22 km/h'**
  String get exerciseCycleModDesc;

  /// No description provided for @exerciseCycleHighDesc.
  ///
  /// In en, this message translates to:
  /// **'Vigorous fast cycling 22–25 km/h'**
  String get exerciseCycleHighDesc;

  /// No description provided for @exerciseSwimLowDesc.
  ///
  /// In en, this message translates to:
  /// **'Light casual swimming'**
  String get exerciseSwimLowDesc;

  /// No description provided for @exerciseSwimModDesc.
  ///
  /// In en, this message translates to:
  /// **'Freestyle / breaststroke moderate pace'**
  String get exerciseSwimModDesc;

  /// No description provided for @exerciseSwimHighDesc.
  ///
  /// In en, this message translates to:
  /// **'Continuous high effort swimming'**
  String get exerciseSwimHighDesc;

  /// No description provided for @exerciseWorkoutLowDesc.
  ///
  /// In en, this message translates to:
  /// **'Light resistance, long rest between sets'**
  String get exerciseWorkoutLowDesc;

  /// No description provided for @exerciseWorkoutModDesc.
  ///
  /// In en, this message translates to:
  /// **'Moderate circuit, sweating & faster breathing'**
  String get exerciseWorkoutModDesc;

  /// No description provided for @exerciseWorkoutHighDesc.
  ///
  /// In en, this message translates to:
  /// **'Heavy circuit, minimal rest, high effort'**
  String get exerciseWorkoutHighDesc;

  /// No description provided for @exerciseCalorieRangeError.
  ///
  /// In en, this message translates to:
  /// **'Please enter calories between 1 and 5,000 kcal.'**
  String get exerciseCalorieRangeError;

  /// No description provided for @exerciseDurationRangeError.
  ///
  /// In en, this message translates to:
  /// **'Duration must be between 1 and 1,440 minutes.'**
  String get exerciseDurationRangeError;

  /// No description provided for @exerciseSaveNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Could not save workout. Please check your connection and try again.'**
  String get exerciseSaveNetworkError;

  /// No description provided for @deleteExerciseConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this workout?'**
  String get deleteExerciseConfirm;

  /// No description provided for @deleteExerciseFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete workout. Please try again.'**
  String get deleteExerciseFailed;

  /// No description provided for @appleHealthSynced.
  ///
  /// In en, this message translates to:
  /// **'Apple Health Sync'**
  String get appleHealthSynced;

  /// No description provided for @guidanceRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Rescue today'**
  String get guidanceRecoveryTitle;

  /// No description provided for @guidanceReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'What to eat to reach today\'s goal?'**
  String get guidanceReadyTitle;

  /// No description provided for @expGainTitle.
  ///
  /// In en, this message translates to:
  /// **'You earned +{exp} EXP'**
  String expGainTitle(int exp);

  /// No description provided for @expGainDesc.
  ///
  /// In en, this message translates to:
  /// **'Points added from {reason}.'**
  String expGainDesc(String reason);

  /// No description provided for @expGainClaim.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get expGainClaim;

  /// No description provided for @scanMealReason.
  ///
  /// In en, this message translates to:
  /// **'food scan'**
  String get scanMealReason;

  /// No description provided for @dailySummaryBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Recap & AI Coach'**
  String get dailySummaryBannerTitle;

  /// No description provided for @dailySummaryBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View nutrition insights & earn EXP'**
  String get dailySummaryBannerSubtitle;

  /// No description provided for @cannotOpenShareSheet.
  ///
  /// In en, this message translates to:
  /// **'Unable to open share sheet.'**
  String get cannotOpenShareSheet;

  /// No description provided for @profileSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save profile. Please try again.'**
  String get profileSaveFailed;

  /// No description provided for @trialDaysFree.
  ///
  /// In en, this message translates to:
  /// **'Try {days} days free'**
  String trialDaysFree(int days);

  /// No description provided for @enableTrialDaysFree.
  ///
  /// In en, this message translates to:
  /// **'Enable {days}-day free trial'**
  String enableTrialDaysFree(int days);

  /// No description provided for @trialNoChargeTodayReminder.
  ///
  /// In en, this message translates to:
  /// **'No charge today, reminder 24h before'**
  String get trialNoChargeTodayReminder;

  /// No description provided for @trialDirectChargeOnRegister.
  ///
  /// In en, this message translates to:
  /// **'Billed immediately upon sign up'**
  String get trialDirectChargeOnRegister;

  /// No description provided for @trialPaymentSchedule.
  ///
  /// In en, this message translates to:
  /// **'Trial payment schedule:'**
  String get trialPaymentSchedule;

  /// No description provided for @trialStepToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get trialStepToday;

  /// No description provided for @trialStepUnlockFree.
  ///
  /// In en, this message translates to:
  /// **'Unlock for \$0'**
  String get trialStepUnlockFree;

  /// No description provided for @trialStepDayReminder.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String trialStepDayReminder(int day);

  /// No description provided for @trialStepPushReminder.
  ///
  /// In en, this message translates to:
  /// **'Push reminder'**
  String get trialStepPushReminder;

  /// No description provided for @trialStepChargeStarts.
  ///
  /// In en, this message translates to:
  /// **'Billing starts'**
  String get trialStepChargeStarts;

  /// No description provided for @trialDaysCountBadge.
  ///
  /// In en, this message translates to:
  /// **'TRY {days} DAYS \$0'**
  String trialDaysCountBadge(int days);

  /// No description provided for @trialDaysNote.
  ///
  /// In en, this message translates to:
  /// **'Try {days} days \$0'**
  String trialDaysNote(int days);

  /// No description provided for @payYearlyNote.
  ///
  /// In en, this message translates to:
  /// **'Billed annually'**
  String get payYearlyNote;

  /// No description provided for @payMonthlyNote.
  ///
  /// In en, this message translates to:
  /// **'Billed monthly'**
  String get payMonthlyNote;

  /// No description provided for @trialCancelAnytimeNote.
  ///
  /// In en, this message translates to:
  /// **'No charge today. Cancel anytime in App Store / Google Play settings.'**
  String get trialCancelAnytimeNote;

  /// No description provided for @changeYourselfNow.
  ///
  /// In en, this message translates to:
  /// **'Transform your body now'**
  String get changeYourselfNow;

  /// No description provided for @tryFreeNow.
  ///
  /// In en, this message translates to:
  /// **'Try 3 days for free'**
  String get tryFreeNow;

  /// No description provided for @completeSetup.
  ///
  /// In en, this message translates to:
  /// **'Complete setup'**
  String get completeSetup;

  /// No description provided for @servicesAndPlans.
  ///
  /// In en, this message translates to:
  /// **'Services & Plans'**
  String get servicesAndPlans;

  /// No description provided for @connectedStatus.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connectedStatus;

  /// No description provided for @notConnectedStatus.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get notConnectedStatus;

  /// No description provided for @scanBarcodeTip.
  ///
  /// In en, this message translates to:
  /// **'For packaged food/items, try Barcode Scan for 100% accurate nutrition!'**
  String get scanBarcodeTip;

  /// No description provided for @scanBarcodeNow.
  ///
  /// In en, this message translates to:
  /// **'Scan barcode now'**
  String get scanBarcodeNow;

  /// No description provided for @progressForecastPrefix.
  ///
  /// In en, this message translates to:
  /// **'Progress forecast • {goal}'**
  String progressForecastPrefix(String goal);

  /// No description provided for @weeksLeftCount.
  ///
  /// In en, this message translates to:
  /// **'{weeks} weeks left'**
  String weeksLeftCount(int weeks);

  /// No description provided for @reachTargetWeight.
  ///
  /// In en, this message translates to:
  /// **'→ Reach {weight}kg target'**
  String reachTargetWeight(String weight);

  /// No description provided for @badgeUnlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'BADGE UNLOCKED!'**
  String get badgeUnlockedTitle;

  /// No description provided for @greatExclamation.
  ///
  /// In en, this message translates to:
  /// **'Awesome!'**
  String get greatExclamation;

  /// No description provided for @appleHealthPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Unable to grant permissions. Please make sure you have allowed access in iPhone Settings > Privacy & Security > Health.'**
  String get appleHealthPermissionDenied;

  /// No description provided for @appleHealthSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Apple Health Sync'**
  String get appleHealthSyncTitle;

  /// No description provided for @appleHealthSyncDesc.
  ///
  /// In en, this message translates to:
  /// **'CalGo only reads Active Energy burned from Apple Health to add to your daily calorie budget.'**
  String get appleHealthSyncDesc;

  /// No description provided for @appleHealthStatusConnected.
  ///
  /// In en, this message translates to:
  /// **'Status: Connected'**
  String get appleHealthStatusConnected;

  /// No description provided for @appleHealthStatusNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Status: Not connected'**
  String get appleHealthStatusNotConnected;

  /// No description provided for @appleHealthConnectedDesc.
  ///
  /// In en, this message translates to:
  /// **'The app has permission to read and sync data with Apple Health.'**
  String get appleHealthConnectedDesc;

  /// No description provided for @appleHealthNotConnectedDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the button below to open the iOS authorization dialog.'**
  String get appleHealthNotConnectedDesc;

  /// No description provided for @appleHealthReconnectButton.
  ///
  /// In en, this message translates to:
  /// **'Reauthorize / Reconnect iOS'**
  String get appleHealthReconnectButton;

  /// No description provided for @appleHealthConnectButton.
  ///
  /// In en, this message translates to:
  /// **'Connect Apple Health (iOS)'**
  String get appleHealthConnectButton;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @scanBarcodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan Barcode'**
  String get scanBarcodeTitle;

  /// No description provided for @lookingUpBarcode.
  ///
  /// In en, this message translates to:
  /// **'Looking up barcode...'**
  String get lookingUpBarcode;

  /// No description provided for @alignBarcodeInstruction.
  ///
  /// In en, this message translates to:
  /// **'Align camera with barcode on package'**
  String get alignBarcodeInstruction;

  /// No description provided for @switchToPhotoScan.
  ///
  /// In en, this message translates to:
  /// **'Switch to food photo scan'**
  String get switchToPhotoScan;

  /// No description provided for @barcodeNotFound.
  ///
  /// In en, this message translates to:
  /// **'No data found for this barcode. Try taking a photo of the food! 📸'**
  String get barcodeNotFound;

  /// No description provided for @addedExerciseCaloriesSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Added {calories} kcal of workout to today\'s goal.'**
  String addedExerciseCaloriesSnackbar(int calories);

  /// No description provided for @foodNotRecognizedTitle.
  ///
  /// In en, this message translates to:
  /// **'Food Not Clearly Recognized'**
  String get foodNotRecognizedTitle;

  /// No description provided for @foodNotRecognizedMessage.
  ///
  /// In en, this message translates to:
  /// **'Please take a clearer photo of your food or enter it manually.'**
  String get foodNotRecognizedMessage;

  /// No description provided for @retakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get retakePhoto;

  /// No description provided for @manualFoodEntry.
  ///
  /// In en, this message translates to:
  /// **'Manual Entry'**
  String get manualFoodEntry;

  /// No description provided for @backTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backTooltip;

  /// No description provided for @exitTooltip.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exitTooltip;

  /// No description provided for @completeAndSaveGoal.
  ///
  /// In en, this message translates to:
  /// **'Complete & Save Goal'**
  String get completeAndSaveGoal;

  /// No description provided for @winbackExclusiveOffer.
  ///
  /// In en, this message translates to:
  /// **'🔥 EXCLUSIVE OFFER'**
  String get winbackExclusiveOffer;

  /// No description provided for @winbackStayTitle.
  ///
  /// In en, this message translates to:
  /// **'Wait! Continue with {price}/year'**
  String winbackStayTitle(String price);

  /// No description provided for @winbackDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Pricing and offer terms are verified directly by the store.'**
  String get winbackDisclaimer;

  /// No description provided for @winbackSubscribeButton.
  ///
  /// In en, this message translates to:
  /// **'Subscribe {price}/year'**
  String winbackSubscribeButton(String price);

  /// No description provided for @winbackDismissButton.
  ///
  /// In en, this message translates to:
  /// **'Dismiss offer'**
  String get winbackDismissButton;

  /// No description provided for @savePremiumToAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Premium to your account'**
  String get savePremiumToAccountTitle;

  /// No description provided for @savePremiumToAccountDesc.
  ///
  /// In en, this message translates to:
  /// **'Sign in once to verify transactions and sync your personalized plan.'**
  String get savePremiumToAccountDesc;

  /// No description provided for @signInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign in failed.'**
  String get signInFailed;

  /// No description provided for @dailyRecapTitle.
  ///
  /// In en, this message translates to:
  /// **'End of Day Recap'**
  String get dailyRecapTitle;

  /// No description provided for @recapReadyAfterTime.
  ///
  /// In en, this message translates to:
  /// **'Recap will be ready after 22:00, once you have scan data today.'**
  String get recapReadyAfterTime;

  /// No description provided for @todayRecap.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Recap'**
  String get todayRecap;

  /// No description provided for @mealsLoggedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} meals logged'**
  String mealsLoggedCount(int count);

  /// No description provided for @consumedToday.
  ///
  /// In en, this message translates to:
  /// **'consumed today'**
  String get consumedToday;

  /// No description provided for @targetCaloProgress.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of {target} kcal goal'**
  String targetCaloProgress(String percent, int target);

  /// No description provided for @aiReview.
  ///
  /// In en, this message translates to:
  /// **'AI Review'**
  String get aiReview;

  /// No description provided for @tomorrowTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Tip for tomorrow'**
  String get tomorrowTipTitle;

  /// No description provided for @finishDayButton.
  ///
  /// In en, this message translates to:
  /// **'Complete Day'**
  String get finishDayButton;

  /// No description provided for @reportButton.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get reportButton;

  /// No description provided for @likeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Like'**
  String get likeTooltip;

  /// No description provided for @dislikeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Dislike'**
  String get dislikeTooltip;

  /// No description provided for @addCustomFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Add food manually'**
  String get addCustomFoodTitle;

  /// No description provided for @foodNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Food name'**
  String get foodNameLabel;

  /// No description provided for @foodNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter food name...'**
  String get foodNameHint;

  /// No description provided for @caloriePer100gLabel.
  ///
  /// In en, this message translates to:
  /// **'Calories (kcal / 100g)'**
  String get caloriePer100gLabel;

  /// No description provided for @addNow.
  ///
  /// In en, this message translates to:
  /// **'Add now'**
  String get addNow;

  /// No description provided for @logFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'Log food'**
  String get logFoodTitle;

  /// No description provided for @creditsPurchasedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Verified and added scan credits to your account.'**
  String get creditsPurchasedSuccess;

  /// No description provided for @progressPhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress Photos'**
  String get progressPhotosTitle;

  /// No description provided for @photosCount.
  ///
  /// In en, this message translates to:
  /// **'{count} photos'**
  String photosCount(int count);

  /// No description provided for @creditsCountSuffix.
  ///
  /// In en, this message translates to:
  /// **'{count} credits'**
  String creditsCountSuffix(int count);

  /// No description provided for @quizStepCount.
  ///
  /// In en, this message translates to:
  /// **'Step {current} / 3'**
  String quizStepCount(int current);

  /// No description provided for @quizMealPatternTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Daily Meals'**
  String get quizMealPatternTitle;

  /// No description provided for @quizMealPatternDesc.
  ///
  /// In en, this message translates to:
  /// **'How many meals do you want to split your daily calories into?'**
  String get quizMealPatternDesc;

  /// No description provided for @quizMealPattern3Title.
  ///
  /// In en, this message translates to:
  /// **'3 Main Meals'**
  String get quizMealPattern3Title;

  /// No description provided for @quizMealPattern3Desc.
  ///
  /// In en, this message translates to:
  /// **'Standard Breakfast - Lunch - Dinner, easy to manage'**
  String get quizMealPattern3Desc;

  /// No description provided for @quizMealPattern3SnackTitle.
  ///
  /// In en, this message translates to:
  /// **'3 Main Meals + 1 Snack'**
  String get quizMealPattern3SnackTitle;

  /// No description provided for @quizMealPattern3SnackDesc.
  ///
  /// In en, this message translates to:
  /// **'Includes an afternoon light snack to avoid hunger'**
  String get quizMealPattern3SnackDesc;

  /// No description provided for @quizMealPatternIFTitle.
  ///
  /// In en, this message translates to:
  /// **'2 Main Meals (Intermittent Fasting)'**
  String get quizMealPatternIFTitle;

  /// No description provided for @quizMealPatternIFDesc.
  ///
  /// In en, this message translates to:
  /// **'Follows 16:8 intermittent fasting schedule'**
  String get quizMealPatternIFDesc;

  /// No description provided for @quizMealPatternSmallTitle.
  ///
  /// In en, this message translates to:
  /// **'4 - 5 Small Meals'**
  String get quizMealPatternSmallTitle;

  /// No description provided for @quizMealPatternSmallDesc.
  ///
  /// In en, this message translates to:
  /// **'Distributes energy evenly throughout the day'**
  String get quizMealPatternSmallDesc;

  /// No description provided for @quizVarietyTitle.
  ///
  /// In en, this message translates to:
  /// **'Menu Flexibility'**
  String get quizVarietyTitle;

  /// No description provided for @quizVarietyDesc.
  ///
  /// In en, this message translates to:
  /// **'How do you prefer your meal suggestions?'**
  String get quizVarietyDesc;

  /// No description provided for @quizVarietySimpleTitle.
  ///
  /// In en, this message translates to:
  /// **'Simple Repetition'**
  String get quizVarietySimpleTitle;

  /// No description provided for @quizVarietySimpleDesc.
  ///
  /// In en, this message translates to:
  /// **'Cook once, eat 2-3 meals, save time'**
  String get quizVarietySimpleDesc;

  /// No description provided for @quizVarietyRotateTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Variety'**
  String get quizVarietyRotateTitle;

  /// No description provided for @quizVarietyRotateDesc.
  ///
  /// In en, this message translates to:
  /// **'Fresh menu every day, keep meals interesting'**
  String get quizVarietyRotateDesc;

  /// No description provided for @quizVarietyLocalTitle.
  ///
  /// In en, this message translates to:
  /// **'Local & Asian Cuisine'**
  String get quizVarietyLocalTitle;

  /// No description provided for @quizVarietyLocalDesc.
  ///
  /// In en, this message translates to:
  /// **'Ingredients easily found in local markets & stores'**
  String get quizVarietyLocalDesc;

  /// No description provided for @quizPriorityTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Eating Goals'**
  String get quizPriorityTitle;

  /// No description provided for @quizPriorityDesc.
  ///
  /// In en, this message translates to:
  /// **'What do you want to prioritize in your nutrition plan?'**
  String get quizPriorityDesc;

  /// No description provided for @quizOptSatietyTitle.
  ///
  /// In en, this message translates to:
  /// **'Long Satiety, Low Calorie'**
  String get quizOptSatietyTitle;

  /// No description provided for @quizOptSatietyDesc.
  ///
  /// In en, this message translates to:
  /// **'High protein, veggies and low-oil dishes to sustain calorie deficit'**
  String get quizOptSatietyDesc;

  /// No description provided for @quizOptCalorieFitTitle.
  ///
  /// In en, this message translates to:
  /// **'Match Remaining Calories'**
  String get quizOptCalorieFitTitle;

  /// No description provided for @quizOptCalorieFitDesc.
  ///
  /// In en, this message translates to:
  /// **'Select portions closely matched to your meal budget'**
  String get quizOptCalorieFitDesc;

  /// No description provided for @quizOptSmartSwapTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Food Swaps'**
  String get quizOptSmartSwapTitle;

  /// No description provided for @quizOptSmartSwapDesc.
  ///
  /// In en, this message translates to:
  /// **'Suggest lighter meals when you ate a bit heavy earlier'**
  String get quizOptSmartSwapDesc;

  /// No description provided for @quizOptHighProteinTitle.
  ///
  /// In en, this message translates to:
  /// **'High Protein, Lean'**
  String get quizOptHighProteinTitle;

  /// No description provided for @quizOptHighProteinDesc.
  ///
  /// In en, this message translates to:
  /// **'Focus on lean protein to support muscle growth without excess fat'**
  String get quizOptHighProteinDesc;

  /// No description provided for @quizOptTrainingFuelTitle.
  ///
  /// In en, this message translates to:
  /// **'Training Fuel & Recovery'**
  String get quizOptTrainingFuelTitle;

  /// No description provided for @quizOptTrainingFuelDesc.
  ///
  /// In en, this message translates to:
  /// **'Balanced protein and carbs around workouts'**
  String get quizOptTrainingFuelDesc;

  /// No description provided for @quizOptCalorieSurplusTitle.
  ///
  /// In en, this message translates to:
  /// **'Healthy Calorie Surplus'**
  String get quizOptCalorieSurplusTitle;

  /// No description provided for @quizOptCalorieSurplusDesc.
  ///
  /// In en, this message translates to:
  /// **'Easy-to-eat meal breakdown to hit your daily surplus target'**
  String get quizOptCalorieSurplusDesc;

  /// No description provided for @quizOptBalancedMacrosTitle.
  ///
  /// In en, this message translates to:
  /// **'Balanced Macros'**
  String get quizOptBalancedMacrosTitle;

  /// No description provided for @quizOptBalancedMacrosDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep protein, carbs and fats consistent every day'**
  String get quizOptBalancedMacrosDesc;

  /// No description provided for @quizOptWeightStabilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight Stability'**
  String get quizOptWeightStabilityTitle;

  /// No description provided for @quizOptWeightStabilityDesc.
  ///
  /// In en, this message translates to:
  /// **'Target meals matching your current maintenance calories'**
  String get quizOptWeightStabilityDesc;

  /// No description provided for @quizOptFlexibleWeekendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Flexible Weekends'**
  String get quizOptFlexibleWeekendsTitle;

  /// No description provided for @quizOptFlexibleWeekendsDesc.
  ///
  /// In en, this message translates to:
  /// **'Rebalance your intake after enjoying a social meal'**
  String get quizOptFlexibleWeekendsDesc;

  /// No description provided for @quizSyncAnswersLater.
  ///
  /// In en, this message translates to:
  /// **'Continue, sync answers later'**
  String get quizSyncAnswersLater;

  /// No description provided for @quizCompleteAndGenerateMenu.
  ///
  /// In en, this message translates to:
  /// **'Complete & Create Menu'**
  String get quizCompleteAndGenerateMenu;

  /// No description provided for @quizSettingUpMenu.
  ///
  /// In en, this message translates to:
  /// **'CalGo is building your menu...'**
  String get quizSettingUpMenu;

  /// No description provided for @quizPersonalizingCalories.
  ///
  /// In en, this message translates to:
  /// **'Personalizing calories and the most suitable meals for you'**
  String get quizPersonalizingCalories;

  /// No description provided for @quizFinalizingSetup.
  ///
  /// In en, this message translates to:
  /// **'Finalizing setup'**
  String get quizFinalizingSetup;

  /// No description provided for @searchFoodOrIngredientsHint.
  ///
  /// In en, this message translates to:
  /// **'Search food or ingredients...'**
  String get searchFoodOrIngredientsHint;

  /// No description provided for @searchResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Search Results'**
  String get searchResultsTitle;

  /// No description provided for @searchingInProgress.
  ///
  /// In en, this message translates to:
  /// **'Searching...'**
  String get searchingInProgress;

  /// No description provided for @nutritionServerConnectError.
  ///
  /// In en, this message translates to:
  /// **'Cannot connect to nutrition server.'**
  String get nutritionServerConnectError;

  /// No description provided for @planReadySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stay on track to reach your goal'**
  String get planReadySubtitle;

  /// No description provided for @perMonthText.
  ///
  /// In en, this message translates to:
  /// **'per month'**
  String get perMonthText;

  /// No description provided for @planMonthsNote.
  ///
  /// In en, this message translates to:
  /// **'{months} mo • {price}'**
  String planMonthsNote(int months, String price);

  /// No description provided for @planBenefitScans.
  ///
  /// In en, this message translates to:
  /// **'Unlimited AI food scans'**
  String get planBenefitScans;

  /// No description provided for @planBenefitSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Personalized meal suggestions'**
  String get planBenefitSuggestions;

  /// No description provided for @planBenefitMacros.
  ///
  /// In en, this message translates to:
  /// **'Automatic calorie & macro tracking'**
  String get planBenefitMacros;

  /// No description provided for @planBenefitProgress.
  ///
  /// In en, this message translates to:
  /// **'Daily progress tracking'**
  String get planBenefitProgress;

  /// No description provided for @spinWheelTitle.
  ///
  /// In en, this message translates to:
  /// **'Spin the wheel and claim\nyour discount'**
  String get spinWheelTitle;

  /// No description provided for @spinWheelBtn.
  ///
  /// In en, this message translates to:
  /// **'Spin'**
  String get spinWheelBtn;

  /// No description provided for @oneTimeOfferTitle.
  ///
  /// In en, this message translates to:
  /// **'Your one-time offer'**
  String get oneTimeOfferTitle;

  /// No description provided for @oneTimeOfferSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Once you close your one-time offer, it’s gone!'**
  String get oneTimeOfferSubtitle;

  /// No description provided for @savePercentTag.
  ///
  /// In en, this message translates to:
  /// **'SAVE {percent}%'**
  String savePercentTag(int percent);

  /// No description provided for @offPercentHeader.
  ///
  /// In en, this message translates to:
  /// **'{percent}% OFF'**
  String offPercentHeader(int percent);

  /// No description provided for @claimOfferBtn.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get claimOfferBtn;

  /// No description provided for @potentialMotivationTitle.
  ///
  /// In en, this message translates to:
  /// **'You have great\npotential to crush\nyour goal'**
  String get potentialMotivationTitle;

  /// No description provided for @weightTransitionTitle.
  ///
  /// In en, this message translates to:
  /// **'Your weight transition'**
  String get weightTransitionTitle;

  /// No description provided for @weightTransitionDesc.
  ///
  /// In en, this message translates to:
  /// **'Weight change takes time. Consistency in the early weeks matters most'**
  String get weightTransitionDesc;

  /// No description provided for @days3.
  ///
  /// In en, this message translates to:
  /// **'3 Days'**
  String get days3;

  /// No description provided for @days7.
  ///
  /// In en, this message translates to:
  /// **'7 Days'**
  String get days7;

  /// No description provided for @days30.
  ///
  /// In en, this message translates to:
  /// **'30 Days'**
  String get days30;

  /// No description provided for @analysisGreeting.
  ///
  /// In en, this message translates to:
  /// **'Welcome to CalGo'**
  String get analysisGreeting;

  /// No description provided for @rateAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you enjoy CalGo?'**
  String get rateAppTitle;

  /// No description provided for @rateAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap a star to rate on the App Store.'**
  String get rateAppSubtitle;

  /// No description provided for @rateAppSubtitleAndroid.
  ///
  /// In en, this message translates to:
  /// **'Tap a star to rate on Google Play.'**
  String get rateAppSubtitleAndroid;

  /// No description provided for @rateAppSubmit.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rateAppSubmit;

  /// No description provided for @rateAppLater.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get rateAppLater;

  /// No description provided for @stayOnTrackTitle.
  ///
  /// In en, this message translates to:
  /// **'Designed to help you\nstay on track'**
  String get stayOnTrackTitle;

  /// No description provided for @weightTrendTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight trend'**
  String get weightTrendTitle;

  /// No description provided for @withoutPlanLabel.
  ///
  /// In en, this message translates to:
  /// **'Without a plan'**
  String get withoutPlanLabel;

  /// No description provided for @month1.
  ///
  /// In en, this message translates to:
  /// **'Month 1'**
  String get month1;

  /// No description provided for @month6.
  ///
  /// In en, this message translates to:
  /// **'Month 6'**
  String get month6;

  /// No description provided for @stayOnTrackDesc.
  ///
  /// In en, this message translates to:
  /// **'Track your habits and stay consistent over time.'**
  String get stayOnTrackDesc;

  /// No description provided for @paceHeadline.
  ///
  /// In en, this message translates to:
  /// **'How fast do you\nwant to reach your\ngoal?'**
  String get paceHeadline;

  /// No description provided for @paceSpeedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Weight loss speed per week'**
  String get paceSpeedSubtitle;

  /// No description provided for @paceSpeedSubtitleGain.
  ///
  /// In en, this message translates to:
  /// **'Weight gain speed per week'**
  String get paceSpeedSubtitleGain;

  /// No description provided for @paceSpeedSubtitleMaintain.
  ///
  /// In en, this message translates to:
  /// **'Target maintenance pace'**
  String get paceSpeedSubtitleMaintain;

  /// No description provided for @pacePaceSlow.
  ///
  /// In en, this message translates to:
  /// **'Slow'**
  String get pacePaceSlow;

  /// No description provided for @pacePaceRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get pacePaceRecommended;

  /// No description provided for @pacePaceFast.
  ///
  /// In en, this message translates to:
  /// **'Fast'**
  String get pacePaceFast;

  /// No description provided for @pacePaceMax.
  ///
  /// In en, this message translates to:
  /// **'Aggressive'**
  String get pacePaceMax;

  /// No description provided for @reachGoalInMonths.
  ///
  /// In en, this message translates to:
  /// **'You should reach your goal in {time}'**
  String reachGoalInMonths(String time);

  /// No description provided for @reachGoalBalancedDesc.
  ///
  /// In en, this message translates to:
  /// **'This is the most balanced pace, motivating and ideal for most users.'**
  String get reachGoalBalancedDesc;

  /// No description provided for @reachGoalSlowDesc.
  ///
  /// In en, this message translates to:
  /// **'A steady, gentle pace that is easiest to sustain long-term.'**
  String get reachGoalSlowDesc;

  /// No description provided for @reachGoalFastDesc.
  ///
  /// In en, this message translates to:
  /// **'A fast, ambitious pace requiring strict discipline and commitment.'**
  String get reachGoalFastDesc;

  /// No description provided for @dailyCalorieGoalText.
  ///
  /// In en, this message translates to:
  /// **'Daily calorie goal: {calories} cal'**
  String dailyCalorieGoalText(int calories);

  /// No description provided for @paywallHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Reach your goals faster\nwith CalGo Pro'**
  String get paywallHeroTitle;

  /// No description provided for @paywallHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlimited AI food scanning & personalized macro tracking.'**
  String get paywallHeroSubtitle;

  /// No description provided for @widgetsSection.
  ///
  /// In en, this message translates to:
  /// **'Widgets'**
  String get widgetsSection;

  /// No description provided for @howToAddWidget.
  ///
  /// In en, this message translates to:
  /// **'How to add?'**
  String get howToAddWidget;

  /// No description provided for @scanFood.
  ///
  /// In en, this message translates to:
  /// **'Scan Food'**
  String get scanFood;

  /// No description provided for @barcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get barcode;

  /// No description provided for @liveActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Live Lock Screen Activity'**
  String get liveActivityTitle;

  /// No description provided for @liveActivityPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Do you want to continue allowing Live Activities from CalGo?'**
  String get liveActivityPromptTitle;

  /// No description provided for @liveActivityPromptDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep CalGo on your lock screen to quickly log meals and track calories.'**
  String get liveActivityPromptDesc;

  /// No description provided for @alwaysAllow.
  ///
  /// In en, this message translates to:
  /// **'Always Allow'**
  String get alwaysAllow;

  /// No description provided for @deny.
  ///
  /// In en, this message translates to:
  /// **'Deny'**
  String get deny;

  /// No description provided for @howToAddTitle.
  ///
  /// In en, this message translates to:
  /// **'How to Add Widgets'**
  String get howToAddTitle;

  /// No description provided for @howToAddIosGuide.
  ///
  /// In en, this message translates to:
  /// **'iOS: Touch and hold an empty area on your Lock Screen or Home Screen -> tap Customize/Add (+) -> choose CalGo.'**
  String get howToAddIosGuide;

  /// No description provided for @howToAddAndroidGuide.
  ///
  /// In en, this message translates to:
  /// **'Android: Touch and hold an empty space on your Home Screen -> tap Widgets -> find and add CalGo.'**
  String get howToAddAndroidGuide;

  /// No description provided for @howToAddIosStep1.
  ///
  /// In en, this message translates to:
  /// **'Touch & hold empty space on Home Screen or Lock Screen until apps jiggle.'**
  String get howToAddIosStep1;

  /// No description provided for @howToAddIosStep2.
  ///
  /// In en, this message translates to:
  /// **'Tap the (+) Add button in the top corner (or Customize on Lock Screen).'**
  String get howToAddIosStep2;

  /// No description provided for @howToAddIosStep3.
  ///
  /// In en, this message translates to:
  /// **'Search or select CalGo, choose your widget size, and tap Add Widget.'**
  String get howToAddIosStep3;

  /// No description provided for @howToAddAndroidStep1.
  ///
  /// In en, this message translates to:
  /// **'Touch & hold an empty area on your Home Screen.'**
  String get howToAddAndroidStep1;

  /// No description provided for @howToAddAndroidStep2.
  ///
  /// In en, this message translates to:
  /// **'Tap Widgets in the menu that pops up.'**
  String get howToAddAndroidStep2;

  /// No description provided for @howToAddAndroidStep3.
  ///
  /// In en, this message translates to:
  /// **'Find CalGo, drag and drop the widget onto your screen.'**
  String get howToAddAndroidStep3;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'Snap a meal photo,\nknow calories instantly'**
  String get heroTitle;

  /// No description provided for @aiScanStep1.
  ///
  /// In en, this message translates to:
  /// **'Identifying food...'**
  String get aiScanStep1;

  /// No description provided for @aiScanStep2.
  ///
  /// In en, this message translates to:
  /// **'Food detected'**
  String get aiScanStep2;

  /// No description provided for @aiScanStep3.
  ///
  /// In en, this message translates to:
  /// **'Analyzing ingredients...'**
  String get aiScanStep3;

  /// No description provided for @aiScanStep4.
  ///
  /// In en, this message translates to:
  /// **'Estimating nutritional value...'**
  String get aiScanStep4;

  /// No description provided for @aiScanStep5.
  ///
  /// In en, this message translates to:
  /// **'Calculating calories...'**
  String get aiScanStep5;

  /// No description provided for @noNewDataTag.
  ///
  /// In en, this message translates to:
  /// **'Waiting for new data'**
  String get noNewDataTag;

  /// No description provided for @fiberLabel.
  ///
  /// In en, this message translates to:
  /// **'Fiber'**
  String get fiberLabel;

  /// No description provided for @sugarLabel.
  ///
  /// In en, this message translates to:
  /// **'Sugar'**
  String get sugarLabel;

  /// No description provided for @sodiumLabel.
  ///
  /// In en, this message translates to:
  /// **'Sodium'**
  String get sodiumLabel;

  /// No description provided for @fatsLabel.
  ///
  /// In en, this message translates to:
  /// **'Fats'**
  String get fatsLabel;

  /// No description provided for @healthScoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Health Score'**
  String get healthScoreTitle;

  /// No description provided for @healthScoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'CalGo estimate from logged protein, fiber and sugar; not a medical score.'**
  String get healthScoreSubtitle;

  /// No description provided for @bodyVitalityTitle.
  ///
  /// In en, this message translates to:
  /// **'Nutrition indicators'**
  String get bodyVitalityTitle;

  /// No description provided for @fourMetricsCount.
  ///
  /// In en, this message translates to:
  /// **'4 metrics'**
  String get fourMetricsCount;

  /// No description provided for @vitalityEnergyTitle.
  ///
  /// In en, this message translates to:
  /// **'Calorie & carb progress'**
  String get vitalityEnergyTitle;

  /// No description provided for @vitalityEnergyDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Calorie & carb progress'**
  String get vitalityEnergyDetailTitle;

  /// No description provided for @vitalityEnergyDetailDesc.
  ///
  /// In en, this message translates to:
  /// **'CalGo compares logged calories and carbs with personal targets and subtracts points for sugar above its target. This does not measure alertness or blood glucose.'**
  String get vitalityEnergyDetailDesc;

  /// No description provided for @vitalityEnergyDetailSource.
  ///
  /// In en, this message translates to:
  /// **'Reference: WHO — Healthy diet'**
  String get vitalityEnergyDetailSource;

  /// No description provided for @vitalitySatietyTitle.
  ///
  /// In en, this message translates to:
  /// **'Protein & fiber progress'**
  String get vitalitySatietyTitle;

  /// No description provided for @vitalitySatietyDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Protein & fiber progress'**
  String get vitalitySatietyDetailTitle;

  /// No description provided for @vitalitySatietyDetailDesc.
  ///
  /// In en, this message translates to:
  /// **'CalGo combines logged protein and fiber relative to personal targets. This score does not measure fullness or hormones.'**
  String get vitalitySatietyDetailDesc;

  /// No description provided for @vitalitySatietyDetailSource.
  ///
  /// In en, this message translates to:
  /// **'Reference: Dietary Reference Intakes'**
  String get vitalitySatietyDetailSource;

  /// No description provided for @vitalityRecoveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Protein & fat balance'**
  String get vitalityRecoveryTitle;

  /// No description provided for @vitalityRecoveryDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Protein & fat balance'**
  String get vitalityRecoveryDetailTitle;

  /// No description provided for @vitalityRecoveryDetailDesc.
  ///
  /// In en, this message translates to:
  /// **'CalGo combines protein progress with how close total fat intake is to its target. This does not measure heart health or muscle recovery.'**
  String get vitalityRecoveryDetailDesc;

  /// No description provided for @vitalityRecoveryDetailSource.
  ///
  /// In en, this message translates to:
  /// **'Reference: Dietary Reference Intakes'**
  String get vitalityRecoveryDetailSource;

  /// No description provided for @vitalityBalanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Sodium intake'**
  String get vitalityBalanceTitle;

  /// No description provided for @vitalityBalanceDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Sodium intake'**
  String get vitalityBalanceDetailTitle;

  /// No description provided for @vitalityBalanceDetailDesc.
  ///
  /// In en, this message translates to:
  /// **'CalGo compares logged sodium with the WHO 2,000 mg/day reference. This does not measure hydration or electrolyte balance.'**
  String get vitalityBalanceDetailDesc;

  /// No description provided for @vitalityBalanceDetailSource.
  ///
  /// In en, this message translates to:
  /// **'Source: WHO Sodium Guideline'**
  String get vitalityBalanceDetailSource;

  /// No description provided for @fiberDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Dietary Fiber'**
  String get fiberDetailTitle;

  /// No description provided for @fiberDetailDesc.
  ///
  /// In en, this message translates to:
  /// **'Supports healthy gut microbiome and slows sugar absorption into the bloodstream.'**
  String get fiberDetailDesc;

  /// No description provided for @fiberDetailSource.
  ///
  /// In en, this message translates to:
  /// **'Source: Dietary Reference Intakes — fiber'**
  String get fiberDetailSource;

  /// No description provided for @sugarDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Logged sugars'**
  String get sugarDetailTitle;

  /// No description provided for @sugarDetailDesc.
  ///
  /// In en, this message translates to:
  /// **'WHO guidance concerns free sugars. CalGo logs total sugars, including naturally occurring sugars, so this comparison is approximate.'**
  String get sugarDetailDesc;

  /// No description provided for @sugarDetailSource.
  ///
  /// In en, this message translates to:
  /// **'Source: WHO Guideline on Sugars intake for adults'**
  String get sugarDetailSource;

  /// No description provided for @sodiumDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Sodium'**
  String get sodiumDetailTitle;

  /// No description provided for @sodiumDetailDesc.
  ///
  /// In en, this message translates to:
  /// **'Limiting sodium under 2,000 mg/day helps prevent hypertension and water retention.'**
  String get sodiumDetailDesc;

  /// No description provided for @sodiumDetailSource.
  ///
  /// In en, this message translates to:
  /// **'Source: WHO Sodium Intake Guideline'**
  String get sodiumDetailSource;

  /// No description provided for @healthScoreDetailDesc.
  ///
  /// In en, this message translates to:
  /// **'CalGo internal score based on protein, fiber and sugar relative to goals; not Nutri-Score.'**
  String get healthScoreDetailDesc;

  /// No description provided for @healthScoreSource.
  ///
  /// In en, this message translates to:
  /// **'Reference: WHO — Healthy diet'**
  String get healthScoreSource;

  /// No description provided for @nutritionBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'NUTRITION BREAKDOWN'**
  String get nutritionBreakdownTitle;

  /// No description provided for @intakeConsumedLabel.
  ///
  /// In en, this message translates to:
  /// **'Consumed'**
  String get intakeConsumedLabel;

  /// No description provided for @dailyGoalLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily Goal'**
  String get dailyGoalLabel;

  /// No description provided for @safeLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Safe Limit'**
  String get safeLimitLabel;

  /// No description provided for @maxRecommendedLabel.
  ///
  /// In en, this message translates to:
  /// **'Max Recommended'**
  String get maxRecommendedLabel;

  /// No description provided for @proteinBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Protein balance'**
  String get proteinBalanceLabel;

  /// No description provided for @fiberQualityLabel.
  ///
  /// In en, this message translates to:
  /// **'Dietary fiber'**
  String get fiberQualityLabel;

  /// No description provided for @freeSugarControlLabel.
  ///
  /// In en, this message translates to:
  /// **'Logged sugars'**
  String get freeSugarControlLabel;

  /// No description provided for @complexCarbRatioLabel.
  ///
  /// In en, this message translates to:
  /// **'Complex carbs'**
  String get complexCarbRatioLabel;

  /// No description provided for @complexCarbRatioValue.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get complexCarbRatioValue;

  /// No description provided for @simpleSugarIntakeLabel.
  ///
  /// In en, this message translates to:
  /// **'Simple sugars'**
  String get simpleSugarIntakeLabel;

  /// No description provided for @whoLimit50g.
  ///
  /// In en, this message translates to:
  /// **'Under WHO 50g limit'**
  String get whoLimit50g;

  /// No description provided for @totalProteinLoggedLabel.
  ///
  /// In en, this message translates to:
  /// **'Total protein'**
  String get totalProteinLoggedLabel;

  /// No description provided for @standardMetLabel.
  ///
  /// In en, this message translates to:
  /// **'Met standard'**
  String get standardMetLabel;

  /// No description provided for @totalFiberLoggedLabel.
  ///
  /// In en, this message translates to:
  /// **'Total fiber'**
  String get totalFiberLoggedLabel;

  /// No description provided for @freeSugarRatioLabel.
  ///
  /// In en, this message translates to:
  /// **'Free sugar ratio'**
  String get freeSugarRatioLabel;

  /// No description provided for @freeSugarRatioValue.
  ///
  /// In en, this message translates to:
  /// **'Low (steady energy)'**
  String get freeSugarRatioValue;

  /// No description provided for @dietaryFiberIntakeLabel.
  ///
  /// In en, this message translates to:
  /// **'Dietary fiber'**
  String get dietaryFiberIntakeLabel;

  /// No description provided for @satFatControlLabel.
  ///
  /// In en, this message translates to:
  /// **'Saturated fat'**
  String get satFatControlLabel;

  /// No description provided for @satFatControlValue.
  ///
  /// In en, this message translates to:
  /// **'Controlled (<10% kcal)'**
  String get satFatControlValue;

  /// No description provided for @sodiumConsumedLabel.
  ///
  /// In en, this message translates to:
  /// **'Sodium consumed'**
  String get sodiumConsumedLabel;

  /// No description provided for @dishNutrientsDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Dish Micronutrients & Vitality'**
  String get dishNutrientsDetailTitle;

  /// No description provided for @dishNutrientsDetailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'6 micronutrients & energy metabolism'**
  String get dishNutrientsDetailSubtitle;

  /// No description provided for @dishMicronutrientsHeader.
  ///
  /// In en, this message translates to:
  /// **'6 Micronutrient Indicators'**
  String get dishMicronutrientsHeader;

  /// No description provided for @dishMicronutrientsCount.
  ///
  /// In en, this message translates to:
  /// **'6 metrics'**
  String get dishMicronutrientsCount;

  /// No description provided for @calciumLabel.
  ///
  /// In en, this message translates to:
  /// **'Calcium'**
  String get calciumLabel;

  /// No description provided for @ironLabel.
  ///
  /// In en, this message translates to:
  /// **'Iron'**
  String get ironLabel;

  /// No description provided for @potassiumLabel.
  ///
  /// In en, this message translates to:
  /// **'Potassium'**
  String get potassiumLabel;

  /// No description provided for @dishVitalityHeader.
  ///
  /// In en, this message translates to:
  /// **'Energy & Body Vitality'**
  String get dishVitalityHeader;

  /// No description provided for @dishVitalityFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus & Balance'**
  String get dishVitalityFocus;

  /// No description provided for @unlockPremiumNutrientsTitle.
  ///
  /// In en, this message translates to:
  /// **'Cal AI Premium Feature'**
  String get unlockPremiumNutrientsTitle;

  /// No description provided for @unlockPremiumNutrientsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock detailed 6 micronutrients and energy vitality for meals.'**
  String get unlockPremiumNutrientsSubtitle;

  /// No description provided for @equivalentLabel.
  ///
  /// In en, this message translates to:
  /// **'equivalent'**
  String get equivalentLabel;

  /// No description provided for @perYearText.
  ///
  /// In en, this message translates to:
  /// **'per year'**
  String get perYearText;

  /// No description provided for @billedWeeklyNote.
  ///
  /// In en, this message translates to:
  /// **'Billed weekly'**
  String get billedWeeklyNote;

  /// No description provided for @billedMonthlyNote.
  ///
  /// In en, this message translates to:
  /// **'Billed monthly'**
  String get billedMonthlyNote;

  /// No description provided for @billedYearlyNote.
  ///
  /// In en, this message translates to:
  /// **'Billed annually'**
  String get billedYearlyNote;

  /// No description provided for @iosAutoRenewTermsYearly.
  ///
  /// In en, this message translates to:
  /// **'Billed as {price}/year. Auto-renews annually. Cancel anytime in App Store Settings.'**
  String iosAutoRenewTermsYearly(String price);

  /// No description provided for @iosAutoRenewTermsTrial.
  ///
  /// In en, this message translates to:
  /// **'7 days free, then {price}/year. Auto-renews. Cancel anytime in App Store Settings.'**
  String iosAutoRenewTermsTrial(String price);

  /// No description provided for @iosAutoRenewTermsWeekly.
  ///
  /// In en, this message translates to:
  /// **'Billed as {price}/week. Auto-renews weekly. Cancel anytime in App Store Settings.'**
  String iosAutoRenewTermsWeekly(String price);

  /// No description provided for @iosAutoRenewTermsMonthly.
  ///
  /// In en, this message translates to:
  /// **'Billed as {price}/month. Auto-renews monthly. Cancel anytime in App Store Settings.'**
  String iosAutoRenewTermsMonthly(String price);

  /// No description provided for @bmiReferenceSource.
  ///
  /// In en, this message translates to:
  /// **'Source: WHO — Obesity and overweight'**
  String get bmiReferenceSource;

  /// No description provided for @bmiAdultOnlyDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Adult standard (age 18+). Not applicable for children and teens.'**
  String get bmiAdultOnlyDisclaimer;

  /// No description provided for @bmiAdultOnlyShort.
  ///
  /// In en, this message translates to:
  /// **'Adults 18+'**
  String get bmiAdultOnlyShort;

  /// No description provided for @startFreeTrialBtn.
  ///
  /// In en, this message translates to:
  /// **'Start Free Trial & Subscribe'**
  String get startFreeTrialBtn;

  /// No description provided for @medicalDisclaimerNote.
  ///
  /// In en, this message translates to:
  /// **'CalGo provides nutrition and calorie estimates for informational purposes only and does not provide medical advice. Consult a healthcare professional before starting any diet plan.'**
  String get medicalDisclaimerNote;

  /// No description provided for @calculationSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sources and calculation'**
  String get calculationSourcesTitle;

  /// No description provided for @calorieCalculationNote.
  ///
  /// In en, this message translates to:
  /// **'CalGo estimates resting energy with Mifflin–St Jeor, applies an activity factor, then adjusts for the selected weight goal. The exact calorie and macro targets are CalGo estimates; weight change is not guaranteed.'**
  String get calorieCalculationNote;

  /// No description provided for @nutrientCalculationNote.
  ///
  /// In en, this message translates to:
  /// **'Macro and fiber reference ranges come from Dietary Reference Intakes. Sugar and sodium limits refer to WHO guidance. CalGo combines these into its own targets and scores. WHO sugar guidance applies to free sugars, while CalGo tracks total sugars; that comparison is approximate.'**
  String get nutrientCalculationNote;

  /// No description provided for @exerciseCalculationNote.
  ///
  /// In en, this message translates to:
  /// **'Active calories are estimated from MET, body weight and duration; actual energy use varies.'**
  String get exerciseCalculationNote;

  /// No description provided for @foodCalculationNote.
  ///
  /// In en, this message translates to:
  /// **'Food values are AI estimates from your photo or entered amounts. These links explain nutrient guidance, not the measured composition of this meal. Check quantities and labels. Percentages use general app benchmarks and may differ from your personal needs.'**
  String get foodCalculationNote;

  /// No description provided for @sourceMifflin.
  ///
  /// In en, this message translates to:
  /// **'Mifflin et al. — resting energy equation'**
  String get sourceMifflin;

  /// No description provided for @sourceCdcWeight.
  ///
  /// In en, this message translates to:
  /// **'CDC — gradual weight loss'**
  String get sourceCdcWeight;

  /// No description provided for @sourceMacroDri.
  ///
  /// In en, this message translates to:
  /// **'Dietary Reference Intakes — macros and fiber'**
  String get sourceMacroDri;

  /// No description provided for @sourceWhoDiet.
  ///
  /// In en, this message translates to:
  /// **'WHO — healthy diet'**
  String get sourceWhoDiet;

  /// No description provided for @sourceActivityCompendium.
  ///
  /// In en, this message translates to:
  /// **'2024 Adult Compendium — MET values'**
  String get sourceActivityCompendium;

  /// No description provided for @bmiAsianReferenceSource.
  ///
  /// In en, this message translates to:
  /// **'Source: WHO Expert Consultation — Asian BMI (2004)'**
  String get bmiAsianReferenceSource;

  /// No description provided for @paceCalculationNote.
  ///
  /// In en, this message translates to:
  /// **'CDC describes gradual loss of about 1–2 lb (0.5–1 kg) per week. This slider is a CalGo planning estimate, not a prediction.'**
  String get paceCalculationNote;

  /// No description provided for @sourceMineralDri.
  ///
  /// In en, this message translates to:
  /// **'Dietary Reference Intakes — minerals'**
  String get sourceMineralDri;

  /// No description provided for @sourceActivityFactor.
  ///
  /// In en, this message translates to:
  /// **'FAO/WHO — Energy requirements & activity factors'**
  String get sourceActivityFactor;

  /// No description provided for @activityGuidanceNote.
  ///
  /// In en, this message translates to:
  /// **'Workout days are CalGo suggestions based on your selected activity level. WHO guidance focuses on total weekly activity, not a fixed number of days.'**
  String get activityGuidanceNote;

  /// No description provided for @sourceWhoActivity.
  ///
  /// In en, this message translates to:
  /// **'WHO — Physical activity'**
  String get sourceWhoActivity;

  /// No description provided for @mealGuidanceSourcesNote.
  ///
  /// In en, this message translates to:
  /// **'Meal suggestions use your remaining app targets and estimated dish values. These sources explain general nutrition guidance, not the composition of a suggested dish. Check portions and labels.'**
  String get mealGuidanceSourcesNote;

  /// No description provided for @weightForecastSourcesNote.
  ///
  /// In en, this message translates to:
  /// **'The timeline uses a fixed 7,700 kcal per kg estimate. NIH explains that real weight change slows as the body adapts; dates are approximate.'**
  String get weightForecastSourcesNote;

  /// No description provided for @sourceNihWeightPlanner.
  ///
  /// In en, this message translates to:
  /// **'NIH — Body Weight Planner'**
  String get sourceNihWeightPlanner;

  /// No description provided for @nutritionSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Scientific & Medical Sources'**
  String get nutritionSourcesTitle;

  /// No description provided for @nutritionSourcesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Formulas and dietary guidelines used in CalGo'**
  String get nutritionSourcesSubtitle;

  /// No description provided for @calorieCalculationSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Calorie Target & BMR'**
  String get calorieCalculationSourceTitle;

  /// No description provided for @calorieCalculationSourceDesc.
  ///
  /// In en, this message translates to:
  /// **'Basal Metabolic Rate is calculated using the Mifflin–St Jeor equation, adjusted with FAO/WHO Physical Activity Level (PAL) factors.'**
  String get calorieCalculationSourceDesc;

  /// No description provided for @macroDistributionSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Macronutrient Distribution'**
  String get macroDistributionSourceTitle;

  /// No description provided for @macroDistributionSourceDesc.
  ///
  /// In en, this message translates to:
  /// **'Protein, carbohydrate, and fat targets follow Acceptable Macronutrient Distribution Ranges (AMDR) from the USDA and Dietary Guidelines for Americans.'**
  String get macroDistributionSourceDesc;

  /// No description provided for @safeWeightRateSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Safe Rate of Weight Change'**
  String get safeWeightRateSourceTitle;

  /// No description provided for @safeWeightRateSourceDesc.
  ///
  /// In en, this message translates to:
  /// **'Calorie deficits are safely capped between 500–1000 kcal/day (0.5–1.0 kg/week) in accordance with CDC and NIH guidelines, with minimum safety floors.'**
  String get safeWeightRateSourceDesc;

  /// No description provided for @mifflinStJeorCitation.
  ///
  /// In en, this message translates to:
  /// **'PubMed: Mifflin et al. — Resting Energy Equation (1990)'**
  String get mifflinStJeorCitation;

  /// No description provided for @faoWhoEnergyCitation.
  ///
  /// In en, this message translates to:
  /// **'FAO/WHO/UNU — Human Energy Requirements & Activity Factors'**
  String get faoWhoEnergyCitation;

  /// No description provided for @usdaDietaryCitation.
  ///
  /// In en, this message translates to:
  /// **'USDA Dietary Guidelines for Americans (Macronutrients)'**
  String get usdaDietaryCitation;

  /// No description provided for @cdcWeightLossCitation.
  ///
  /// In en, this message translates to:
  /// **'CDC — Healthy Weight Loss Guidelines (0.5–1 kg/week)'**
  String get cdcWeightLossCitation;

  /// No description provided for @bmiMicronutrientSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'BMI & Micronutrient Standards'**
  String get bmiMicronutrientSourceTitle;

  /// No description provided for @bmiMicronutrientSourceDesc.
  ///
  /// In en, this message translates to:
  /// **'Body Mass Index classification (18.5–24.9 normal range) and daily micronutrient thresholds (Fiber 14g/1000kcal, Free Sugars <10%, Sodium <2000mg).'**
  String get bmiMicronutrientSourceDesc;

  /// No description provided for @statsOnTrack.
  ///
  /// In en, this message translates to:
  /// **'On track'**
  String get statsOnTrack;

  /// No description provided for @statsNeedsAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Needs adjustment'**
  String get statsNeedsAdjustment;

  /// No description provided for @statsGoalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get statsGoalReached;

  /// No description provided for @statsAdjustmentBody.
  ///
  /// In en, this message translates to:
  /// **'Your current intake does not support a reliable estimate for reaching {target} kg. Keep logging and adjust toward your goal.'**
  String statsAdjustmentBody(String target);

  /// No description provided for @statsNoDataBody.
  ///
  /// In en, this message translates to:
  /// **'Log more weight and nutrition data to start a reliable forecast.'**
  String get statsNoDataBody;

  /// No description provided for @statsCaloriePeriod.
  ///
  /// In en, this message translates to:
  /// **'the past 7-day average'**
  String get statsCaloriePeriod;

  /// No description provided for @statsCaloriePeriodToday.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get statsCaloriePeriodToday;

  /// No description provided for @statsNoCalories.
  ///
  /// In en, this message translates to:
  /// **'No calorie data yet'**
  String get statsNoCalories;

  /// No description provided for @statsSlow.
  ///
  /// In en, this message translates to:
  /// **'Progressing slowly but steadily'**
  String get statsSlow;

  /// No description provided for @statsHighDeficit.
  ///
  /// In en, this message translates to:
  /// **'Calorie deficit is too high'**
  String get statsHighDeficit;

  /// No description provided for @statsHighSurplus.
  ///
  /// In en, this message translates to:
  /// **'Calorie surplus is quite high'**
  String get statsHighSurplus;

  /// No description provided for @statsStalled.
  ///
  /// In en, this message translates to:
  /// **'Progress is currently stalled'**
  String get statsStalled;

  /// No description provided for @statsOpposite.
  ///
  /// In en, this message translates to:
  /// **'Moving away from your goal'**
  String get statsOpposite;

  /// No description provided for @statsGuidanceOnTrack.
  ///
  /// In en, this message translates to:
  /// **'On track'**
  String get statsGuidanceOnTrack;

  /// No description provided for @statsNeedData.
  ///
  /// In en, this message translates to:
  /// **'Need more data'**
  String get statsNeedData;

  /// No description provided for @statsFirstMeal.
  ///
  /// In en, this message translates to:
  /// **'Awaiting 1st meal'**
  String get statsFirstMeal;

  /// No description provided for @statsMinorAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Minor adjustment'**
  String get statsMinorAdjustment;

  /// No description provided for @statsMoreSurplus.
  ///
  /// In en, this message translates to:
  /// **'Need more surplus'**
  String get statsMoreSurplus;

  /// No description provided for @statsBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced body'**
  String get statsBalanced;

  /// No description provided for @statsKeepTracking.
  ///
  /// In en, this message translates to:
  /// **'Keep tracking'**
  String get statsKeepTracking;

  /// No description provided for @statsSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady pace'**
  String get statsSteady;

  /// No description provided for @statsBuilding.
  ///
  /// In en, this message translates to:
  /// **'Building progress'**
  String get statsBuilding;

  /// No description provided for @statsFirstMealForecast.
  ///
  /// In en, this message translates to:
  /// **'Log your first meal today to start calculating your progress forecast.'**
  String get statsFirstMealForecast;

  /// No description provided for @statsLowIntake.
  ///
  /// In en, this message translates to:
  /// **'Today’s intake is lower than planned. Log all your meals for a more accurate forecast.'**
  String get statsLowIntake;

  /// No description provided for @statsSmallBalance.
  ///
  /// In en, this message translates to:
  /// **'Today’s calorie balance is small. Keep logging for a few more days for a clearer projection.'**
  String get statsSmallBalance;

  /// No description provided for @statsOverIntake.
  ///
  /// In en, this message translates to:
  /// **'Today’s intake exceeded estimated burn. Make a gentle adjustment tomorrow to stay on track.'**
  String get statsOverIntake;

  /// No description provided for @statsUnderSurplus.
  ///
  /// In en, this message translates to:
  /// **'Today’s intake didn’t reach the surplus needed for weight gain. Add extra nutrition to each meal tomorrow.'**
  String get statsUnderSurplus;

  /// No description provided for @statsKeepLogging.
  ///
  /// In en, this message translates to:
  /// **'Keep logging meals and weight regularly so CalGo can forecast your true trend.'**
  String get statsKeepLogging;

  /// No description provided for @statsFamiliarReason.
  ///
  /// In en, this message translates to:
  /// **'Matches a portion you scanned previously and fits your remaining macros today.'**
  String statsFamiliarReason(String reason);

  /// No description provided for @statsFitsReason.
  ///
  /// In en, this message translates to:
  /// **'Fits within your remaining calories and works well for your next meal.'**
  String get statsFitsReason;

  /// No description provided for @statsSauceSide.
  ///
  /// In en, this message translates to:
  /// **'Keep sauce on the side for easier calorie control.'**
  String get statsSauceSide;

  /// No description provided for @statsLessOil.
  ///
  /// In en, this message translates to:
  /// **'Opt for less oil and add vegetables for a lighter meal.'**
  String get statsLessOil;

  /// No description provided for @statsHighProtein.
  ///
  /// In en, this message translates to:
  /// **'High-protein option; eat slowly to stay full longer.'**
  String get statsHighProtein;

  /// No description provided for @statsReduceSauce.
  ///
  /// In en, this message translates to:
  /// **'Reduce sauce or oil if you want a lighter version.'**
  String get statsReduceSauce;

  /// No description provided for @statsModerateCarbs.
  ///
  /// In en, this message translates to:
  /// **'Keep carbs moderate and add vegetables to this meal.'**
  String get statsModerateCarbs;

  /// No description provided for @statsBoostProtein.
  ///
  /// In en, this message translates to:
  /// **'Pair with eggs, tofu, or yogurt to boost protein.'**
  String get statsBoostProtein;

  /// No description provided for @statsSplitPortions.
  ///
  /// In en, this message translates to:
  /// **'Split into smaller portions if you have more meals ahead.'**
  String get statsSplitPortions;

  /// No description provided for @statsHalfPortion.
  ///
  /// In en, this message translates to:
  /// **'If near your calorie limit today, opt for half a portion with extra greens.'**
  String get statsHalfPortion;

  /// No description provided for @statsEatSlowly.
  ///
  /// In en, this message translates to:
  /// **'Keep portions moderate and eat slowly to feel fullness.'**
  String get statsEatSlowly;

  /// No description provided for @statsScanFirst.
  ///
  /// In en, this message translates to:
  /// **'Scan your first meal today so I can calculate what remains and suggest your next meal.'**
  String get statsScanFirst;

  /// No description provided for @statsReachedToday.
  ///
  /// In en, this message translates to:
  /// **'You’ve reached today’s calorie target. Keep this momentum; if still hungry, stick to water or light snacks.'**
  String get statsReachedToday;

  /// No description provided for @statsNearTarget.
  ///
  /// In en, this message translates to:
  /// **'You’re near or past your target today, but your day is still on track! If hungry, choose a light protein option.'**
  String get statsNearTarget;

  /// No description provided for @statsNoMatchingMeals.
  ///
  /// In en, this message translates to:
  /// **'Could not find matching meals from current data. Scan your next meal for more accurate suggestions.'**
  String get statsNoMatchingMeals;

  /// No description provided for @statsPeriodDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String statsPeriodDays(String days);

  /// No description provided for @statsOnTrackBody.
  ///
  /// In en, this message translates to:
  /// **'At an average of {calories} kcal/day, you may reach {target} kg in about {weeks}.'**
  String statsOnTrackBody(String calories, String target, String weeks);

  /// No description provided for @statsGuidanceProjection.
  ///
  /// In en, this message translates to:
  /// **'Maintaining today’s intake, you are projected to reach {target} kg in about {weeks} weeks{dateSuffix}.'**
  String statsGuidanceProjection(
    String dateSuffix,
    String target,
    String weeks,
  );

  /// No description provided for @statsProteinReason.
  ///
  /// In en, this message translates to:
  /// **'Adds about {proteinG}g protein while staying within your remaining calories.'**
  String statsProteinReason(String proteinG);

  /// No description provided for @statsRemainingMessage.
  ///
  /// In en, this message translates to:
  /// **'You have about {calRemaining} kcal left and need {protRemaining}g more protein.'**
  String statsRemainingMessage(String calRemaining, String protRemaining);

  /// No description provided for @statsLevel1.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get statsLevel1;

  /// No description provided for @statsLevel2.
  ///
  /// In en, this message translates to:
  /// **'Tracker'**
  String get statsLevel2;

  /// No description provided for @statsLevel3.
  ///
  /// In en, this message translates to:
  /// **'Consistent'**
  String get statsLevel3;

  /// No description provided for @statsLevel4.
  ///
  /// In en, this message translates to:
  /// **'Disciplined'**
  String get statsLevel4;

  /// No description provided for @statsLevel5.
  ///
  /// In en, this message translates to:
  /// **'Energetic'**
  String get statsLevel5;

  /// No description provided for @statsLevel6.
  ///
  /// In en, this message translates to:
  /// **'Health Enthusiast'**
  String get statsLevel6;

  /// No description provided for @statsLevel7.
  ///
  /// In en, this message translates to:
  /// **'Nutrition Expert'**
  String get statsLevel7;

  /// No description provided for @statsLevel8.
  ///
  /// In en, this message translates to:
  /// **'Champion'**
  String get statsLevel8;

  /// No description provided for @statsLevel9.
  ///
  /// In en, this message translates to:
  /// **'Legend'**
  String get statsLevel9;

  /// No description provided for @statsLevel10.
  ///
  /// In en, this message translates to:
  /// **'Master CalGo'**
  String get statsLevel10;

  /// No description provided for @statsAchievementFirstScanName.
  ///
  /// In en, this message translates to:
  /// **'Bright Start'**
  String get statsAchievementFirstScanName;

  /// No description provided for @statsAchievementFirstScanDescription.
  ///
  /// In en, this message translates to:
  /// **'Record your first meal'**
  String get statsAchievementFirstScanDescription;

  /// No description provided for @statsAchievementScanMasterName.
  ///
  /// In en, this message translates to:
  /// **'Scan Master'**
  String get statsAchievementScanMasterName;

  /// No description provided for @statsAchievementScanMasterDescription.
  ///
  /// In en, this message translates to:
  /// **'Scan 10 meals with AI'**
  String get statsAchievementScanMasterDescription;

  /// No description provided for @statsAchievementProteinKingName.
  ///
  /// In en, this message translates to:
  /// **'Protein King'**
  String get statsAchievementProteinKingName;

  /// No description provided for @statsAchievementProteinKingDescription.
  ///
  /// In en, this message translates to:
  /// **'Reach 100% of your daily protein goal'**
  String get statsAchievementProteinKingDescription;

  /// No description provided for @statsAchievementStreak7Name.
  ///
  /// In en, this message translates to:
  /// **'7-Day Streak'**
  String get statsAchievementStreak7Name;

  /// No description provided for @statsAchievementStreak7Description.
  ///
  /// In en, this message translates to:
  /// **'Log meals for 7 consecutive days'**
  String get statsAchievementStreak7Description;

  /// No description provided for @statsAchievementCaloChampName.
  ///
  /// In en, this message translates to:
  /// **'Calorie Champion'**
  String get statsAchievementCaloChampName;

  /// No description provided for @statsAchievementCaloChampDescription.
  ///
  /// In en, this message translates to:
  /// **'Reach your calorie goal for 5 consecutive days'**
  String get statsAchievementCaloChampDescription;

  /// No description provided for @statsAchievementLegendName.
  ///
  /// In en, this message translates to:
  /// **'CalGo Legend'**
  String get statsAchievementLegendName;

  /// No description provided for @statsAchievementLegendDescription.
  ///
  /// In en, this message translates to:
  /// **'Reach level 10'**
  String get statsAchievementLegendDescription;

  /// No description provided for @statsForecastNoDataBody.
  ///
  /// In en, this message translates to:
  /// **'Log a meal to start a forecast based on your actual intake.'**
  String get statsForecastNoDataBody;

  /// No description provided for @statsForecastReachedBody.
  ///
  /// In en, this message translates to:
  /// **'Keep your current intake and habits to maintain your result.'**
  String get statsForecastReachedBody;

  /// No description provided for @statsForecastHealthyBody.
  ///
  /// In en, this message translates to:
  /// **'At about {calories} kcal/day over {periodLabel}, you may reach {target} kg in about {weeksLabel}.'**
  String statsForecastHealthyBody(
    String balance,
    String calories,
    String goal,
    String periodLabel,
    String target,
    String weeksLabel,
  );

  /// No description provided for @statsForecastSlowBody.
  ///
  /// In en, this message translates to:
  /// **'You are moving toward your goal, but the calorie balance is small. Reaching {target} kg may take longer.'**
  String statsForecastSlowBody(String goal, String target);

  /// No description provided for @statsForecastAggressiveDeficitBody.
  ///
  /// In en, this message translates to:
  /// **'You are eating about {calories} kcal/day. This deficit may not be safe. Gradually move toward about {recommendedCalories} kcal/day.'**
  String statsForecastAggressiveDeficitBody(
    String calories,
    String recommendedCalories,
  );

  /// No description provided for @statsForecastAggressiveSurplusBody.
  ///
  /// In en, this message translates to:
  /// **'You are about {balance} kcal/day above maintenance. Your weight may rise faster than planned.'**
  String statsForecastAggressiveSurplusBody(String balance);

  /// No description provided for @statsForecastMaintenanceBody.
  ///
  /// In en, this message translates to:
  /// **'Your intake is close to maintenance, so your weight may not change much.'**
  String get statsForecastMaintenanceBody;

  /// No description provided for @statsForecastOppositeBody.
  ///
  /// In en, this message translates to:
  /// **'At this intake, your weight is likely to {direction, select, up {increase} other {decrease}} and move farther from {target} kg.'**
  String statsForecastOppositeBody(
    String balance,
    String direction,
    String target,
  );

  /// No description provided for @planThreeMonths.
  ///
  /// In en, this message translates to:
  /// **'3 Months'**
  String get planThreeMonths;

  /// No description provided for @planDurationThreeMonths.
  ///
  /// In en, this message translates to:
  /// **'3 months'**
  String get planDurationThreeMonths;

  /// No description provided for @billedThreeMonthsNote.
  ///
  /// In en, this message translates to:
  /// **'Billed every 3 months'**
  String get billedThreeMonthsNote;

  /// No description provided for @iosAutoRenewTermsThreeMonths.
  ///
  /// In en, this message translates to:
  /// **'Billed as {price}/3 months. Auto-renews every 3 months. Cancel anytime in App Store Settings.'**
  String iosAutoRenewTermsThreeMonths(String price);

  /// No description provided for @whatToEatTitle.
  ///
  /// In en, this message translates to:
  /// **'What to eat today?'**
  String get whatToEatTitle;

  /// No description provided for @whatToEatTag.
  ///
  /// In en, this message translates to:
  /// **'What to eat?'**
  String get whatToEatTag;

  /// No description provided for @spinRandomAction.
  ///
  /// In en, this message translates to:
  /// **'Spin random'**
  String get spinRandomAction;

  /// No description provided for @spinAgainAction.
  ///
  /// In en, this message translates to:
  /// **'Spin again'**
  String get spinAgainAction;

  /// No description provided for @mealBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mealBreakfast;

  /// No description provided for @mealLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mealLunch;

  /// No description provided for @mealDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mealDinner;

  /// No description provided for @selectedDishTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggested for you!'**
  String get selectedDishTitle;

  /// No description provided for @logThisMeal.
  ///
  /// In en, this message translates to:
  /// **'Log this meal'**
  String get logThisMeal;

  /// No description provided for @approxCalories.
  ///
  /// In en, this message translates to:
  /// **'~{calories} kcal'**
  String approxCalories(int calories);

  /// No description provided for @whatToEatHint.
  ///
  /// In en, this message translates to:
  /// **'Tap any dish or press Spin random'**
  String get whatToEatHint;

  /// No description provided for @dishTagHighProtein.
  ///
  /// In en, this message translates to:
  /// **'High protein'**
  String get dishTagHighProtein;

  /// No description provided for @dishTagQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick & filling'**
  String get dishTagQuick;

  /// No description provided for @dishTagEnergetic.
  ///
  /// In en, this message translates to:
  /// **'Energy boost'**
  String get dishTagEnergetic;

  /// No description provided for @dishTagLight.
  ///
  /// In en, this message translates to:
  /// **'Light & easy'**
  String get dishTagLight;

  /// No description provided for @dishTagBalanced.
  ///
  /// In en, this message translates to:
  /// **'Rich & balanced'**
  String get dishTagBalanced;

  /// No description provided for @dishTagHealthy.
  ///
  /// In en, this message translates to:
  /// **'Healthy & lean'**
  String get dishTagHealthy;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @goalGainWeightTitle.
  ///
  /// In en, this message translates to:
  /// **'Gain weight'**
  String get goalGainWeightTitle;

  /// No description provided for @basicInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Your basic info'**
  String get basicInfoTitle;

  /// No description provided for @basicInfoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'So CalGo can personalize your daily calorie target'**
  String get basicInfoSubtitle;

  /// No description provided for @targetWeightOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Maintain goal: keep your current weight'**
  String get targetWeightOptionalHint;

  /// No description provided for @caloriePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Your daily calorie plan'**
  String get caloriePlanTitle;

  /// No description provided for @caloriePlanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Calculated with Mifflin-St Jeor and your activity level'**
  String get caloriePlanSubtitle;

  /// No description provided for @mifflinFormulaNote.
  ///
  /// In en, this message translates to:
  /// **'Mifflin-St Jeor formula'**
  String get mifflinFormulaNote;

  /// No description provided for @projectedTimelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Projected timeline'**
  String get projectedTimelineTitle;

  /// No description provided for @projectedWeeksValue.
  ///
  /// In en, this message translates to:
  /// **'About {weeks} weeks'**
  String projectedWeeksValue(int weeks);

  /// No description provided for @projectedTargetDateNote.
  ///
  /// In en, this message translates to:
  /// **'Projected to reach {targetWeight} kg by {date}'**
  String projectedTargetDateNote(String targetWeight, String date);

  /// No description provided for @projectedMaintainNote.
  ///
  /// In en, this message translates to:
  /// **'Stay steady around {targetWeight} kg every week'**
  String projectedMaintainNote(String targetWeight);

  /// No description provided for @firstScanStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Try your first meal scan right now'**
  String get firstScanStepTitle;

  /// No description provided for @firstScanStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Snap your meal for free or tap a sample Vietnamese dish below'**
  String get firstScanStepSubtitle;

  /// No description provided for @scanRealMealButton.
  ///
  /// In en, this message translates to:
  /// **'Take a meal photo'**
  String get scanRealMealButton;

  /// No description provided for @pickFromGalleryButton.
  ///
  /// In en, this message translates to:
  /// **'Pick from gallery'**
  String get pickFromGalleryButton;

  /// No description provided for @trySampleDishLabel.
  ///
  /// In en, this message translates to:
  /// **'No food nearby? Try a sample Vietnamese dish:'**
  String get trySampleDishLabel;

  /// No description provided for @mealGoalPercentBadge.
  ///
  /// In en, this message translates to:
  /// **'This meal = {percent}% of your daily goal'**
  String mealGoalPercentBadge(int percent);

  /// No description provided for @firstScanContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Awesome, continue'**
  String get firstScanContinueButton;

  /// No description provided for @sampleDishPhoBo.
  ///
  /// In en, this message translates to:
  /// **'Phở bò (Beef Pho)'**
  String get sampleDishPhoBo;

  /// No description provided for @sampleDishComTam.
  ///
  /// In en, this message translates to:
  /// **'Cơm tấm (Grilled Pork Rice)'**
  String get sampleDishComTam;

  /// No description provided for @sampleDishBanhMi.
  ///
  /// In en, this message translates to:
  /// **'Bánh mì thịt'**
  String get sampleDishBanhMi;

  /// No description provided for @sampleDishBunBo.
  ///
  /// In en, this message translates to:
  /// **'Bún bò Huế'**
  String get sampleDishBunBo;

  /// No description provided for @sampleDishBunCha.
  ///
  /// In en, this message translates to:
  /// **'Bún chả Hà Nội'**
  String get sampleDishBunCha;

  /// No description provided for @sampleDishGoiCuon.
  ///
  /// In en, this message translates to:
  /// **'Gỏi cuốn (Fresh Spring Rolls)'**
  String get sampleDishGoiCuon;

  /// No description provided for @notifStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Remind you to log meals'**
  String get notifStepTitle;

  /// No description provided for @notifStepSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get gentle lunch and dinner nudges so you keep your streak and hit your target on time'**
  String get notifStepSubtitle;

  /// No description provided for @lunchReminderLabel.
  ///
  /// In en, this message translates to:
  /// **'Lunch reminder'**
  String get lunchReminderLabel;

  /// No description provided for @dinnerReminderLabel.
  ///
  /// In en, this message translates to:
  /// **'Dinner reminder'**
  String get dinnerReminderLabel;

  /// No description provided for @enableRemindersButton.
  ///
  /// In en, this message translates to:
  /// **'Enable meal reminders'**
  String get enableRemindersButton;

  /// No description provided for @remindMeLaterButton.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get remindMeLaterButton;

  /// No description provided for @paywallHeadlineLose.
  ///
  /// In en, this message translates to:
  /// **'Lose weight sustainably with CalGo Pro'**
  String get paywallHeadlineLose;

  /// No description provided for @paywallHeadlineGain.
  ///
  /// In en, this message translates to:
  /// **'Gain weight & muscle on target with CalGo Pro'**
  String get paywallHeadlineGain;

  /// No description provided for @paywallHeadlineMaintain.
  ///
  /// In en, this message translates to:
  /// **'Stay balanced & maintain your shape with CalGo Pro'**
  String get paywallHeadlineMaintain;

  /// No description provided for @paywallHeadlineDefault.
  ///
  /// In en, this message translates to:
  /// **'Track every Vietnamese meal effortlessly with CalGo Pro'**
  String get paywallHeadlineDefault;

  /// No description provided for @savePercentBadge.
  ///
  /// In en, this message translates to:
  /// **'Save {percent}%'**
  String savePercentBadge(int percent);

  /// No description provided for @monthlyEquivalentNote.
  ///
  /// In en, this message translates to:
  /// **'Only {price}/month'**
  String monthlyEquivalentNote(String price);

  /// No description provided for @trialOfferBadge.
  ///
  /// In en, this message translates to:
  /// **'{period} free trial'**
  String trialOfferBadge(String period);

  /// No description provided for @introOfferBadge.
  ///
  /// In en, this message translates to:
  /// **'Intro offer {price}'**
  String introOfferBadge(String price);

  /// No description provided for @startFreeTrialCta.
  ///
  /// In en, this message translates to:
  /// **'Start free trial'**
  String get startFreeTrialCta;

  /// No description provided for @subscribeNowCta.
  ///
  /// In en, this message translates to:
  /// **'Subscribe now'**
  String get subscribeNowCta;

  /// No description provided for @offeringsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load store prices. Please try again.'**
  String get offeringsLoadError;

  /// No description provided for @retryButton.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryButton;

  /// No description provided for @manageSubscriptionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Change plan, restore or cancel renewal anytime'**
  String get manageSubscriptionSubtitle;

  /// No description provided for @mealRemindersSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal log reminders'**
  String get mealRemindersSheetTitle;

  /// No description provided for @remindersOffLabel.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get remindersOffLabel;

  /// No description provided for @linkAccountBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Save your progress to the cloud'**
  String get linkAccountBannerTitle;

  /// No description provided for @linkAccountBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google or Apple to sync across devices'**
  String get linkAccountBannerSubtitle;

  /// No description provided for @streakPillLabel.
  ///
  /// In en, this message translates to:
  /// **'{days}d streak'**
  String streakPillLabel(int days);

  /// No description provided for @streakSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Meal logging streak'**
  String get streakSheetTitle;

  /// No description provided for @streakSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log at least 1 meal per day to keep your streak alive'**
  String get streakSheetSubtitle;

  /// No description provided for @logMealTodayButton.
  ///
  /// In en, this message translates to:
  /// **'Log a meal today'**
  String get logMealTodayButton;

  /// No description provided for @day3SummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your first 3-day recap'**
  String get day3SummaryTitle;

  /// No description provided for @day7SummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Your first 7-day recap'**
  String get day7SummaryTitle;

  /// No description provided for @summaryMealsLoggedLabel.
  ///
  /// In en, this message translates to:
  /// **'Meals logged'**
  String get summaryMealsLoggedLabel;

  /// No description provided for @summaryMealsLoggedValue.
  ///
  /// In en, this message translates to:
  /// **'{meals} meals ({days}/{totalDays} days)'**
  String summaryMealsLoggedValue(int meals, int days, int totalDays);

  /// No description provided for @summaryAvgCaloriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Avg kcal vs Goal'**
  String get summaryAvgCaloriesLabel;

  /// No description provided for @summaryAvgCaloriesValue.
  ///
  /// In en, this message translates to:
  /// **'{avg} / {target} kcal'**
  String summaryAvgCaloriesValue(int avg, int target);

  /// No description provided for @summaryOnTrackMessage.
  ///
  /// In en, this message translates to:
  /// **'Great rhythm! You\'re staying right on track with your calorie goal.'**
  String get summaryOnTrackMessage;

  /// No description provided for @summaryKeepGoingMessage.
  ///
  /// In en, this message translates to:
  /// **'Keep logging meals daily so CalGo can fine-tune your progress.'**
  String get summaryKeepGoingMessage;

  /// No description provided for @portionSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Portion size'**
  String get portionSizeLabel;

  /// No description provided for @portionHalf.
  ///
  /// In en, this message translates to:
  /// **'0.5x'**
  String get portionHalf;

  /// No description provided for @portionSmall.
  ///
  /// In en, this message translates to:
  /// **'0.75x'**
  String get portionSmall;

  /// No description provided for @portionRegular.
  ///
  /// In en, this message translates to:
  /// **'1x Regular'**
  String get portionRegular;

  /// No description provided for @portionLarge.
  ///
  /// In en, this message translates to:
  /// **'1.5x Large'**
  String get portionLarge;

  /// No description provided for @portionDouble.
  ///
  /// In en, this message translates to:
  /// **'2x'**
  String get portionDouble;

  /// No description provided for @editDishNameButton.
  ///
  /// In en, this message translates to:
  /// **'Edit dish name'**
  String get editDishNameButton;

  /// No description provided for @lowConfidenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Low confidence — which dish is this?'**
  String get lowConfidenceTitle;

  /// No description provided for @lowConfidenceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick the closest match from the top 3 suggestions below:'**
  String get lowConfidenceSubtitle;

  /// No description provided for @chooseOtherDishName.
  ///
  /// In en, this message translates to:
  /// **'Enter another dish name'**
  String get chooseOtherDishName;

  /// No description provided for @legalConsentPrefix.
  ///
  /// In en, this message translates to:
  /// **'I am at least 16 years old and agree to the'**
  String get legalConsentPrefix;

  /// No description provided for @legalConsentAnd.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get legalConsentAnd;

  /// No description provided for @legalConsentSuffix.
  ///
  /// In en, this message translates to:
  /// **'(including processing of sensitive health/body data and cross-border service infrastructure).'**
  String get legalConsentSuffix;

  /// No description provided for @legalConsentRequired.
  ///
  /// In en, this message translates to:
  /// **'Please check the box to agree to the Terms & Privacy Policy before continuing.'**
  String get legalConsentRequired;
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
    'bn',
    'de',
    'en',
    'es',
    'fr',
    'hi',
    'hr',
    'ja',
    'ko',
    'pt',
    'ro',
    'ru',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
