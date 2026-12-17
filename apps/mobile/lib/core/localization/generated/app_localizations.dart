import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('hi')];

  /// Product name shown in the app bar and task switcher.
  ///
  /// In en, this message translates to:
  /// **'PrepLoop'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get navStudy;

  /// No description provided for @navPractice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get navPractice;

  /// No description provided for @navProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get navProgress;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navFeaturesTitle.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get navFeaturesTitle;

  /// No description provided for @homeShortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Go straight to'**
  String get homeShortcutsTitle;

  /// No description provided for @homeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your study loop'**
  String get homeHeadline;

  /// No description provided for @homeTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'What should I study today?'**
  String get homeTodayTitle;

  /// No description provided for @homeTodayEmpty.
  ///
  /// In en, this message translates to:
  /// **'No study plan yet. Once you add concepts or import a question paper, your recommended tasks for today will appear here.'**
  String get homeTodayEmpty;

  /// No description provided for @homeWeakTitle.
  ///
  /// In en, this message translates to:
  /// **'Which topics am I weak in?'**
  String get homeWeakTitle;

  /// No description provided for @homeWeakEmpty.
  ///
  /// In en, this message translates to:
  /// **'Not enough practice data yet. Weak topics are identified only after you have answered enough questions in a topic.'**
  String get homeWeakEmpty;

  /// No description provided for @homeUpcomingTitle.
  ///
  /// In en, this message translates to:
  /// **'What is coming up next?'**
  String get homeUpcomingTitle;

  /// No description provided for @homeUpcomingEmpty.
  ///
  /// In en, this message translates to:
  /// **'No revisions or goals are scheduled.'**
  String get homeUpcomingEmpty;

  /// No description provided for @studyTitle.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get studyTitle;

  /// No description provided for @findPdfText.
  ///
  /// In en, this message translates to:
  /// **'Find text in PDF'**
  String get findPdfText;

  /// No description provided for @currentFieldText.
  ///
  /// In en, this message translates to:
  /// **'Current text'**
  String get currentFieldText;

  /// No description provided for @useRegionText.
  ///
  /// In en, this message translates to:
  /// **'Use this reading'**
  String get useRegionText;

  /// No description provided for @noPdfPageMatches.
  ///
  /// In en, this message translates to:
  /// **'No pages contain this text.'**
  String get noPdfPageMatches;

  /// No description provided for @conceptsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search concepts'**
  String get conceptsSearchHint;

  /// No description provided for @conceptsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No concepts yet'**
  String get conceptsEmptyTitle;

  /// No description provided for @conceptsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add the topics and notes you are studying. They are saved on this device and work offline.'**
  String get conceptsEmptyMessage;

  /// No description provided for @conceptsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No concepts match \"{query}\".'**
  String conceptsNoResults(String query);

  /// No description provided for @conceptsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Your concepts could not be loaded.'**
  String get conceptsLoadError;

  /// No description provided for @conceptsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add concept'**
  String get conceptsAdd;

  /// No description provided for @conceptArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get conceptArchive;

  /// No description provided for @conceptArchived.
  ///
  /// In en, this message translates to:
  /// **'Concept archived'**
  String get conceptArchived;

  /// No description provided for @conceptSaved.
  ///
  /// In en, this message translates to:
  /// **'Concept saved'**
  String get conceptSaved;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @conceptOptions.
  ///
  /// In en, this message translates to:
  /// **'Options for {title}'**
  String conceptOptions(String title);

  /// No description provided for @conceptFormTitle.
  ///
  /// In en, this message translates to:
  /// **'New concept'**
  String get conceptFormTitle;

  /// No description provided for @fieldExam.
  ///
  /// In en, this message translates to:
  /// **'Exam'**
  String get fieldExam;

  /// No description provided for @studyPdf.
  ///
  /// In en, this message translates to:
  /// **'Study a PDF'**
  String get studyPdf;

  /// No description provided for @recallPrompt.
  ///
  /// In en, this message translates to:
  /// **'What do you want to remember?'**
  String get recallPrompt;

  /// No description provided for @prepareExam.
  ///
  /// In en, this message translates to:
  /// **'Prepare for an exam'**
  String get prepareExam;

  /// No description provided for @personalTimer.
  ///
  /// In en, this message translates to:
  /// **'Your practice time limit'**
  String get personalTimer;

  /// No description provided for @noTimeLimit.
  ///
  /// In en, this message translates to:
  /// **'Untimed'**
  String get noTimeLimit;

  /// No description provided for @personalMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} minutes'**
  String personalMinutes(int count);

  /// No description provided for @readStudyText.
  ///
  /// In en, this message translates to:
  /// **'Read extracted text'**
  String get readStudyText;

  /// No description provided for @studyCollection.
  ///
  /// In en, this message translates to:
  /// **'Course or collection'**
  String get studyCollection;

  /// No description provided for @figuresFromSourceText.
  ///
  /// In en, this message translates to:
  /// **'Locate a passage on this page'**
  String get figuresFromSourceText;

  /// No description provided for @inspectPage.
  ///
  /// In en, this message translates to:
  /// **'Check this text against the original page above.'**
  String get inspectPage;

  /// No description provided for @fieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get fieldTitle;

  /// No description provided for @fieldSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get fieldSubject;

  /// No description provided for @fieldSubjectHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Quantitative Aptitude'**
  String get fieldSubjectHint;

  /// No description provided for @fieldTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get fieldTopic;

  /// No description provided for @fieldTopicHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Percentage'**
  String get fieldTopicHint;

  /// No description provided for @fieldSubtopic.
  ///
  /// In en, this message translates to:
  /// **'Subtopic (optional)'**
  String get fieldSubtopic;

  /// No description provided for @fieldContentLanguage.
  ///
  /// In en, this message translates to:
  /// **'Content language'**
  String get fieldContentLanguage;

  /// No description provided for @fieldTags.
  ///
  /// In en, this message translates to:
  /// **'Tags (optional)'**
  String get fieldTags;

  /// No description provided for @fieldTagsHint.
  ///
  /// In en, this message translates to:
  /// **'Separate tags with commas'**
  String get fieldTagsHint;

  /// No description provided for @fieldSourceReference.
  ///
  /// In en, this message translates to:
  /// **'Source (optional)'**
  String get fieldSourceReference;

  /// No description provided for @fieldSourceReferenceHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. book, page, or paper'**
  String get fieldSourceReferenceHint;

  /// No description provided for @fieldNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get fieldNotes;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveFailed.
  ///
  /// In en, this message translates to:
  /// **'The concept could not be saved. Please try again.'**
  String get saveFailed;

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get validationRequired;

  /// No description provided for @validationTooLong.
  ///
  /// In en, this message translates to:
  /// **'Please shorten this to {max} characters or fewer.'**
  String validationTooLong(int max);

  /// No description provided for @validationTooManyTags.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} tags.'**
  String validationTooManyTags(int max);

  /// No description provided for @practiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get practiceTitle;

  /// No description provided for @practiceEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Practice sessions'**
  String get practiceEmptyTitle;

  /// No description provided for @practiceEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Topic-wise practice and timed mock tests will appear here once questions are available. This section is available in an upcoming update.'**
  String get practiceEmptyMessage;

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressTitle;

  /// No description provided for @progressEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No progress data yet'**
  String get progressEmptyTitle;

  /// No description provided for @progressEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your accuracy and revision history will appear here after you start practising.'**
  String get progressEmptyMessage;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile & settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get settingsLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageHindi;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @settingsServer.
  ///
  /// In en, this message translates to:
  /// **'Server connection'**
  String get settingsServer;

  /// No description provided for @serverChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get serverChecking;

  /// No description provided for @serverOnline.
  ///
  /// In en, this message translates to:
  /// **'Connected · API {version}'**
  String serverOnline(String version);

  /// No description provided for @serverOffline.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach the PrepLoop server.'**
  String get serverOffline;

  /// No description provided for @serverOfflineHint.
  ///
  /// In en, this message translates to:
  /// **'Features that work offline are not affected.'**
  String get serverOfflineHint;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @aboutBuild.
  ///
  /// In en, this message translates to:
  /// **'{appName} · {flavor} build'**
  String aboutBuild(String appName, String flavor);

  /// No description provided for @notFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get notFoundTitle;

  /// No description provided for @goHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get goHome;

  /// No description provided for @onboardingStep.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String onboardingStep(int step, int total);

  /// No description provided for @onboardingSkipSetup.
  ///
  /// In en, this message translates to:
  /// **'Skip setup'**
  String get onboardingSkipSetup;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @onboardingFinish.
  ///
  /// In en, this message translates to:
  /// **'Start studying'**
  String get onboardingFinish;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to PrepLoop'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Let\'s set up your preparation. Every step is optional, and you can change your answers later in Profile. Your answers are stored on this device.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingExamTitle.
  ///
  /// In en, this message translates to:
  /// **'Which exam are you preparing for?'**
  String get onboardingExamTitle;

  /// No description provided for @onboardingExamHint.
  ///
  /// In en, this message translates to:
  /// **'Select one or both.'**
  String get onboardingExamHint;

  /// No description provided for @onboardingDateTitle.
  ///
  /// In en, this message translates to:
  /// **'When is your exam?'**
  String get onboardingDateTitle;

  /// No description provided for @onboardingDateHint.
  ///
  /// In en, this message translates to:
  /// **'If you know the date, PrepLoop shows a countdown. You can skip this.'**
  String get onboardingDateHint;

  /// No description provided for @onboardingDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'How much time can you study each day?'**
  String get onboardingDailyTitle;

  /// No description provided for @onboardingDailyHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a realistic amount. Studying a little every day works better than occasional long sessions.'**
  String get onboardingDailyHint;

  /// No description provided for @onboardingReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'When should PrepLoop remind you to study?'**
  String get onboardingReminderTitle;

  /// No description provided for @onboardingReminderHint.
  ///
  /// In en, this message translates to:
  /// **'Switch on the daily reminder in Profile. PrepLoop asks for notification permission only then.'**
  String get onboardingReminderHint;

  /// No description provided for @chooseDate.
  ///
  /// In en, this message translates to:
  /// **'Choose date'**
  String get chooseDate;

  /// No description provided for @chooseTime.
  ///
  /// In en, this message translates to:
  /// **'Choose time'**
  String get chooseTime;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String durationMinutes(int minutes);

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String durationHours(int hours);

  /// No description provided for @durationHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String durationHoursMinutes(int hours, int minutes);

  /// No description provided for @settingsStudyPlan.
  ///
  /// In en, this message translates to:
  /// **'Study plan'**
  String get settingsStudyPlan;

  /// No description provided for @fieldExams.
  ///
  /// In en, this message translates to:
  /// **'Exams'**
  String get fieldExams;

  /// No description provided for @examsNotChosen.
  ///
  /// In en, this message translates to:
  /// **'Not chosen'**
  String get examsNotChosen;

  /// No description provided for @fieldExamDate.
  ///
  /// In en, this message translates to:
  /// **'Exam date'**
  String get fieldExamDate;

  /// No description provided for @fieldDailyStudy.
  ///
  /// In en, this message translates to:
  /// **'Daily study time'**
  String get fieldDailyStudy;

  /// No description provided for @fieldReminder.
  ///
  /// In en, this message translates to:
  /// **'Reminder time'**
  String get fieldReminder;

  /// No description provided for @settingsLicences.
  ///
  /// In en, this message translates to:
  /// **'Open-source licences'**
  String get settingsLicences;

  /// No description provided for @homeChooseExamTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your exam'**
  String get homeChooseExamTitle;

  /// No description provided for @homeChooseExamMessage.
  ///
  /// In en, this message translates to:
  /// **'Choose the exams you\'re preparing for to personalise PrepLoop.'**
  String get homeChooseExamMessage;

  /// No description provided for @homeChooseExamAction.
  ///
  /// In en, this message translates to:
  /// **'Choose exam'**
  String get homeChooseExamAction;

  /// No description provided for @homeExamCountdown.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Your exam is today} =1{1 day to go} other{{count} days to go}}'**
  String homeExamCountdown(int count);

  /// No description provided for @homeExamPassed.
  ///
  /// In en, this message translates to:
  /// **'Your exam date has passed. You can update it in Profile.'**
  String get homeExamPassed;

  /// No description provided for @homeExamOn.
  ///
  /// In en, this message translates to:
  /// **'Exam date: {date}'**
  String homeExamOn(String date);

  /// No description provided for @homeConceptCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{You have not added any concepts yet.} =1{You have 1 concept saved.} other{You have {count} concepts saved.}}'**
  String homeConceptCount(int count);

  /// No description provided for @homeDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily study goal: {duration}'**
  String homeDailyGoal(String duration);

  /// No description provided for @homeOpenConcepts.
  ///
  /// In en, this message translates to:
  /// **'Open concepts'**
  String get homeOpenConcepts;

  /// No description provided for @homeSetExamDate.
  ///
  /// In en, this message translates to:
  /// **'Set your exam date in Profile to see a countdown.'**
  String get homeSetExamDate;

  /// No description provided for @conceptDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Concept'**
  String get conceptDetailsTitle;

  /// No description provided for @conceptEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get conceptEdit;

  /// No description provided for @conceptEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit concept'**
  String get conceptEditTitle;

  /// No description provided for @conceptUnarchive.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get conceptUnarchive;

  /// No description provided for @conceptRestored.
  ///
  /// In en, this message translates to:
  /// **'Concept restored'**
  String get conceptRestored;

  /// No description provided for @conceptDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get conceptDelete;

  /// No description provided for @conceptDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this concept?'**
  String get conceptDeleteTitle;

  /// No description provided for @conceptDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" will be permanently deleted from this device. This cannot be undone.'**
  String conceptDeleteMessage(String title);

  /// No description provided for @conceptDeleted.
  ///
  /// In en, this message translates to:
  /// **'Concept deleted'**
  String get conceptDeleted;

  /// No description provided for @conceptNotFound.
  ///
  /// In en, this message translates to:
  /// **'This concept no longer exists.'**
  String get conceptNotFound;

  /// No description provided for @conceptLoadError.
  ///
  /// In en, this message translates to:
  /// **'This concept could not be loaded.'**
  String get conceptLoadError;

  /// No description provided for @conceptArchivedBanner.
  ///
  /// In en, this message translates to:
  /// **'This concept is archived and hidden from your main list.'**
  String get conceptArchivedBanner;

  /// No description provided for @conceptCreatedOn.
  ///
  /// In en, this message translates to:
  /// **'Created {date}'**
  String conceptCreatedOn(String date);

  /// No description provided for @conceptUpdatedOn.
  ///
  /// In en, this message translates to:
  /// **'Updated {date}'**
  String conceptUpdatedOn(String date);

  /// No description provided for @conceptMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get conceptMoreActions;

  /// No description provided for @filterExam.
  ///
  /// In en, this message translates to:
  /// **'Exam'**
  String get filterExam;

  /// No description provided for @filterSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get filterSubject;

  /// No description provided for @filterTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get filterTopic;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get filterArchived;

  /// No description provided for @filterClear.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get filterClear;

  /// No description provided for @filterBy.
  ///
  /// In en, this message translates to:
  /// **'Filter by {label}'**
  String filterBy(String label);

  /// No description provided for @conceptsNoFilterResults.
  ///
  /// In en, this message translates to:
  /// **'No concepts match these filters.'**
  String get conceptsNoFilterResults;

  /// No description provided for @conceptsArchivedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No archived concepts.'**
  String get conceptsArchivedEmpty;

  /// No description provided for @documentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Imported papers'**
  String get documentsTitle;

  /// No description provided for @documentsImport.
  ///
  /// In en, this message translates to:
  /// **'Import PDF'**
  String get documentsImport;

  /// No description provided for @documentsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No papers imported yet'**
  String get documentsEmptyTitle;

  /// No description provided for @documentsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Import previous-year papers or study PDFs. PrepLoop reads the text page by page and flags pages it cannot read reliably for review.'**
  String get documentsEmptyMessage;

  /// No description provided for @documentsOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the PrepLoop server'**
  String get documentsOfflineTitle;

  /// No description provided for @documentsOfflineMessage.
  ///
  /// In en, this message translates to:
  /// **'Importing papers needs an internet connection. Your concepts still work offline.'**
  String get documentsOfflineMessage;

  /// No description provided for @documentsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Your imported papers could not be loaded.'**
  String get documentsLoadError;

  /// No description provided for @documentStatusQueued.
  ///
  /// In en, this message translates to:
  /// **'Waiting to be processed'**
  String get documentStatusQueued;

  /// No description provided for @documentStatusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Reading page {done} of {total}'**
  String documentStatusProcessing(int done, int total);

  /// No description provided for @documentStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get documentStatusCompleted;

  /// No description provided for @documentStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Processing failed'**
  String get documentStatusFailed;

  /// No description provided for @documentPages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 page} other{{count} pages}}'**
  String documentPages(int count);

  /// No description provided for @documentNeedsReview.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 page needs review} other{{count} pages need review}}'**
  String documentNeedsReview(int count);

  /// No description provided for @documentErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'This document took too long to process.'**
  String get documentErrorTimeout;

  /// No description provided for @documentErrorSourceMissing.
  ///
  /// In en, this message translates to:
  /// **'The original file is no longer available.'**
  String get documentErrorSourceMissing;

  /// No description provided for @documentErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while reading this document.'**
  String get documentErrorGeneric;

  /// No description provided for @documentOptions.
  ///
  /// In en, this message translates to:
  /// **'Options for {filename}'**
  String documentOptions(String filename);

  /// No description provided for @documentDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this paper?'**
  String get documentDeleteTitle;

  /// No description provided for @documentDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{filename}\" and the text extracted from it will be permanently deleted from the server.'**
  String documentDeleteMessage(String filename);

  /// No description provided for @documentDeleted.
  ///
  /// In en, this message translates to:
  /// **'Paper deleted'**
  String get documentDeleted;

  /// No description provided for @importSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Import \"{filename}\"'**
  String importSheetTitle(String filename);

  /// No description provided for @importUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get importUpload;

  /// No description provided for @importUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading {filename}…'**
  String importUploading(String filename);

  /// No description provided for @importDone.
  ///
  /// In en, this message translates to:
  /// **'Upload complete. Processing has started.'**
  String get importDone;

  /// No description provided for @uploadErrorTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This file is larger than the allowed size.'**
  String get uploadErrorTooLarge;

  /// No description provided for @uploadErrorNotPdf.
  ///
  /// In en, this message translates to:
  /// **'Only PDF files can be imported.'**
  String get uploadErrorNotPdf;

  /// No description provided for @uploadErrorEncrypted.
  ///
  /// In en, this message translates to:
  /// **'This PDF is password-protected. Remove the password and try again.'**
  String get uploadErrorEncrypted;

  /// No description provided for @uploadErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'This file is damaged or is not a valid PDF.'**
  String get uploadErrorInvalid;

  /// No description provided for @uploadErrorTooManyPages.
  ///
  /// In en, this message translates to:
  /// **'This PDF has too many pages.'**
  String get uploadErrorTooManyPages;

  /// No description provided for @uploadErrorEmpty.
  ///
  /// In en, this message translates to:
  /// **'This file is empty.'**
  String get uploadErrorEmpty;

  /// No description provided for @uploadErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'You have uploaded several files recently. Please wait a while and try again.'**
  String get uploadErrorRateLimited;

  /// No description provided for @uploadErrorOffline.
  ///
  /// In en, this message translates to:
  /// **'Could not upload: there is no connection to the server.'**
  String get uploadErrorOffline;

  /// No description provided for @uploadErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'The upload failed. Please try again.'**
  String get uploadErrorGeneric;

  /// No description provided for @issueMissingAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer not found'**
  String get issueMissingAnswer;

  /// No description provided for @issueIncompleteOptions.
  ///
  /// In en, this message translates to:
  /// **'Options incomplete'**
  String get issueIncompleteOptions;

  /// No description provided for @issueEmptyOption.
  ///
  /// In en, this message translates to:
  /// **'An option is empty'**
  String get issueEmptyOption;

  /// No description provided for @issueDuplicateNumber.
  ///
  /// In en, this message translates to:
  /// **'Question number repeated'**
  String get issueDuplicateNumber;

  /// No description provided for @issueAmbiguousBoundary.
  ///
  /// In en, this message translates to:
  /// **'Question boundary unclear'**
  String get issueAmbiguousBoundary;

  /// No description provided for @issueImageDependent.
  ///
  /// In en, this message translates to:
  /// **'Needs the original figure'**
  String get issueImageDependent;

  /// No description provided for @issueRepeatedOptionLabels.
  ///
  /// In en, this message translates to:
  /// **'Extra options found (possibly a second language)'**
  String get issueRepeatedOptionLabels;

  /// No description provided for @issueAnswerNotInOptions.
  ///
  /// In en, this message translates to:
  /// **'Answer does not match the options'**
  String get issueAnswerNotInOptions;

  /// No description provided for @issueConflictingAnswers.
  ///
  /// In en, this message translates to:
  /// **'Different answers found'**
  String get issueConflictingAnswers;

  /// No description provided for @issueSourcePageNeedsReview.
  ///
  /// In en, this message translates to:
  /// **'Source page was hard to read'**
  String get issueSourcePageNeedsReview;

  /// No description provided for @issueNoQuestionsFound.
  ///
  /// In en, this message translates to:
  /// **'No questions were found'**
  String get issueNoQuestionsFound;

  /// No description provided for @issueNumberingGaps.
  ///
  /// In en, this message translates to:
  /// **'Some question numbers are missing'**
  String get issueNumberingGaps;

  /// No description provided for @issueAnswerKeyUnmatched.
  ///
  /// In en, this message translates to:
  /// **'Answer key has numbers that are not in the paper'**
  String get issueAnswerKeyUnmatched;

  /// No description provided for @issueAnswerKeyAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Numbering restarts in each section, so answers must be set during review'**
  String get issueAnswerKeyAmbiguous;

  /// No description provided for @issueCountMismatch.
  ///
  /// In en, this message translates to:
  /// **'Question count differs from the official format'**
  String get issueCountMismatch;

  /// No description provided for @issueSectionCountMismatch.
  ///
  /// In en, this message translates to:
  /// **'A section\'s count differs from the official format'**
  String get issueSectionCountMismatch;

  /// No description provided for @issueOther.
  ///
  /// In en, this message translates to:
  /// **'Needs review'**
  String get issueOther;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review questions'**
  String get reviewTitle;

  /// No description provided for @reviewQuestions.
  ///
  /// In en, this message translates to:
  /// **'Review questions'**
  String get reviewQuestions;

  /// No description provided for @reviewSummaryVerified.
  ///
  /// In en, this message translates to:
  /// **'{count} verified'**
  String reviewSummaryVerified(int count);

  /// No description provided for @reviewSummaryAttention.
  ///
  /// In en, this message translates to:
  /// **'{count} need attention'**
  String reviewSummaryAttention(int count);

  /// No description provided for @reviewSummaryMissingAnswers.
  ///
  /// In en, this message translates to:
  /// **'{count} without an answer'**
  String reviewSummaryMissingAnswers(int count);

  /// No description provided for @reviewFormat.
  ///
  /// In en, this message translates to:
  /// **'Format: {name}'**
  String reviewFormat(String name);

  /// No description provided for @reviewFormatUnknown.
  ///
  /// In en, this message translates to:
  /// **'No verified format linked, so question-count checks are skipped.'**
  String get reviewFormatUnknown;

  /// No description provided for @reviewReparse.
  ///
  /// In en, this message translates to:
  /// **'Parse again'**
  String get reviewReparse;

  /// No description provided for @reviewReparsed.
  ///
  /// In en, this message translates to:
  /// **'Questions parsed again. Your reviewed questions were kept.'**
  String get reviewReparsed;

  /// No description provided for @reviewSegmentationPending.
  ///
  /// In en, this message translates to:
  /// **'Questions will appear after the text has been extracted.'**
  String get reviewSegmentationPending;

  /// No description provided for @reviewSegmentationFailed.
  ///
  /// In en, this message translates to:
  /// **'Questions could not be parsed from this paper.'**
  String get reviewSegmentationFailed;

  /// No description provided for @reviewNoQuestions.
  ///
  /// In en, this message translates to:
  /// **'No questions in this view.'**
  String get reviewNoQuestions;

  /// No description provided for @filterAllQuestions.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAllQuestions;

  /// No description provided for @filterNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get filterNeedsAttention;

  /// No description provided for @filterVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get filterVerified;

  /// No description provided for @filterRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get filterRejected;

  /// No description provided for @documentQuestionsFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No questions found} =1{1 question found} other{{count} questions found}}'**
  String documentQuestionsFound(int count);

  /// No description provided for @questionNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Q.{number}'**
  String questionNumberLabel(int number);

  /// No description provided for @questionSource.
  ///
  /// In en, this message translates to:
  /// **'From {filename}, page {page}'**
  String questionSource(String filename, int page);

  /// No description provided for @questionLabelSource.
  ///
  /// In en, this message translates to:
  /// **'From your PDF'**
  String get questionLabelSource;

  /// No description provided for @questionLabelAi.
  ///
  /// In en, this message translates to:
  /// **'AI-generated'**
  String get questionLabelAi;

  /// No description provided for @questionStatusVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get questionStatusVerified;

  /// No description provided for @questionStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get questionStatusRejected;

  /// No description provided for @questionStatusUnverified.
  ///
  /// In en, this message translates to:
  /// **'Not reviewed'**
  String get questionStatusUnverified;

  /// No description provided for @questionTitle.
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get questionTitle;

  /// No description provided for @fieldStem.
  ///
  /// In en, this message translates to:
  /// **'Question text'**
  String get fieldStem;

  /// No description provided for @fieldOptions.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get fieldOptions;

  /// No description provided for @fieldOption.
  ///
  /// In en, this message translates to:
  /// **'Option {label}'**
  String fieldOption(String label);

  /// No description provided for @addOption.
  ///
  /// In en, this message translates to:
  /// **'Add option'**
  String get addOption;

  /// No description provided for @fieldCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get fieldCorrectAnswer;

  /// No description provided for @answerNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get answerNotSet;

  /// No description provided for @fieldExplanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation (optional)'**
  String get fieldExplanation;

  /// No description provided for @topicSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested topic. Approving the question confirms it.'**
  String get topicSuggested;

  /// No description provided for @topicNone.
  ///
  /// In en, this message translates to:
  /// **'No topic'**
  String get topicNone;

  /// No description provided for @fieldImageDependent.
  ///
  /// In en, this message translates to:
  /// **'Needs the original figure or image'**
  String get fieldImageDependent;

  /// No description provided for @sharedPassage.
  ///
  /// In en, this message translates to:
  /// **'Shared passage (Q.{first} to Q.{last})'**
  String sharedPassage(int first, int last);

  /// No description provided for @sourcePageText.
  ///
  /// In en, this message translates to:
  /// **'Source page text'**
  String get sourcePageText;

  /// No description provided for @sourcePageLoadError.
  ///
  /// In en, this message translates to:
  /// **'The page text could not be loaded.'**
  String get sourcePageLoadError;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @questionApproved.
  ///
  /// In en, this message translates to:
  /// **'Question approved'**
  String get questionApproved;

  /// No description provided for @questionRejected.
  ///
  /// In en, this message translates to:
  /// **'Question rejected'**
  String get questionRejected;

  /// No description provided for @cannotVerify.
  ///
  /// In en, this message translates to:
  /// **'Fix the listed problems before approving.'**
  String get cannotVerify;

  /// No description provided for @openIssues.
  ///
  /// In en, this message translates to:
  /// **'Problems to check'**
  String get openIssues;

  /// No description provided for @bankTitle.
  ///
  /// In en, this message translates to:
  /// **'Question bank'**
  String get bankTitle;

  /// No description provided for @bankSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search questions'**
  String get bankSearchHint;

  /// No description provided for @bankEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No questions yet'**
  String get bankEmptyTitle;

  /// No description provided for @bankEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Import a previous-year paper in Study, then Imported papers. Its questions appear here for review, and reviewed questions can be practised.'**
  String get bankEmptyMessage;

  /// No description provided for @bankLoadError.
  ///
  /// In en, this message translates to:
  /// **'Questions could not be loaded.'**
  String get bankLoadError;

  /// No description provided for @practiceHubTitle.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get practiceHubTitle;

  /// No description provided for @practiceStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Practice questions'**
  String get practiceStartTitle;

  /// No description provided for @practiceStartMessage.
  ///
  /// In en, this message translates to:
  /// **'Untimed. You see whether you are right after each answer.'**
  String get practiceStartMessage;

  /// No description provided for @practiceStart.
  ///
  /// In en, this message translates to:
  /// **'Start practice'**
  String get practiceStart;

  /// No description provided for @practiceSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up practice'**
  String get practiceSetupTitle;

  /// No description provided for @practiceMixed.
  ///
  /// In en, this message translates to:
  /// **'Mixed (all subjects)'**
  String get practiceMixed;

  /// No description provided for @practiceSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get practiceSubject;

  /// No description provided for @practiceTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic (optional)'**
  String get practiceTopic;

  /// No description provided for @practiceTopicAny.
  ///
  /// In en, this message translates to:
  /// **'Any topic'**
  String get practiceTopicAny;

  /// No description provided for @practiceCount.
  ///
  /// In en, this message translates to:
  /// **'Number of questions'**
  String get practiceCount;

  /// No description provided for @practiceIncludeUnverified.
  ///
  /// In en, this message translates to:
  /// **'Include questions not yet reviewed'**
  String get practiceIncludeUnverified;

  /// No description provided for @practiceIncludeUnverifiedHint.
  ///
  /// In en, this message translates to:
  /// **'They are labelled, and their answers may contain extraction mistakes.'**
  String get practiceIncludeUnverifiedHint;

  /// No description provided for @practiceNoQuestions.
  ///
  /// In en, this message translates to:
  /// **'No reviewed questions match. Approve questions in the question bank, or include ones not yet reviewed.'**
  String get practiceNoQuestions;

  /// No description provided for @mockTestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Mock tests'**
  String get mockTestsTitle;

  /// No description provided for @mockTestsMessage.
  ///
  /// In en, this message translates to:
  /// **'Timed tests built only from verified official exam formats.'**
  String get mockTestsMessage;

  /// No description provided for @mockTestsNone.
  ///
  /// In en, this message translates to:
  /// **'No verified exam formats are available yet.'**
  String get mockTestsNone;

  /// No description provided for @mockTestDetails.
  ///
  /// In en, this message translates to:
  /// **'{questions} questions · {minutes} min'**
  String mockTestDetails(int questions, int minutes);

  /// No description provided for @mockNegative.
  ///
  /// In en, this message translates to:
  /// **'−{marks} per wrong answer'**
  String mockNegative(String marks);

  /// No description provided for @mockStart.
  ///
  /// In en, this message translates to:
  /// **'Start mock test'**
  String get mockStart;

  /// No description provided for @mockFormatIncomplete.
  ///
  /// In en, this message translates to:
  /// **'This exam format is missing official details (marks, negative marking or time), so this mock is not available yet.'**
  String get mockFormatIncomplete;

  /// No description provided for @mockUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not enough reviewed questions yet:'**
  String get mockUnavailable;

  /// No description provided for @mockSectionShort.
  ///
  /// In en, this message translates to:
  /// **'{subject}: {available} of {needed}'**
  String mockSectionShort(String subject, int available, int needed);

  /// No description provided for @mockConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Start the mock test?'**
  String get mockConfirmTitle;

  /// No description provided for @mockConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'The timer starts now and keeps running even if you close the app. The test is submitted automatically when time is up.'**
  String get mockConfirmMessage;

  /// No description provided for @reviewToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewToolsTitle;

  /// No description provided for @bookmarksTitle.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarksTitle;

  /// No description provided for @bookmarksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No bookmarked questions.'**
  String get bookmarksEmpty;

  /// No description provided for @incorrectTitle.
  ///
  /// In en, this message translates to:
  /// **'Questions to revisit'**
  String get incorrectTitle;

  /// No description provided for @incorrectEmpty.
  ///
  /// In en, this message translates to:
  /// **'No incorrect answers to review.'**
  String get incorrectEmpty;

  /// No description provided for @questionBankOpen.
  ///
  /// In en, this message translates to:
  /// **'Question bank'**
  String get questionBankOpen;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent sessions'**
  String get historyTitle;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your practice sessions will appear here.'**
  String get historyEmpty;

  /// No description provided for @historyPractice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get historyPractice;

  /// No description provided for @historyMock.
  ///
  /// In en, this message translates to:
  /// **'Mock: {name}'**
  String historyMock(String name);

  /// No description provided for @historyInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get historyInProgress;

  /// No description provided for @historyScore.
  ///
  /// In en, this message translates to:
  /// **'{score} / {max}'**
  String historyScore(String score, String max);

  /// No description provided for @sessionQuestionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String sessionQuestionOf(int current, int total);

  /// No description provided for @sessionNotReviewed.
  ///
  /// In en, this message translates to:
  /// **'Not yet reviewed'**
  String get sessionNotReviewed;

  /// No description provided for @sessionPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get sessionPrevious;

  /// No description provided for @sessionNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get sessionNext;

  /// No description provided for @sessionSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get sessionSubmit;

  /// No description provided for @sessionFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get sessionFinish;

  /// No description provided for @sessionCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get sessionCorrect;

  /// No description provided for @sessionIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect'**
  String get sessionIncorrect;

  /// No description provided for @sessionCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer: ({label})'**
  String sessionCorrectAnswer(String label);

  /// No description provided for @sessionSavedOffline.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device. It will be sent when you are back online.'**
  String get sessionSavedOffline;

  /// No description provided for @sessionFeedbackOffline.
  ///
  /// In en, this message translates to:
  /// **'Feedback will appear when you are back online.'**
  String get sessionFeedbackOffline;

  /// No description provided for @sessionSubmitTitle.
  ///
  /// In en, this message translates to:
  /// **'Submit now?'**
  String get sessionSubmitTitle;

  /// No description provided for @sessionUnanswered.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{All questions are answered.} =1{1 question is unanswered.} other{{count} questions are unanswered.}}'**
  String sessionUnanswered(int count);

  /// No description provided for @sessionTimeUp.
  ///
  /// In en, this message translates to:
  /// **'Time is up. Your saved answers were submitted.'**
  String get sessionTimeUp;

  /// No description provided for @sessionTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'Time left {time}'**
  String sessionTimeLeft(String time);

  /// No description provided for @sessionQuestionRemoved.
  ///
  /// In en, this message translates to:
  /// **'This question was removed from the question bank.'**
  String get sessionQuestionRemoved;

  /// No description provided for @sessionLoadError.
  ///
  /// In en, this message translates to:
  /// **'This session could not be loaded.'**
  String get sessionLoadError;

  /// No description provided for @sessionOfflineOpen.
  ///
  /// In en, this message translates to:
  /// **'Opening a session needs a connection. Answers you give during a session are saved on this device if the connection drops.'**
  String get sessionOfflineOpen;

  /// No description provided for @sessionPalette.
  ///
  /// In en, this message translates to:
  /// **'All questions'**
  String get sessionPalette;

  /// No description provided for @sessionBookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get sessionBookmark;

  /// No description provided for @sessionRemoveBookmark.
  ///
  /// In en, this message translates to:
  /// **'Remove bookmark'**
  String get sessionRemoveBookmark;

  /// No description provided for @sessionSubmitFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not submit. Your answers are saved; try again when you are online.'**
  String get sessionSubmitFailed;

  /// No description provided for @resultTitle.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get resultTitle;

  /// No description provided for @resultScore.
  ///
  /// In en, this message translates to:
  /// **'{score} of {max}'**
  String resultScore(String score, String max);

  /// No description provided for @resultAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Accuracy {percent}%'**
  String resultAccuracy(int percent);

  /// No description provided for @resultAccuracyNone.
  ///
  /// In en, this message translates to:
  /// **'No questions attempted'**
  String get resultAccuracyNone;

  /// No description provided for @resultTime.
  ///
  /// In en, this message translates to:
  /// **'Time taken {time}'**
  String resultTime(String time);

  /// No description provided for @resultCounts.
  ///
  /// In en, this message translates to:
  /// **'{correct} correct · {wrong} wrong · {unattempted} unattempted'**
  String resultCounts(int correct, int wrong, int unattempted);

  /// No description provided for @resultHowScored.
  ///
  /// In en, this message translates to:
  /// **'How this score was calculated'**
  String get resultHowScored;

  /// No description provided for @resultSections.
  ///
  /// In en, this message translates to:
  /// **'By section'**
  String get resultSections;

  /// No description provided for @resultTopics.
  ///
  /// In en, this message translates to:
  /// **'By topic'**
  String get resultTopics;

  /// No description provided for @resultReviewAnswers.
  ///
  /// In en, this message translates to:
  /// **'Review answers'**
  String get resultReviewAnswers;

  /// No description provided for @resultYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer: ({label})'**
  String resultYourAnswer(String label);

  /// No description provided for @resultNotAnswered.
  ///
  /// In en, this message translates to:
  /// **'Not answered'**
  String get resultNotAnswered;

  /// No description provided for @resultSubmittedTimeUp.
  ///
  /// In en, this message translates to:
  /// **'Submitted automatically when time was up.'**
  String get resultSubmittedTimeUp;

  /// No description provided for @revisionTitle.
  ///
  /// In en, this message translates to:
  /// **'Revision'**
  String get revisionTitle;

  /// No description provided for @revisionDueTitle.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get revisionDueTitle;

  /// No description provided for @revisionDueCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 card to revise} other{{count} cards to revise}}'**
  String revisionDueCount(int count);

  /// No description provided for @revisionOverdueCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 of them is overdue} other{{count} of them are overdue}}'**
  String revisionOverdueCount(int count);

  /// No description provided for @revisionStart.
  ///
  /// In en, this message translates to:
  /// **'Start revision'**
  String get revisionStart;

  /// No description provided for @revisionNothingDue.
  ///
  /// In en, this message translates to:
  /// **'Nothing to revise today.'**
  String get revisionNothingDue;

  /// No description provided for @revisionNextReview.
  ///
  /// In en, this message translates to:
  /// **'Next review: {when}'**
  String revisionNextReview(String when);

  /// No description provided for @revisionUpcomingTitle.
  ///
  /// In en, this message translates to:
  /// **'Next 7 days'**
  String get revisionUpcomingTitle;

  /// No description provided for @revisionScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Revision schedule'**
  String get revisionScheduleTitle;

  /// No description provided for @revisionLadder.
  ///
  /// In en, this message translates to:
  /// **'Review on day {days} after adding a card'**
  String revisionLadder(String days);

  /// No description provided for @revisionLadderExplanation.
  ///
  /// In en, this message translates to:
  /// **'Remembering moves a card to the next review day; after the last one the gap keeps doubling. Hard repeats with a shorter gap. Forgetting starts the card again from the first day.'**
  String get revisionLadderExplanation;

  /// No description provided for @revisionEditSchedule.
  ///
  /// In en, this message translates to:
  /// **'Change schedule'**
  String get revisionEditSchedule;

  /// No description provided for @revisionScheduleHelp.
  ///
  /// In en, this message translates to:
  /// **'Days after you add a card when it comes back for review. Changes apply to future reviews; cards keep their current due dates.'**
  String get revisionScheduleHelp;

  /// No description provided for @revisionScheduleField.
  ///
  /// In en, this message translates to:
  /// **'Review days'**
  String get revisionScheduleField;

  /// No description provided for @revisionScheduleFieldHint.
  ///
  /// In en, this message translates to:
  /// **'For example: 1, 4, 7'**
  String get revisionScheduleFieldHint;

  /// No description provided for @revisionScheduleInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 1 to {maxSteps} different days between 1 and {maxDay}.'**
  String revisionScheduleInvalid(int maxSteps, int maxDay);

  /// No description provided for @revisionScheduleReset.
  ///
  /// In en, this message translates to:
  /// **'Use 1, 4, 7'**
  String get revisionScheduleReset;

  /// No description provided for @revisionScheduleSaved.
  ///
  /// In en, this message translates to:
  /// **'Revision schedule saved.'**
  String get revisionScheduleSaved;

  /// No description provided for @revisionAllCards.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 card} other{All cards ({count})}}'**
  String revisionAllCards(int count);

  /// No description provided for @revisionEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No flashcards yet'**
  String get revisionEmptyTitle;

  /// No description provided for @revisionEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a concept to revision from its details page, or add questions from Practice → Bookmarks or Questions to revisit.'**
  String get revisionEmptyMessage;

  /// No description provided for @revisionLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your flashcards.'**
  String get revisionLoadError;

  /// No description provided for @revisionSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save. Please try again.'**
  String get revisionSaveError;

  /// No description provided for @revisionRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get revisionRemove;

  /// No description provided for @revisionRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from revision.'**
  String get revisionRemoved;

  /// No description provided for @revisionDueToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get revisionDueToday;

  /// No description provided for @revisionDueTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get revisionDueTomorrow;

  /// No description provided for @revisionDueInDays.
  ///
  /// In en, this message translates to:
  /// **'In {days} days'**
  String revisionDueInDays(int days);

  /// No description provided for @revisionOverdueBy.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day overdue} other{{days} days overdue}}'**
  String revisionOverdueBy(int days);

  /// No description provided for @revisionReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Revise'**
  String get revisionReviewTitle;

  /// No description provided for @revisionCardPosition.
  ///
  /// In en, this message translates to:
  /// **'Card {position} of {total}'**
  String revisionCardPosition(int position, int total);

  /// No description provided for @revisionShowAnswer.
  ///
  /// In en, this message translates to:
  /// **'Show answer'**
  String get revisionShowAnswer;

  /// No description provided for @revisionAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get revisionAnswer;

  /// No description provided for @revisionNoNotes.
  ///
  /// In en, this message translates to:
  /// **'No notes for this concept. Try to recall what you know about it.'**
  String get revisionNoNotes;

  /// No description provided for @revisionHowWell.
  ///
  /// In en, this message translates to:
  /// **'How well did you remember it?'**
  String get revisionHowWell;

  /// No description provided for @revisionDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You revised 1 card} other{You revised {count} cards}}'**
  String revisionDone(int count);

  /// No description provided for @ratingAgain.
  ///
  /// In en, this message translates to:
  /// **'Forgot'**
  String get ratingAgain;

  /// No description provided for @ratingHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get ratingHard;

  /// No description provided for @ratingGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get ratingGood;

  /// No description provided for @ratingEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get ratingEasy;

  /// No description provided for @cardOriginNotes.
  ///
  /// In en, this message translates to:
  /// **'Your notes'**
  String get cardOriginNotes;

  /// No description provided for @cardOriginPaper.
  ///
  /// In en, this message translates to:
  /// **'From your PDF'**
  String get cardOriginPaper;

  /// No description provided for @cardOriginPaperPage.
  ///
  /// In en, this message translates to:
  /// **'From your PDF · {file}, p. {page}'**
  String cardOriginPaperPage(String file, int page);

  /// No description provided for @cardReasonIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Answered wrong in practice'**
  String get cardReasonIncorrect;

  /// No description provided for @conceptAddToRevision.
  ///
  /// In en, this message translates to:
  /// **'Add to revision'**
  String get conceptAddToRevision;

  /// No description provided for @conceptInRevision.
  ///
  /// In en, this message translates to:
  /// **'In revision'**
  String get conceptInRevision;

  /// No description provided for @revisionAddAll.
  ///
  /// In en, this message translates to:
  /// **'Revise these'**
  String get revisionAddAll;

  /// No description provided for @revisionQuestionsAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No new cards added.} =1{1 card added to revision.} other{{count} cards added to revision.}}'**
  String revisionQuestionsAdded(int count);

  /// No description provided for @revisionQuestionsAlreadyAdded.
  ///
  /// In en, this message translates to:
  /// **'{count} already in revision.'**
  String revisionQuestionsAlreadyAdded(int count);

  /// No description provided for @revisionQuestionsNotEligible.
  ///
  /// In en, this message translates to:
  /// **'{count} not added: only reviewed questions with an answer and no figure can be revised.'**
  String revisionQuestionsNotEligible(int count);

  /// No description provided for @homeRevisionNoneToday.
  ///
  /// In en, this message translates to:
  /// **'No revision due today. Next: {when}.'**
  String homeRevisionNoneToday(String when);

  /// No description provided for @homeRevisionEmpty.
  ///
  /// In en, this message translates to:
  /// **'No flashcards yet. Add concepts or questions to revision.'**
  String get homeRevisionEmpty;

  /// No description provided for @reminderSwitch.
  ///
  /// In en, this message translates to:
  /// **'Daily study reminder'**
  String get reminderSwitch;

  /// No description provided for @reminderOn.
  ///
  /// In en, this message translates to:
  /// **'Every day at {time}'**
  String reminderOn(String time);

  /// No description provided for @reminderOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get reminderOff;

  /// No description provided for @reminderNeedsTime.
  ///
  /// In en, this message translates to:
  /// **'Choose a reminder time to switch it on.'**
  String get reminderNeedsTime;

  /// No description provided for @reminderBlocked.
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off for PrepLoop. Allow them in system settings to get reminders.'**
  String get reminderBlocked;

  /// No description provided for @reminderFailed.
  ///
  /// In en, this message translates to:
  /// **'The reminder could not be set.'**
  String get reminderFailed;

  /// No description provided for @reminderUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Reminders work in the Android and iOS apps.'**
  String get reminderUnsupported;

  /// No description provided for @reminderOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open notification settings'**
  String get reminderOpenSettings;

  /// No description provided for @reminderNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to study'**
  String get reminderNotificationTitle;

  /// No description provided for @reminderNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Open PrepLoop to see what to revise today.'**
  String get reminderNotificationBody;

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Study reminders'**
  String get reminderChannelName;

  /// No description provided for @topicAccuracy.
  ///
  /// In en, this message translates to:
  /// **'{percent} correct over {answered} answers'**
  String topicAccuracy(String percent, int answered);

  /// No description provided for @topicForgotten.
  ///
  /// In en, this message translates to:
  /// **'forgotten in {forgot} of {reviews} flashcard reviews'**
  String topicForgotten(int forgot, int reviews);

  /// No description provided for @planRevisionTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Revise 1 flashcard} other{Revise {count} flashcards}}'**
  String planRevisionTitle(int count);

  /// No description provided for @planWeakTopicTitle.
  ///
  /// In en, this message translates to:
  /// **'Practise {topic}'**
  String planWeakTopicTitle(String topic);

  /// No description provided for @planMixedTitle.
  ///
  /// In en, this message translates to:
  /// **'Practise mixed questions'**
  String get planMixedTitle;

  /// No description provided for @planMockTitle.
  ///
  /// In en, this message translates to:
  /// **'Take a mock test: {name}'**
  String planMockTitle(String name);

  /// No description provided for @planMinutes.
  ///
  /// In en, this message translates to:
  /// **'about {minutes} min'**
  String planMinutes(int minutes);

  /// No description provided for @planStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get planStart;

  /// No description provided for @reasonCardsDue.
  ///
  /// In en, this message translates to:
  /// **'{due} due today'**
  String reasonCardsDue(int due);

  /// No description provided for @reasonCardsDueOverdue.
  ///
  /// In en, this message translates to:
  /// **'{due} due today, {overdue} overdue'**
  String reasonCardsDueOverdue(int due, int overdue);

  /// No description provided for @reasonBelowThreshold.
  ///
  /// In en, this message translates to:
  /// **'below {threshold}'**
  String reasonBelowThreshold(String threshold);

  /// No description provided for @reasonNoPracticeData.
  ///
  /// In en, this message translates to:
  /// **'No practice answers yet; practising shows which topics need work'**
  String get reasonNoPracticeData;

  /// No description provided for @reasonNoWeakTopic.
  ///
  /// In en, this message translates to:
  /// **'No weak topic found yet (a topic is judged after {min} answers)'**
  String reasonNoWeakTopic(int min);

  /// No description provided for @reasonMockNever.
  ///
  /// In en, this message translates to:
  /// **'You have not taken a mock test yet.'**
  String get reasonMockNever;

  /// No description provided for @reasonMockSince.
  ///
  /// In en, this message translates to:
  /// **'Last mock test {days} days ago.'**
  String reasonMockSince(int days);

  /// No description provided for @reasonExamIn.
  ///
  /// In en, this message translates to:
  /// **'Exam in {days} days.'**
  String reasonExamIn(int days);

  /// No description provided for @planGoal.
  ///
  /// In en, this message translates to:
  /// **'About {planned} min planned for your {goal}-minute daily goal.'**
  String planGoal(int planned, int goal);

  /// No description provided for @planNoGoal.
  ///
  /// In en, this message translates to:
  /// **'Set a daily study goal in Profile to fit the plan to your time.'**
  String get planNoGoal;

  /// No description provided for @planOffline.
  ///
  /// In en, this message translates to:
  /// **'Practice suggestions need a connection, so only revision is planned.'**
  String get planOffline;

  /// No description provided for @planEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned for today: no flashcards are due.'**
  String get planEmpty;

  /// No description provided for @homeWeakOffline.
  ///
  /// In en, this message translates to:
  /// **'Practice statistics need a connection.'**
  String get homeWeakOffline;

  /// No description provided for @homeWeakNone.
  ///
  /// In en, this message translates to:
  /// **'No weak topics: every topic with enough data is at {threshold} correct or better.'**
  String homeWeakNone(String threshold);

  /// No description provided for @homeWeakNeedMore.
  ///
  /// In en, this message translates to:
  /// **'Not enough data yet. A topic is judged after {answers} practice answers or {reviews} flashcard reviews.'**
  String homeWeakNeedMore(int answers, int reviews);

  /// No description provided for @homeSeeProgress.
  ///
  /// In en, this message translates to:
  /// **'See progress'**
  String get homeSeeProgress;

  /// No description provided for @progressSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Practice overview'**
  String get progressSummaryTitle;

  /// No description provided for @progressAnswered.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 practice answer} other{{count} practice answers}}'**
  String progressAnswered(int count);

  /// No description provided for @progressAccuracy.
  ///
  /// In en, this message translates to:
  /// **'{percent} correct'**
  String progressAccuracy(String percent);

  /// No description provided for @progressSessions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 session} other{{count} sessions}}'**
  String progressSessions(int count);

  /// No description provided for @progressDailyTitle.
  ///
  /// In en, this message translates to:
  /// **'Questions answered, last {days} days'**
  String progressDailyTitle(int days);

  /// No description provided for @progressChartSummary.
  ///
  /// In en, this message translates to:
  /// **'{total} in the last {days} days'**
  String progressChartSummary(int total, int days);

  /// No description provided for @progressSubjectsTitle.
  ///
  /// In en, this message translates to:
  /// **'By subject'**
  String get progressSubjectsTitle;

  /// No description provided for @progressNoAnswers.
  ///
  /// In en, this message translates to:
  /// **'No practice answers yet.'**
  String get progressNoAnswers;

  /// No description provided for @progressSubjectRow.
  ///
  /// In en, this message translates to:
  /// **'{percent} correct over {answered} answers'**
  String progressSubjectRow(String percent, int answered);

  /// No description provided for @progressNotEnough.
  ///
  /// In en, this message translates to:
  /// **'Not enough answers yet ({answered} of {min})'**
  String progressNotEnough(int answered, int min);

  /// No description provided for @progressMocksTitle.
  ///
  /// In en, this message translates to:
  /// **'Mock tests'**
  String get progressMocksTitle;

  /// No description provided for @progressMocksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No mock tests taken yet.'**
  String get progressMocksEmpty;

  /// No description provided for @progressMockScore.
  ///
  /// In en, this message translates to:
  /// **'{score} / {max}'**
  String progressMockScore(String score, String max);

  /// No description provided for @progressMockTimeUp.
  ///
  /// In en, this message translates to:
  /// **'Submitted when time ran out'**
  String get progressMockTimeUp;

  /// No description provided for @progressTopicsTitle.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get progressTopicsTitle;

  /// No description provided for @progressTopicsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Topic results appear once practised questions or flashcards have a topic.'**
  String get progressTopicsEmpty;

  /// No description provided for @progressWeakBadge.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get progressWeakBadge;

  /// No description provided for @progressTrendImproving.
  ///
  /// In en, this message translates to:
  /// **'Improving'**
  String get progressTrendImproving;

  /// No description provided for @progressTrendSteady.
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get progressTrendSteady;

  /// No description provided for @progressTrendDeclining.
  ///
  /// In en, this message translates to:
  /// **'Declining'**
  String get progressTrendDeclining;

  /// No description provided for @progressNeedsData.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more topic needs more data before it is judged.} other{{count} more topics need more data before they are judged.}}'**
  String progressNeedsData(int count);

  /// No description provided for @progressRevisionTitle.
  ///
  /// In en, this message translates to:
  /// **'Flashcard recall'**
  String get progressRevisionTitle;

  /// No description provided for @progressRevisionSummary.
  ///
  /// In en, this message translates to:
  /// **'{reviews} reviews, forgotten {forgot} times in the last {days} days'**
  String progressRevisionSummary(int reviews, int forgot, int days);

  /// No description provided for @progressRevisionEmpty.
  ///
  /// In en, this message translates to:
  /// **'No flashcard reviews in the last {days} days.'**
  String progressRevisionEmpty(int days);

  /// No description provided for @progressOffline.
  ///
  /// In en, this message translates to:
  /// **'Practice statistics could not be loaded. Check your connection.'**
  String get progressOffline;

  /// No description provided for @progressRules.
  ///
  /// In en, this message translates to:
  /// **'A topic is weak when it is below {accuracy} correct after at least {answers} answers, or forgotten in {forget} or more of at least {reviews} flashcard reviews. Trends compare the last {recentDays} days with earlier answers.'**
  String progressRules(String accuracy, int answers, String forget, int reviews, int recentDays);

  /// No description provided for @aiAssistTitle.
  ///
  /// In en, this message translates to:
  /// **'AI assistance'**
  String get aiAssistTitle;

  /// No description provided for @aiReviewNote.
  ///
  /// In en, this message translates to:
  /// **'AI output is a draft. It is labelled \"AI-generated\" and must be reviewed before learners see it.'**
  String get aiReviewNote;

  /// No description provided for @aiProvenance.
  ///
  /// In en, this message translates to:
  /// **'AI-generated by {model} (prompt {version})'**
  String aiProvenance(String model, String version);

  /// No description provided for @aiBasedOnQuestion.
  ///
  /// In en, this message translates to:
  /// **'based on a reviewed question'**
  String get aiBasedOnQuestion;

  /// No description provided for @aiDraftLabel.
  ///
  /// In en, this message translates to:
  /// **'AI-generated draft, not reviewed'**
  String get aiDraftLabel;

  /// No description provided for @aiExplanationApproved.
  ///
  /// In en, this message translates to:
  /// **'AI-generated explanation (approved)'**
  String get aiExplanationApproved;

  /// No description provided for @aiExplanationLabel.
  ///
  /// In en, this message translates to:
  /// **'AI-generated explanation'**
  String get aiExplanationLabel;

  /// No description provided for @aiUnsure.
  ///
  /// In en, this message translates to:
  /// **'The AI was not sure the given answer is right. Check the answer before approving.'**
  String get aiUnsure;

  /// No description provided for @aiApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get aiApprove;

  /// No description provided for @aiEditApprove.
  ///
  /// In en, this message translates to:
  /// **'Edit and approve'**
  String get aiEditApprove;

  /// No description provided for @aiDraftExplanation.
  ///
  /// In en, this message translates to:
  /// **'Draft an explanation with AI'**
  String get aiDraftExplanation;

  /// No description provided for @aiSuggestTopic.
  ///
  /// In en, this message translates to:
  /// **'Suggest a topic with AI'**
  String get aiSuggestTopic;

  /// No description provided for @aiNoTopic.
  ///
  /// In en, this message translates to:
  /// **'The AI found no matching topic. Choose one yourself.'**
  String get aiNoTopic;

  /// No description provided for @aiGenerateSimilar.
  ///
  /// In en, this message translates to:
  /// **'Generate similar practice questions'**
  String get aiGenerateSimilar;

  /// No description provided for @aiApproveFirst.
  ///
  /// In en, this message translates to:
  /// **'Approve this question first; AI only works from reviewed questions with an answer.'**
  String get aiApproveFirst;

  /// No description provided for @aiGenerateTitle.
  ///
  /// In en, this message translates to:
  /// **'Generate practice questions'**
  String get aiGenerateTitle;

  /// No description provided for @aiGenerate.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get aiGenerate;

  /// No description provided for @aiGenerateFromQuestionNotice.
  ///
  /// In en, this message translates to:
  /// **'New questions are written by AI on the same topic. They are saved as AI-generated and unreviewed, and never count as previous-year questions.'**
  String get aiGenerateFromQuestionNotice;

  /// No description provided for @aiGenerateFromConcept.
  ///
  /// In en, this message translates to:
  /// **'Practice questions from my notes (AI)'**
  String get aiGenerateFromConcept;

  /// No description provided for @aiConceptNotice.
  ///
  /// In en, this message translates to:
  /// **'The concept title and your notes are sent to the AI service to write questions. The questions are saved as AI-generated and need review in the question bank before practice.'**
  String get aiConceptNotice;

  /// No description provided for @aiGenerated.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No usable questions were generated.} =1{1 AI question added to the question bank for review.} other{{count} AI questions added to the question bank for review.}}'**
  String aiGenerated(int count);

  /// No description provided for @aiGeneratedRejected.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 was rejected by the checks.} other{{count} were rejected by the checks.}}'**
  String aiGeneratedRejected(int count);

  /// No description provided for @aiErrorOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline. AI assistance needs a connection.'**
  String get aiErrorOffline;

  /// No description provided for @aiErrorDisabled.
  ///
  /// In en, this message translates to:
  /// **'AI assistance is not set up on the server.'**
  String get aiErrorDisabled;

  /// No description provided for @aiErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The AI service is not available right now. Please try again in a moment.'**
  String get aiErrorUnavailable;

  /// No description provided for @aiErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many AI requests. Please try again later.'**
  String get aiErrorRateLimited;

  /// No description provided for @aiErrorNotEligible.
  ///
  /// In en, this message translates to:
  /// **'AI can only work from reviewed questions with an answer and no figure.'**
  String get aiErrorNotEligible;

  /// No description provided for @aiErrorExplanationExists.
  ///
  /// In en, this message translates to:
  /// **'This question already has an explanation.'**
  String get aiErrorExplanationExists;

  /// No description provided for @aiErrorTopicSet.
  ///
  /// In en, this message translates to:
  /// **'This question already has a topic.'**
  String get aiErrorTopicSet;

  /// No description provided for @aiErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get aiErrorGeneric;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get reportTitle;

  /// No description provided for @reportNote.
  ///
  /// In en, this message translates to:
  /// **'What is wrong? (optional)'**
  String get reportNote;

  /// No description provided for @reportSend.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get reportSend;

  /// No description provided for @reportSent.
  ///
  /// In en, this message translates to:
  /// **'Thanks. The question goes back for review.'**
  String get reportSent;

  /// No description provided for @reportWrongAnswer.
  ///
  /// In en, this message translates to:
  /// **'The answer is wrong'**
  String get reportWrongAnswer;

  /// No description provided for @reportUnclear.
  ///
  /// In en, this message translates to:
  /// **'The question is unclear'**
  String get reportUnclear;

  /// No description provided for @reportIncorrectContent.
  ///
  /// In en, this message translates to:
  /// **'The content is incorrect'**
  String get reportIncorrectContent;

  /// No description provided for @reportOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get reportOther;

  /// No description provided for @practiceIncludeAi.
  ///
  /// In en, this message translates to:
  /// **'Include AI-generated questions'**
  String get practiceIncludeAi;

  /// No description provided for @practiceIncludeAiHint.
  ///
  /// In en, this message translates to:
  /// **'They are labelled \"AI-generated\" and are not previous-year questions. Mock tests never use them.'**
  String get practiceIncludeAiHint;

  /// No description provided for @topicSuggestedByAi.
  ///
  /// In en, this message translates to:
  /// **'Suggested by AI. Confirm or change it.'**
  String get topicSuggestedByAi;

  /// No description provided for @issueLearnerReport.
  ///
  /// In en, this message translates to:
  /// **'Reported by a learner'**
  String get issueLearnerReport;

  /// No description provided for @issueAiLanguageReview.
  ///
  /// In en, this message translates to:
  /// **'AI-written Hindi: check the language'**
  String get issueAiLanguageReview;

  /// No description provided for @authSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your study account.'**
  String get authSignInTitle;

  /// No description provided for @authCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your study account.'**
  String get authCreateTitle;

  /// No description provided for @authSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'You were signed out. Please sign in again.'**
  String get authSessionExpired;

  /// No description provided for @authName.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get authName;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get authEmailInvalid;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'At least {min} characters'**
  String authPasswordHint(int min);

  /// No description provided for @authPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get authPasswordRequired;

  /// No description provided for @authShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get authHidePassword;

  /// No description provided for @authSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authSignIn;

  /// No description provided for @authCreate.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authCreate;

  /// No description provided for @authNoAccount.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get authNoAccount;

  /// No description provided for @authAgeConfirm.
  ///
  /// In en, this message translates to:
  /// **'I am {age} or older'**
  String authAgeConfirm(int age);

  /// No description provided for @authAgeRequired.
  ///
  /// In en, this message translates to:
  /// **'You must be {age} or older to create an account.'**
  String authAgeRequired(int age);

  /// No description provided for @authHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get authHaveAccount;

  /// No description provided for @authSyncNote.
  ///
  /// In en, this message translates to:
  /// **'Your concepts, flashcards and study plan are saved to your account, so you can continue on another device. Imported papers and practice results are kept on the server for your account only.'**
  String get authSyncNote;

  /// No description provided for @authErrorCredentials.
  ///
  /// In en, this message translates to:
  /// **'Email or password is not correct.'**
  String get authErrorCredentials;

  /// No description provided for @authErrorEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists. Sign in instead.'**
  String get authErrorEmailTaken;

  /// No description provided for @authErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a few minutes and try again.'**
  String get authErrorRateLimited;

  /// No description provided for @authErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Check the email and password and try again.'**
  String get authErrorInvalid;

  /// No description provided for @authErrorOffline.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Connect to the internet to continue.'**
  String get authErrorOffline;

  /// No description provided for @authErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authErrorGeneric;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTitle;

  /// No description provided for @syncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get syncNow;

  /// No description provided for @syncInProgress.
  ///
  /// In en, this message translates to:
  /// **'Syncing…'**
  String get syncInProgress;

  /// No description provided for @syncNever.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get syncNever;

  /// No description provided for @syncDone.
  ///
  /// In en, this message translates to:
  /// **'Synced {when}'**
  String syncDone(String when);

  /// No description provided for @syncPending.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change waiting to sync} other{{count} changes waiting to sync}}'**
  String syncPending(int count);

  /// No description provided for @syncOffline.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Offline. Changes will sync when you are back online.} other{Offline. {count} changes will sync when you are back online.}}'**
  String syncOffline(int count);

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not sync. It will be retried.'**
  String get syncFailed;

  /// No description provided for @accountDevices.
  ///
  /// In en, this message translates to:
  /// **'Signed-in devices'**
  String get accountDevices;

  /// No description provided for @devicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Signed-in devices'**
  String get devicesTitle;

  /// No description provided for @devicesIntro.
  ///
  /// In en, this message translates to:
  /// **'Your account is signed in on these devices. Sign out any you don\'t recognise; they will need your password to sign in again. Only the kind of device is recorded, not its name.'**
  String get devicesIntro;

  /// No description provided for @devicesThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get devicesThisDevice;

  /// No description provided for @devicesLastActive.
  ///
  /// In en, this message translates to:
  /// **'Last active {date}'**
  String devicesLastActive(String date);

  /// No description provided for @devicesSignedInAt.
  ///
  /// In en, this message translates to:
  /// **'Signed in {date}'**
  String devicesSignedInAt(String date);

  /// No description provided for @devicePlatformAndroid.
  ///
  /// In en, this message translates to:
  /// **'Android phone or tablet'**
  String get devicePlatformAndroid;

  /// No description provided for @devicePlatformIos.
  ///
  /// In en, this message translates to:
  /// **'iPhone or iPad'**
  String get devicePlatformIos;

  /// No description provided for @devicePlatformWeb.
  ///
  /// In en, this message translates to:
  /// **'Web browser'**
  String get devicePlatformWeb;

  /// No description provided for @devicePlatformWindows.
  ///
  /// In en, this message translates to:
  /// **'Windows computer'**
  String get devicePlatformWindows;

  /// No description provided for @devicePlatformMacos.
  ///
  /// In en, this message translates to:
  /// **'Mac'**
  String get devicePlatformMacos;

  /// No description provided for @devicePlatformLinux.
  ///
  /// In en, this message translates to:
  /// **'Linux computer'**
  String get devicePlatformLinux;

  /// No description provided for @devicePlatformUnknown.
  ///
  /// In en, this message translates to:
  /// **'Device signed in before this list existed'**
  String get devicePlatformUnknown;

  /// No description provided for @devicesSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get devicesSignOut;

  /// No description provided for @devicesSignOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out {device}?'**
  String devicesSignOutTitle(String device);

  /// No description provided for @devicesSignOutMessage.
  ///
  /// In en, this message translates to:
  /// **'It is signed out straight away. Study data on that device stays there until someone signs in again.'**
  String get devicesSignOutMessage;

  /// No description provided for @devicesSignOutOthers.
  ///
  /// In en, this message translates to:
  /// **'Sign out all other devices'**
  String get devicesSignOutOthers;

  /// No description provided for @devicesSignOutOthersTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out other devices?'**
  String get devicesSignOutOthersTitle;

  /// No description provided for @devicesSignOutOthersMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 other device will be signed out straight away.} other{{count} other devices will be signed out straight away.}}'**
  String devicesSignOutOthersMessage(int count);

  /// No description provided for @devicesSignedOut.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No other devices were signed in.} =1{1 device signed out.} other{{count} devices signed out.}}'**
  String devicesSignedOut(int count);

  /// No description provided for @devicesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load your devices'**
  String get devicesLoadFailed;

  /// No description provided for @answerOriginPaperKey.
  ///
  /// In en, this message translates to:
  /// **'Answer from the paper\'s answer key, as PrepLoop read it.'**
  String get answerOriginPaperKey;

  /// No description provided for @answerOriginPaperInline.
  ///
  /// In en, this message translates to:
  /// **'Answer printed with the question in the paper, as PrepLoop read it.'**
  String get answerOriginPaperInline;

  /// No description provided for @answerOriginAi.
  ///
  /// In en, this message translates to:
  /// **'Answer written by AI with the question. Check it before approving.'**
  String get answerOriginAi;

  /// No description provided for @answerOriginReviewerPaperSaid.
  ///
  /// In en, this message translates to:
  /// **'You set this answer. The paper said {answer}.'**
  String answerOriginReviewerPaperSaid(String answer);

  /// No description provided for @answerOriginReviewerPaperNone.
  ///
  /// In en, this message translates to:
  /// **'You set this answer. The paper gave none.'**
  String get answerOriginReviewerPaperNone;

  /// No description provided for @answerOriginReviewerUnknown.
  ///
  /// In en, this message translates to:
  /// **'You set or changed this answer. What the paper said was not recorded (read before history was kept).'**
  String get answerOriginReviewerUnknown;

  /// No description provided for @approveIsNotOfficial.
  ///
  /// In en, this message translates to:
  /// **'Approving means you checked this question. It is not an official answer key.'**
  String get approveIsNotOfficial;

  /// No description provided for @questionHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit history'**
  String get questionHistoryTitle;

  /// No description provided for @questionHistoryFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the history'**
  String get questionHistoryFailed;

  /// No description provided for @questionHistoryNone.
  ///
  /// In en, this message translates to:
  /// **'No history recorded for this question.'**
  String get questionHistoryNone;

  /// No description provided for @historyReadByRules.
  ///
  /// In en, this message translates to:
  /// **'Read from the paper by PrepLoop'**
  String get historyReadByRules;

  /// No description provided for @historyReadByAi.
  ///
  /// In en, this message translates to:
  /// **'Read from the paper by AI'**
  String get historyReadByAi;

  /// No description provided for @historyGenerated.
  ///
  /// In en, this message translates to:
  /// **'Written by AI'**
  String get historyGenerated;

  /// No description provided for @historyBaseline.
  ///
  /// In en, this message translates to:
  /// **'History starts here (read before history was kept)'**
  String get historyBaseline;

  /// No description provided for @historyEdited.
  ///
  /// In en, this message translates to:
  /// **'Changed in review: {fields}'**
  String historyEdited(String fields);

  /// No description provided for @historyFieldWording.
  ///
  /// In en, this message translates to:
  /// **'wording'**
  String get historyFieldWording;

  /// No description provided for @historyFieldOptions.
  ///
  /// In en, this message translates to:
  /// **'options'**
  String get historyFieldOptions;

  /// No description provided for @historyFieldAnswer.
  ///
  /// In en, this message translates to:
  /// **'answer'**
  String get historyFieldAnswer;

  /// No description provided for @historyFieldExplanation.
  ///
  /// In en, this message translates to:
  /// **'explanation'**
  String get historyFieldExplanation;

  /// No description provided for @historyAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer: {answer}'**
  String historyAnswer(String answer);

  /// No description provided for @historyNoAnswer.
  ///
  /// In en, this message translates to:
  /// **'No answer'**
  String get historyNoAnswer;

  /// No description provided for @syncConflictsKept.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 note was changed on two devices; both versions were kept.} other{{count} notes were changed on two devices; both versions were kept.}}'**
  String syncConflictsKept(int count);

  /// No description provided for @conceptSyncConflictTitle.
  ///
  /// In en, this message translates to:
  /// **'Changed on two devices'**
  String get conceptSyncConflictTitle;

  /// No description provided for @conceptSyncConflictMessage.
  ///
  /// In en, this message translates to:
  /// **'Two devices changed this note before they synced. This copy holds one device\'s version; the note with the same title holds the other. Keep what you need, delete the other note, then remove the sync-conflict tag here.'**
  String get conceptSyncConflictMessage;

  /// No description provided for @plusPlayLabel.
  ///
  /// In en, this message translates to:
  /// **'Bought with Google Play.'**
  String get plusPlayLabel;

  /// No description provided for @plusManageInPlay.
  ///
  /// In en, this message translates to:
  /// **'Manage or cancel in Google Play'**
  String get plusManageInPlay;

  /// No description provided for @plusSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get plusSubscribe;

  /// No description provided for @plusRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get plusRestore;

  /// No description provided for @plusPlayTerms.
  ///
  /// In en, this message translates to:
  /// **'Google Play takes the payment and renews the subscription until you cancel it in Google Play. Plus starts once PrepLoop has checked the purchase with Google.'**
  String get plusPlayTerms;

  /// No description provided for @plusPlayOnly.
  ///
  /// In en, this message translates to:
  /// **'Plus can be bought in the Android app from Google Play.'**
  String get plusPlayOnly;

  /// No description provided for @plusPlayUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google Play could not be reached. Try again later.'**
  String get plusPlayUnavailable;

  /// No description provided for @plusPurchasePending.
  ///
  /// In en, this message translates to:
  /// **'Google Play is waiting for your payment. Plus starts when it is complete.'**
  String get plusPurchasePending;

  /// No description provided for @plusPurchaseAdded.
  ///
  /// In en, this message translates to:
  /// **'Thank you! PrepLoop Plus is on.'**
  String get plusPurchaseAdded;

  /// No description provided for @plusPurchaseRefused.
  ///
  /// In en, this message translates to:
  /// **'Google Play did not confirm this purchase for this account. If you bought Plus with another PrepLoop account, sign in with that one.'**
  String get plusPurchaseRefused;

  /// No description provided for @plusPurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'The purchase couldn\'t be checked right now. It will be checked again; you won\'t be charged twice.'**
  String get plusPurchaseFailed;

  /// No description provided for @sessionSectionOf.
  ///
  /// In en, this message translates to:
  /// **'Section {index} of {count}: {name}'**
  String sessionSectionOf(int index, int count, String name);

  /// No description provided for @sessionSectionHint.
  ///
  /// In en, this message translates to:
  /// **'This section has its own {minutes}-minute timer. When it ends, or when you finish it, the next section opens; you can\'t come back to it.'**
  String sessionSectionHint(int minutes);

  /// No description provided for @sessionFinishSection.
  ///
  /// In en, this message translates to:
  /// **'Finish section'**
  String get sessionFinishSection;

  /// No description provided for @sessionFinishSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Finish this section?'**
  String get sessionFinishSectionTitle;

  /// No description provided for @sessionFinishSectionMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Every question in this section is answered.} =1{1 question in this section is unanswered.} other{{count} questions in this section are unanswered.}} You can\'t come back to this section.'**
  String sessionFinishSectionMessage(int count);

  /// No description provided for @sessionSectionTimeUp.
  ///
  /// In en, this message translates to:
  /// **'Time\'s up for that section. The next section is open.'**
  String get sessionSectionTimeUp;

  /// No description provided for @topicCanonicalSuggested.
  ///
  /// In en, this message translates to:
  /// **'Same as the shared topic \"{topic}\" ({subject})?'**
  String topicCanonicalSuggested(String topic, String subject);

  /// No description provided for @topicCanonicalLinked.
  ///
  /// In en, this message translates to:
  /// **'Counts as the shared topic \"{topic}\" ({subject})'**
  String topicCanonicalLinked(String topic, String subject);

  /// No description provided for @topicCanonicalYes.
  ///
  /// In en, this message translates to:
  /// **'Yes, same'**
  String get topicCanonicalYes;

  /// No description provided for @topicCanonicalNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get topicCanonicalNo;

  /// No description provided for @starterCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Starter check'**
  String get starterCheckTitle;

  /// No description provided for @starterCheckHint.
  ///
  /// In en, this message translates to:
  /// **'A few questions from each subject, with no timer, to see where to start. Answers and explanations come after you submit.'**
  String get starterCheckHint;

  /// No description provided for @starterCheckStart.
  ///
  /// In en, this message translates to:
  /// **'Take a starter check ({count} questions)'**
  String starterCheckStart(int count);

  /// No description provided for @starterCheckDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Where to start'**
  String get starterCheckDoneTitle;

  /// No description provided for @starterCheckDoneMessage.
  ///
  /// In en, this message translates to:
  /// **'The subject and topic results below show where to begin. Your study plan on Home now uses these answers. This is a starting point, not an exam score.'**
  String get starterCheckDoneMessage;

  /// No description provided for @sharedReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report this shared paper'**
  String get sharedReportTitle;

  /// No description provided for @sharedReportIntro.
  ///
  /// In en, this message translates to:
  /// **'This question comes from a paper PrepLoop shares with every learner. Tell the PrepLoop team what\'s wrong; they review every report.'**
  String get sharedReportIntro;

  /// No description provided for @sharedReportRights.
  ///
  /// In en, this message translates to:
  /// **'It shouldn\'t be shared (copyright or permission)'**
  String get sharedReportRights;

  /// No description provided for @sharedReportError.
  ///
  /// In en, this message translates to:
  /// **'Something in it is wrong'**
  String get sharedReportError;

  /// No description provided for @sharedReportOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get sharedReportOther;

  /// No description provided for @sharedReportText.
  ///
  /// In en, this message translates to:
  /// **'What\'s the problem?'**
  String get sharedReportText;

  /// No description provided for @sharedReportTextHelp.
  ///
  /// In en, this message translates to:
  /// **'At least 10 characters. Don\'t include personal details.'**
  String get sharedReportTextHelp;

  /// No description provided for @sharedReportSent.
  ///
  /// In en, this message translates to:
  /// **'Thanks. The PrepLoop team will review it.'**
  String get sharedReportSent;

  /// No description provided for @sharedReportTooMany.
  ///
  /// In en, this message translates to:
  /// **'You\'ve sent 10 reports today. Please try again tomorrow.'**
  String get sharedReportTooMany;

  /// No description provided for @sharedReportFailed.
  ///
  /// In en, this message translates to:
  /// **'The report couldn\'t be sent. Please try again.'**
  String get sharedReportFailed;

  /// No description provided for @markFigureAction.
  ///
  /// In en, this message translates to:
  /// **'Mark a figure on the page'**
  String get markFigureAction;

  /// No description provided for @markFigureTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark the figure'**
  String get markFigureTitle;

  /// No description provided for @markFigureHint.
  ///
  /// In en, this message translates to:
  /// **'Drag a box around the figure on the paper\'s page. PrepLoop keeps that part of the page with the question, as printed.'**
  String get markFigureHint;

  /// No description provided for @markFigureKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get markFigureKeep;

  /// No description provided for @markFigurePage.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String markFigurePage(int page);

  /// No description provided for @markFigurePreviousPage.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get markFigurePreviousPage;

  /// No description provided for @markFigureNextPage.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get markFigureNextPage;

  /// No description provided for @markFigurePageFailed.
  ///
  /// In en, this message translates to:
  /// **'The page couldn\'t be loaded.'**
  String get markFigurePageFailed;

  /// No description provided for @figureMarkedByYou.
  ///
  /// In en, this message translates to:
  /// **'Figure you marked (page {page})'**
  String figureMarkedByYou(int page);

  /// No description provided for @figureRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove this figure'**
  String get figureRemove;

  /// No description provided for @accountExport.
  ///
  /// In en, this message translates to:
  /// **'Copy my data'**
  String get accountExport;

  /// No description provided for @accountExported.
  ///
  /// In en, this message translates to:
  /// **'Your data was copied as JSON. Paste it into a file to keep it.'**
  String get accountExported;

  /// No description provided for @accountSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get accountSignOut;

  /// No description provided for @accountSignOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get accountSignOutTitle;

  /// No description provided for @accountSignOutMessage.
  ///
  /// In en, this message translates to:
  /// **'Your study data will be removed from this device. It stays in your account.'**
  String get accountSignOutMessage;

  /// No description provided for @accountSignOutUnsynced.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change has not synced yet and will be lost if you sign out now.} other{{count} changes have not synced yet and will be lost if you sign out now.}}'**
  String accountSignOutUnsynced(int count);

  /// No description provided for @accountDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get accountDelete;

  /// No description provided for @accountDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get accountDeleteTitle;

  /// No description provided for @accountDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and everything in it: concepts, flashcards, imported papers, questions and practice history. It cannot be undone. Enter your password to confirm.'**
  String get accountDeleteMessage;

  /// No description provided for @accountDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get accountDeleteConfirm;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authErrorCode.
  ///
  /// In en, this message translates to:
  /// **'That code is not valid or has expired. Request a new one.'**
  String get authErrorCode;

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetTitle;

  /// No description provided for @resetIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter your account email. We will send you a 6-digit code.'**
  String get resetIntro;

  /// No description provided for @resetCodeSent.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for this email, we sent a 6-digit code. It expires in 15 minutes.'**
  String get resetCodeSent;

  /// No description provided for @resetCode.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get resetCode;

  /// No description provided for @resetCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from the email.'**
  String get resetCodeInvalid;

  /// No description provided for @resetNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get resetNewPassword;

  /// No description provided for @resetSend.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get resetSend;

  /// No description provided for @resetSave.
  ///
  /// In en, this message translates to:
  /// **'Set new password'**
  String get resetSave;

  /// No description provided for @resetResend.
  ///
  /// In en, this message translates to:
  /// **'Send a new code'**
  String get resetResend;

  /// No description provided for @resetDone.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Sign in with your new password.'**
  String get resetDone;

  /// No description provided for @legalPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get legalPrivacy;

  /// No description provided for @legalTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get legalTerms;

  /// No description provided for @legalLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not open the document.'**
  String get legalLoadError;

  /// No description provided for @verifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your email'**
  String get verifyTitle;

  /// No description provided for @verifyMessage.
  ///
  /// In en, this message translates to:
  /// **'Confirming your email lets you reset your password if you forget it.'**
  String get verifyMessage;

  /// No description provided for @verifyAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get verifyAction;

  /// No description provided for @verifyCodeSent.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to your email.'**
  String get verifyCodeSent;

  /// No description provided for @verifyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get verifyConfirm;

  /// No description provided for @verifyDone.
  ///
  /// In en, this message translates to:
  /// **'Email confirmed.'**
  String get verifyDone;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @figureLabel.
  ///
  /// In en, this message translates to:
  /// **'Figure from the paper (page {page})'**
  String figureLabel(int page);

  /// No description provided for @figureOptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Option figure from the paper (page {page})'**
  String figureOptionLabel(int page);

  /// No description provided for @figureOriginalLabel.
  ///
  /// In en, this message translates to:
  /// **'Question as printed in the paper (page {page})'**
  String figureOriginalLabel(int page);

  /// No description provided for @figureLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the figure.'**
  String get figureLoadError;

  /// No description provided for @figuresFromPaper.
  ///
  /// In en, this message translates to:
  /// **'Figures from the paper (shown as printed)'**
  String get figuresFromPaper;

  /// No description provided for @issueUnreadableText.
  ///
  /// In en, this message translates to:
  /// **'Some characters couldn\'t be read'**
  String get issueUnreadableText;

  /// No description provided for @issueFiguresNotExtracted.
  ///
  /// In en, this message translates to:
  /// **'Some figures couldn\'t be extracted'**
  String get issueFiguresNotExtracted;

  /// No description provided for @reviewSummaryFigures.
  ///
  /// In en, this message translates to:
  /// **'{count} with figures'**
  String reviewSummaryFigures(int count);

  /// No description provided for @reviewSummaryUnreadable.
  ///
  /// In en, this message translates to:
  /// **'{count} with unreadable text'**
  String reviewSummaryUnreadable(int count);

  /// No description provided for @topicsCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Subjects and topics'**
  String get topicsCardTitle;

  /// No description provided for @topicsSummary.
  ///
  /// In en, this message translates to:
  /// **'{suggested} suggested · {unassigned} without a topic'**
  String topicsSummary(int suggested, int unassigned);

  /// No description provided for @topicsAcceptAll.
  ///
  /// In en, this message translates to:
  /// **'Accept all suggestions ({count})'**
  String topicsAcceptAll(int count);

  /// No description provided for @topicsAcceptConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept all suggestions?'**
  String get topicsAcceptConfirmTitle;

  /// No description provided for @topicsAcceptConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Every suggested topic and question type of this paper becomes confirmed. Rejected questions are skipped, and you can still change any of them afterwards.'**
  String get topicsAcceptConfirmBody;

  /// No description provided for @topicsAcceptAction.
  ///
  /// In en, this message translates to:
  /// **'Accept all'**
  String get topicsAcceptAction;

  /// No description provided for @topicsAccepted.
  ///
  /// In en, this message translates to:
  /// **'{count} topics accepted.'**
  String topicsAccepted(int count);

  /// No description provided for @topicsAiSuggest.
  ///
  /// In en, this message translates to:
  /// **'Suggest topics with AI ({count} questions)'**
  String topicsAiSuggest(int count);

  /// No description provided for @topicsAiNotice.
  ///
  /// In en, this message translates to:
  /// **'The text of these questions is sent to the AI service. Its suggestions are labelled AI and need your confirmation.'**
  String get topicsAiNotice;

  /// No description provided for @topicsAiConfirm.
  ///
  /// In en, this message translates to:
  /// **'Send to AI'**
  String get topicsAiConfirm;

  /// No description provided for @topicsAiRunning.
  ///
  /// In en, this message translates to:
  /// **'Asking the AI… {remaining} left'**
  String topicsAiRunning(int remaining);

  /// No description provided for @topicsAiDone.
  ///
  /// In en, this message translates to:
  /// **'AI suggested {suggested} topics. {noMatch} questions had no match.'**
  String topicsAiDone(int suggested, int noMatch);

  /// No description provided for @patternsAiSuggest.
  ///
  /// In en, this message translates to:
  /// **'Suggest types with AI ({count} questions)'**
  String patternsAiSuggest(int count);

  /// No description provided for @patternsAiDone.
  ///
  /// In en, this message translates to:
  /// **'AI suggested {suggested} types. {noMatch} questions had no match.'**
  String patternsAiDone(int suggested, int noMatch);

  /// No description provided for @topicsRulesNote.
  ///
  /// In en, this message translates to:
  /// **'Suggestions come from keyword rules (and the AI if you ask). Each one shows why it was made.'**
  String get topicsRulesNote;

  /// No description provided for @topicSuggestionReason.
  ///
  /// In en, this message translates to:
  /// **'Why: {reason}'**
  String topicSuggestionReason(String reason);

  /// No description provided for @repeatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Repeated models'**
  String get repeatsTitle;

  /// No description provided for @repeatsHubMessage.
  ///
  /// In en, this message translates to:
  /// **'See which topics and question types came up most often in the papers you imported, so you don\'t miss them.'**
  String get repeatsHubMessage;

  /// No description provided for @repeatsOpen.
  ///
  /// In en, this message translates to:
  /// **'See repeated models'**
  String get repeatsOpen;

  /// No description provided for @repeatsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No papers yet'**
  String get repeatsEmptyTitle;

  /// No description provided for @repeatsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Import previous papers. PrepLoop counts how often each topic and question type appears in them.'**
  String get repeatsEmptyMessage;

  /// No description provided for @repeatsImportPapers.
  ///
  /// In en, this message translates to:
  /// **'Import papers'**
  String get repeatsImportPapers;

  /// No description provided for @repeatsNeedsReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review topics to count them'**
  String get repeatsNeedsReviewTitle;

  /// No description provided for @repeatsNeedsReviewMessage.
  ///
  /// In en, this message translates to:
  /// **'Topics are only suggestions so far. Open a paper and accept its suggestions (or approve questions) to count them here.'**
  String get repeatsNeedsReviewMessage;

  /// No description provided for @repeatsSimilarTitle.
  ///
  /// In en, this message translates to:
  /// **'Possible repeats across papers'**
  String get repeatsSimilarTitle;

  /// No description provided for @repeatsSimilarNote.
  ///
  /// In en, this message translates to:
  /// **'Compare the examples and their sources. Only reviewed classifications count toward your topic and pattern totals.'**
  String get repeatsSimilarNote;

  /// No description provided for @repeatSameStem.
  ///
  /// In en, this message translates to:
  /// **'The printed question text matches.'**
  String get repeatSameStem;

  /// No description provided for @repeatPercent.
  ///
  /// In en, this message translates to:
  /// **'Possible shared method · multiply the two percentage change factors.'**
  String get repeatPercent;

  /// No description provided for @repeatStance.
  ///
  /// In en, this message translates to:
  /// **'Possible shared method · use passage evidence to infer the author’s position.'**
  String get repeatStance;

  /// No description provided for @repeatWording.
  ///
  /// In en, this message translates to:
  /// **'Similar wording after allowing for names, numbers, and OCR errors.'**
  String get repeatWording;

  /// No description provided for @tryFreshVariant.
  ///
  /// In en, this message translates to:
  /// **'Practise an unseen example'**
  String get tryFreshVariant;

  /// No description provided for @compareMethods.
  ///
  /// In en, this message translates to:
  /// **'Do these use the same method?'**
  String get compareMethods;

  /// No description provided for @methodConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Same method'**
  String get methodConfirmed;

  /// No description provided for @differentMethod.
  ///
  /// In en, this message translates to:
  /// **'Different methods'**
  String get differentMethod;

  /// No description provided for @regionOcr.
  ///
  /// In en, this message translates to:
  /// **'Read a region with OCR'**
  String get regionOcr;

  /// No description provided for @regionHint.
  ///
  /// In en, this message translates to:
  /// **'Drag around the text to read.'**
  String get regionHint;

  /// No description provided for @ocrUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The OCR engine or language pack is unavailable. Read the original page or use a PDF with selectable text.'**
  String get ocrUnavailable;

  /// No description provided for @repeatsBasis.
  ///
  /// In en, this message translates to:
  /// **'Based on {count} of your papers'**
  String repeatsBasis(int count);

  /// No description provided for @repeatsBasisYears.
  ///
  /// In en, this message translates to:
  /// **'Based on {count} of your papers ({first}–{last})'**
  String repeatsBasisYears(int count, int first, int last);

  /// No description provided for @repeatsUndated.
  ///
  /// In en, this message translates to:
  /// **'{count} papers have no confirmed date, so they aren\'t in the year counts. Confirm dates on each paper\'s review screen.'**
  String repeatsUndated(int count);

  /// No description provided for @repeatsReviewedNote.
  ///
  /// In en, this message translates to:
  /// **'Counts use questions whose topic or type you have confirmed. Unconfirmed suggestions are shown separately.'**
  String get repeatsReviewedNote;

  /// No description provided for @repeatsMostPapersRule.
  ///
  /// In en, this message translates to:
  /// **'“Seen in most papers” means in at least {percent}% of your papers, once you have {min} or more.'**
  String repeatsMostPapersRule(int percent, int min);

  /// No description provided for @repeatsInPapers.
  ///
  /// In en, this message translates to:
  /// **'In {papers} of {total} papers · {questions} questions'**
  String repeatsInPapers(int papers, int total, int questions);

  /// No description provided for @repeatsUnreviewed.
  ///
  /// In en, this message translates to:
  /// **'+{count} not yet reviewed'**
  String repeatsUnreviewed(int count);

  /// No description provided for @repeatsSeenInMost.
  ///
  /// In en, this message translates to:
  /// **'Seen in most papers'**
  String get repeatsSeenInMost;

  /// No description provided for @repeatsByYear.
  ///
  /// In en, this message translates to:
  /// **'By year: {years}'**
  String repeatsByYear(String years);

  /// No description provided for @repeatsLastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen: {year}'**
  String repeatsLastSeen(int year);

  /// No description provided for @repeatsInRecent.
  ///
  /// In en, this message translates to:
  /// **'In {count} of the last 3 papers'**
  String repeatsInRecent(int count);

  /// No description provided for @repeatsPractise.
  ///
  /// In en, this message translates to:
  /// **'Practise'**
  String get repeatsPractise;

  /// No description provided for @repeatsPractiseTopic.
  ///
  /// In en, this message translates to:
  /// **'Practise this topic'**
  String get repeatsPractiseTopic;

  /// No description provided for @repeatsWithoutPattern.
  ///
  /// In en, this message translates to:
  /// **'{count} other questions in this topic (no named type)'**
  String repeatsWithoutPattern(int count);

  /// No description provided for @repeatsSimilarUnclassified.
  ///
  /// In en, this message translates to:
  /// **'No topic yet'**
  String get repeatsSimilarUnclassified;

  /// No description provided for @repeatsSimilarPapers.
  ///
  /// In en, this message translates to:
  /// **'In {papers} of {total} papers'**
  String repeatsSimilarPapers(int papers, int total);

  /// No description provided for @fieldPattern.
  ///
  /// In en, this message translates to:
  /// **'Question type'**
  String get fieldPattern;

  /// No description provided for @patternNone.
  ///
  /// In en, this message translates to:
  /// **'No type'**
  String get patternNone;

  /// No description provided for @patternSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested type. Approving the question confirms it.'**
  String get patternSuggested;

  /// No description provided for @patternsSuggestedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} question types suggested'**
  String patternsSuggestedCount(int count);

  /// No description provided for @topicsAcceptedWithPatterns.
  ///
  /// In en, this message translates to:
  /// **'{topics} topics and {patterns} question types accepted.'**
  String topicsAcceptedWithPatterns(int topics, int patterns);

  /// No description provided for @paperDateTitle.
  ///
  /// In en, this message translates to:
  /// **'When was this paper held?'**
  String get paperDateTitle;

  /// No description provided for @paperDateMissing.
  ///
  /// In en, this message translates to:
  /// **'Not known yet'**
  String get paperDateMissing;

  /// No description provided for @paperDateUnknownConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Date not known'**
  String get paperDateUnknownConfirmed;

  /// No description provided for @paperDateConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed. Used in year counts.'**
  String get paperDateConfirmed;

  /// No description provided for @paperDateSuggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested: confirm it to use it in year counts'**
  String get paperDateSuggested;

  /// No description provided for @paperDateWhy.
  ///
  /// In en, this message translates to:
  /// **'Set the date to see which years a topic appeared in.'**
  String get paperDateWhy;

  /// No description provided for @paperDateConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get paperDateConfirm;

  /// No description provided for @paperDateEdit.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get paperDateEdit;

  /// No description provided for @paperDateSet.
  ///
  /// In en, this message translates to:
  /// **'Set date'**
  String get paperDateSet;

  /// No description provided for @paperDateSaved.
  ///
  /// In en, this message translates to:
  /// **'Paper date saved.'**
  String get paperDateSaved;

  /// No description provided for @paperShift.
  ///
  /// In en, this message translates to:
  /// **'Shift {shift}'**
  String paperShift(int shift);

  /// No description provided for @paperYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get paperYear;

  /// No description provided for @paperShiftLabel.
  ///
  /// In en, this message translates to:
  /// **'Shift'**
  String get paperShiftLabel;

  /// No description provided for @paperDateNotKnown.
  ///
  /// In en, this message translates to:
  /// **'Not known'**
  String get paperDateNotKnown;

  /// No description provided for @paperDatePickDay.
  ///
  /// In en, this message translates to:
  /// **'Pick the day (optional)'**
  String get paperDatePickDay;

  /// No description provided for @repeatsYourPapers.
  ///
  /// In en, this message translates to:
  /// **'Your papers'**
  String get repeatsYourPapers;

  /// No description provided for @repeatsAllLearners.
  ///
  /// In en, this message translates to:
  /// **'All learners'**
  String get repeatsAllLearners;

  /// No description provided for @radarShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Repeat Radar'**
  String get radarShareTitle;

  /// No description provided for @radarShareSwitch.
  ///
  /// In en, this message translates to:
  /// **'Share my counts with the Repeat Radar'**
  String get radarShareSwitch;

  /// No description provided for @radarShareWhat.
  ///
  /// In en, this message translates to:
  /// **'Only how many questions of each topic and question type your reviewed papers had, with the paper\'s exam date and shift. Never question text, your papers or your account details. Turning this off removes your counts at once.'**
  String get radarShareWhat;

  /// No description provided for @radarShareEligible.
  ///
  /// In en, this message translates to:
  /// **'{count} of your papers can join (they need a confirmed date and shift).'**
  String radarShareEligible(int count);

  /// No description provided for @radarEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Not enough shared data yet'**
  String get radarEmptyTitle;

  /// No description provided for @radarEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'A paper shift appears here once at least {min} learners have reviewed it and their counts agree. Turn on sharing below and confirm your papers\' date and shift to help.'**
  String radarEmptyMessage(int min);

  /// No description provided for @radarBasis.
  ///
  /// In en, this message translates to:
  /// **'Based on {shifts} exam shifts reviewed by learners'**
  String radarBasis(int shifts);

  /// No description provided for @radarBasisYears.
  ///
  /// In en, this message translates to:
  /// **'Based on {shifts} exam shifts reviewed by learners ({first}–{last})'**
  String radarBasisYears(int shifts, int first, int last);

  /// No description provided for @radarHowCounted.
  ///
  /// In en, this message translates to:
  /// **'Each shift counts only when at least {min} learners reviewed it, and a number is shown only when their counts agree. One person can\'t change these numbers.'**
  String radarHowCounted(int min);

  /// No description provided for @radarWithheld.
  ///
  /// In en, this message translates to:
  /// **'{count} counts are hidden because learners\' numbers didn\'t agree.'**
  String radarWithheld(int count);

  /// No description provided for @radarMostRule.
  ///
  /// In en, this message translates to:
  /// **'“In most shifts” means in at least {percent}% of the shifts, once there are {min} or more.'**
  String radarMostRule(int percent, int min);

  /// No description provided for @radarInShifts.
  ///
  /// In en, this message translates to:
  /// **'In {shifts} of {total} shifts · {questions} questions'**
  String radarInShifts(int shifts, int total, int questions);

  /// No description provided for @radarSeenInMost.
  ///
  /// In en, this message translates to:
  /// **'In most shifts'**
  String get radarSeenInMost;

  /// No description provided for @radarShiftsByYear.
  ///
  /// In en, this message translates to:
  /// **'Shifts by year: {years}'**
  String radarShiftsByYear(String years);

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @examsMore.
  ///
  /// In en, this message translates to:
  /// **'More exams'**
  String get examsMore;

  /// No description provided for @examsOwnGroup.
  ///
  /// In en, this message translates to:
  /// **'My own exams'**
  String get examsOwnGroup;

  /// No description provided for @examsSearch.
  ///
  /// In en, this message translates to:
  /// **'Search exams'**
  String get examsSearch;

  /// No description provided for @examsNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No exam matches. Create your own below.'**
  String get examsNoMatch;

  /// No description provided for @examsCreateOwn.
  ///
  /// In en, this message translates to:
  /// **'Create my own exam'**
  String get examsCreateOwn;

  /// No description provided for @examsCreateOwnHint.
  ///
  /// In en, this message translates to:
  /// **'For any exam not in the list. Only you see it.'**
  String get examsCreateOwnHint;

  /// No description provided for @examsDone.
  ///
  /// In en, this message translates to:
  /// **'Done ({count} chosen)'**
  String examsDone(int count);

  /// No description provided for @examsRename.
  ///
  /// In en, this message translates to:
  /// **'Rename exam'**
  String get examsRename;

  /// No description provided for @examsNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Exam name'**
  String get examsNameLabel;

  /// No description provided for @examsNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rajasthan Patwari 2026'**
  String get examsNameHint;

  /// No description provided for @examsInUse.
  ///
  /// In en, this message translates to:
  /// **'Papers, questions or notes still use this exam. Delete them first.'**
  String get examsInUse;

  /// No description provided for @examsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String examsDeleteTitle(String name);

  /// No description provided for @examsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Its topics are deleted too. Exams still used by papers or notes can\'t be deleted.'**
  String get examsDeleteBody;

  /// No description provided for @examsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Exam deleted.'**
  String get examsDeleted;

  /// No description provided for @examsTitle.
  ///
  /// In en, this message translates to:
  /// **'Exams and topics'**
  String get examsTitle;

  /// No description provided for @examsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No exams chosen'**
  String get examsEmptyTitle;

  /// No description provided for @examsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Choose your exams below, or create your own.'**
  String get examsEmptyMessage;

  /// No description provided for @examsIntro.
  ///
  /// In en, this message translates to:
  /// **'Each exam has its own subjects and topics. PrepLoop uses them to sort the questions in your papers and to show what repeats.'**
  String get examsIntro;

  /// No description provided for @examsOwnLabel.
  ///
  /// In en, this message translates to:
  /// **'My own exam (only you see it)'**
  String get examsOwnLabel;

  /// No description provided for @examsActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get examsActions;

  /// No description provided for @examsManageTile.
  ///
  /// In en, this message translates to:
  /// **'Exams and topics'**
  String get examsManageTile;

  /// No description provided for @examsManageTileHint.
  ///
  /// In en, this message translates to:
  /// **'Add your own exams, subjects and topics'**
  String get examsManageTileHint;

  /// No description provided for @topicsExists.
  ///
  /// In en, this message translates to:
  /// **'This exam already has that topic.'**
  String get topicsExists;

  /// No description provided for @topicsDraftNeedsPapers.
  ///
  /// In en, this message translates to:
  /// **'Import at least one paper of this exam first.'**
  String get topicsDraftNeedsPapers;

  /// No description provided for @topicsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String topicsDeleteTitle(String name);

  /// No description provided for @topicsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Questions with this topic go back to “no topic”.'**
  String get topicsDeleteBody;

  /// No description provided for @topicsDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Draft topics with AI?'**
  String get topicsDraftTitle;

  /// No description provided for @topicsDraftNotice.
  ///
  /// In en, this message translates to:
  /// **'Up to 60 questions from your imported papers of this exam are sent to the AI service to propose subjects and topics. Nothing is saved until you choose which to keep.'**
  String get topicsDraftNotice;

  /// No description provided for @topicsDraftEmpty.
  ///
  /// In en, this message translates to:
  /// **'The AI proposed no new topics.'**
  String get topicsDraftEmpty;

  /// No description provided for @topicsDraftSaved.
  ///
  /// In en, this message translates to:
  /// **'{count} topics added.'**
  String topicsDraftSaved(int count);

  /// No description provided for @topicsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'{exam}: topics'**
  String topicsScreenTitle(String exam);

  /// No description provided for @topicsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add topic'**
  String get topicsAdd;

  /// No description provided for @topicsScreenIntro.
  ///
  /// In en, this message translates to:
  /// **'Questions in your papers are matched to these topics by their keywords; you confirm every suggestion. Shared topics come with PrepLoop; your own you can change.'**
  String get topicsScreenIntro;

  /// No description provided for @topicsDraftAction.
  ///
  /// In en, this message translates to:
  /// **'Draft topics from my papers (AI)'**
  String get topicsDraftAction;

  /// No description provided for @topicsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No topics yet'**
  String get topicsEmptyTitle;

  /// No description provided for @topicsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add the subjects and topics of this exam\'s syllabus, e.g. Biology › Cell Biology.'**
  String get topicsEmptyMessage;

  /// No description provided for @topicsOwnLabel.
  ///
  /// In en, this message translates to:
  /// **'Your topic'**
  String get topicsOwnLabel;

  /// No description provided for @topicsSharedLabel.
  ///
  /// In en, this message translates to:
  /// **'Shared topic'**
  String get topicsSharedLabel;

  /// No description provided for @topicsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit topic'**
  String get topicsEdit;

  /// No description provided for @topicsAddTo.
  ///
  /// In en, this message translates to:
  /// **'Add a topic to {subject}'**
  String topicsAddTo(String subject);

  /// No description provided for @topicsSubjectHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Biology'**
  String get topicsSubjectHint;

  /// No description provided for @topicsNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Cell Biology'**
  String get topicsNameHint;

  /// No description provided for @topicsKeywords.
  ///
  /// In en, this message translates to:
  /// **'Keywords (optional)'**
  String get topicsKeywords;

  /// No description provided for @topicsKeywordsHelp.
  ///
  /// In en, this message translates to:
  /// **'Words that appear in this topic\'s questions, separated by commas. Without any, the topic\'s name is used.'**
  String get topicsKeywordsHelp;

  /// No description provided for @topicsDraftLabel.
  ///
  /// In en, this message translates to:
  /// **'AI suggestion from {count} of your questions ({model}). Keep only what fits.'**
  String topicsDraftLabel(int count, String model);

  /// No description provided for @topicsDraftKeep.
  ///
  /// In en, this message translates to:
  /// **'Add {count} topics'**
  String topicsDraftKeep(int count);

  /// No description provided for @issueUnrecognisedAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer isn\'t an option (e.g. typed-in answer)'**
  String get issueUnrecognisedAnswer;

  /// No description provided for @sessionCorrectTypedAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer: {answer}'**
  String sessionCorrectTypedAnswer(String answer);

  /// No description provided for @sessionTypedAnswerLabel.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get sessionTypedAnswerLabel;

  /// No description provided for @sessionTypedAnswerHelp.
  ///
  /// In en, this message translates to:
  /// **'Type the answer, e.g. 12, 2.5 or 3142.'**
  String get sessionTypedAnswerHelp;

  /// No description provided for @sessionTypedAnswerSave.
  ///
  /// In en, this message translates to:
  /// **'Save answer'**
  String get sessionTypedAnswerSave;

  /// No description provided for @resultYourTypedAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer: {answer}'**
  String resultYourTypedAnswer(String answer);

  /// No description provided for @fieldAnswerType.
  ///
  /// In en, this message translates to:
  /// **'Answer type'**
  String get fieldAnswerType;

  /// No description provided for @answerTypeChoice.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get answerTypeChoice;

  /// No description provided for @answerTypeTyped.
  ///
  /// In en, this message translates to:
  /// **'Typed answer'**
  String get answerTypeTyped;

  /// No description provided for @fieldTypedAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct typed answer'**
  String get fieldTypedAnswer;

  /// No description provided for @fieldTypedAnswerHelp.
  ///
  /// In en, this message translates to:
  /// **'Numbers match by value (2.5 = 2.50, never rounded); other answers must match exactly, ignoring spaces and case.'**
  String get fieldTypedAnswerHelp;

  /// No description provided for @sharedBankSource.
  ///
  /// In en, this message translates to:
  /// **'Shared bank · {source}'**
  String sharedBankSource(String source);

  /// No description provided for @sharedBankReadOnly.
  ///
  /// In en, this message translates to:
  /// **'From the shared bank (read-only), shared by the PrepLoop team with permission'**
  String get sharedBankReadOnly;

  /// No description provided for @questionExplanationTitle.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get questionExplanationTitle;

  /// No description provided for @practiceIncludeShared.
  ///
  /// In en, this message translates to:
  /// **'Include the shared bank'**
  String get practiceIncludeShared;

  /// No description provided for @practiceIncludeSharedHint.
  ///
  /// In en, this message translates to:
  /// **'Verified questions from papers the PrepLoop team shared (labelled)'**
  String get practiceIncludeSharedHint;

  /// No description provided for @repeatsSharedBank.
  ///
  /// In en, this message translates to:
  /// **'Shared bank'**
  String get repeatsSharedBank;

  /// No description provided for @repeatsSharedEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No shared papers yet'**
  String get repeatsSharedEmptyTitle;

  /// No description provided for @repeatsSharedEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Papers the PrepLoop team shares, with permission to share them, will appear here.'**
  String get repeatsSharedEmptyMessage;

  /// No description provided for @repeatsSmallSample.
  ///
  /// In en, this message translates to:
  /// **'Small sample: {papers} papers. Below {min} papers, a topic seen 2 or 3 times can be chance.'**
  String repeatsSmallSample(int papers, int min);

  /// No description provided for @reviewVerifyClean.
  ///
  /// In en, this message translates to:
  /// **'Verify all clean questions'**
  String get reviewVerifyClean;

  /// No description provided for @reviewVerifyCleanTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify clean questions?'**
  String get reviewVerifyCleanTitle;

  /// No description provided for @reviewVerifyCleanBody.
  ///
  /// In en, this message translates to:
  /// **'Questions with an answer and no open issues are marked verified. Questions that need a look stay for review. You can still edit any question later.'**
  String get reviewVerifyCleanBody;

  /// No description provided for @reviewVerifyCleanDone.
  ///
  /// In en, this message translates to:
  /// **'{verified} verified · {left} still need review'**
  String reviewVerifyCleanDone(int verified, int left);

  /// No description provided for @repeatsBasisShared.
  ///
  /// In en, this message translates to:
  /// **'Based on {count} shared papers'**
  String repeatsBasisShared(int count);

  /// No description provided for @repeatsBasisSharedYears.
  ///
  /// In en, this message translates to:
  /// **'Based on {count} shared papers ({first}–{last})'**
  String repeatsBasisSharedYears(int count, int first, int last);

  /// No description provided for @offlineSessionNote.
  ///
  /// In en, this message translates to:
  /// **'Offline practice: answers are checked on this device and uploaded when you\'re back online.'**
  String get offlineSessionNote;

  /// No description provided for @offlineMarkingNote.
  ///
  /// In en, this message translates to:
  /// **'Marked on this device: 1 point per correct answer. The server checks it again when it\'s uploaded.'**
  String get offlineMarkingNote;

  /// No description provided for @offlineReady.
  ///
  /// In en, this message translates to:
  /// **'{count} questions saved for offline practice'**
  String offlineReady(int count);

  /// No description provided for @offlineToUpload.
  ///
  /// In en, this message translates to:
  /// **'{count} offline sessions waiting to upload'**
  String offlineToUpload(int count);

  /// No description provided for @issueOptionLabelUnclear.
  ///
  /// In en, this message translates to:
  /// **'Option number unclear in the scan (check the order)'**
  String get issueOptionLabelUnclear;

  /// No description provided for @examSwitcherChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose exam'**
  String get examSwitcherChoose;

  /// No description provided for @examSwitcherTooltip.
  ///
  /// In en, this message translates to:
  /// **'Switch exam'**
  String get examSwitcherTooltip;

  /// No description provided for @examSwitcherCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current exam: {exam}'**
  String examSwitcherCurrent(String exam);

  /// No description provided for @examSwitcherTitle.
  ///
  /// In en, this message translates to:
  /// **'Which exam?'**
  String get examSwitcherTitle;

  /// No description provided for @examSwitcherHint.
  ///
  /// In en, this message translates to:
  /// **'Papers, questions, practice and repeated models show only the exam you choose.'**
  String get examSwitcherHint;

  /// No description provided for @examSwitcherManage.
  ///
  /// In en, this message translates to:
  /// **'Add or change exams'**
  String get examSwitcherManage;

  /// No description provided for @examSwitcherShowing.
  ///
  /// In en, this message translates to:
  /// **'Showing {exam}'**
  String examSwitcherShowing(String exam);

  /// No description provided for @suggestionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggest a feature'**
  String get suggestionsTitle;

  /// No description provided for @suggestionsIntro.
  ///
  /// In en, this message translates to:
  /// **'Tell us what would make PrepLoop more useful, or what you\'d rather remove. The PrepLoop team reads every suggestion.'**
  String get suggestionsIntro;

  /// No description provided for @suggestionsCardMessage.
  ///
  /// In en, this message translates to:
  /// **'Missing something, or is a feature in your way? Tell us.'**
  String get suggestionsCardMessage;

  /// No description provided for @suggestionsOpen.
  ///
  /// In en, this message translates to:
  /// **'Write a suggestion'**
  String get suggestionsOpen;

  /// No description provided for @suggestionKindAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get suggestionKindAdd;

  /// No description provided for @suggestionKindRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get suggestionKindRemove;

  /// No description provided for @suggestionKindChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get suggestionKindChange;

  /// No description provided for @suggestionKindOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get suggestionKindOther;

  /// No description provided for @suggestionField.
  ///
  /// In en, this message translates to:
  /// **'Your suggestion'**
  String get suggestionField;

  /// No description provided for @suggestionHintAdd.
  ///
  /// In en, this message translates to:
  /// **'Which feature should PrepLoop add, and how would it help you?'**
  String get suggestionHintAdd;

  /// No description provided for @suggestionHintRemove.
  ///
  /// In en, this message translates to:
  /// **'Which feature should be removed, and why?'**
  String get suggestionHintRemove;

  /// No description provided for @suggestionHintChange.
  ///
  /// In en, this message translates to:
  /// **'What should work differently?'**
  String get suggestionHintChange;

  /// No description provided for @suggestionHintOther.
  ///
  /// In en, this message translates to:
  /// **'Anything else you\'d like to tell us'**
  String get suggestionHintOther;

  /// No description provided for @suggestionTooShort.
  ///
  /// In en, this message translates to:
  /// **'Write at least {count} characters.'**
  String suggestionTooShort(int count);

  /// No description provided for @suggestionSend.
  ///
  /// In en, this message translates to:
  /// **'Send suggestion'**
  String get suggestionSend;

  /// No description provided for @suggestionPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Your suggestion is stored with your account so you can see its status here.'**
  String get suggestionPrivacy;

  /// No description provided for @suggestionSent.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Your suggestion was sent.'**
  String get suggestionSent;

  /// No description provided for @suggestionTooMany.
  ///
  /// In en, this message translates to:
  /// **'You\'ve sent many suggestions today. Please try again tomorrow.'**
  String get suggestionTooMany;

  /// No description provided for @suggestionOffline.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the PrepLoop server. Try again when you\'re online.'**
  String get suggestionOffline;

  /// No description provided for @suggestionFailed.
  ///
  /// In en, this message translates to:
  /// **'The suggestion couldn\'t be sent. Please try again.'**
  String get suggestionFailed;

  /// No description provided for @suggestionsMine.
  ///
  /// In en, this message translates to:
  /// **'Your suggestions'**
  String get suggestionsMine;

  /// No description provided for @suggestionsNone.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t sent any suggestions yet.'**
  String get suggestionsNone;

  /// No description provided for @suggestionStatusNew.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get suggestionStatusNew;

  /// No description provided for @suggestionStatusRead.
  ///
  /// In en, this message translates to:
  /// **'Read by the team'**
  String get suggestionStatusRead;

  /// No description provided for @suggestionStatusPlanned.
  ///
  /// In en, this message translates to:
  /// **'Planned'**
  String get suggestionStatusPlanned;

  /// No description provided for @suggestionStatusDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get suggestionStatusDone;

  /// No description provided for @suggestionStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Not planned'**
  String get suggestionStatusDeclined;

  /// No description provided for @syllabusTitle.
  ///
  /// In en, this message translates to:
  /// **'Syllabus'**
  String get syllabusTitle;

  /// No description provided for @syllabusMessage.
  ///
  /// In en, this message translates to:
  /// **'Import the syllabus PDF again to add topics it lists that are missing here.'**
  String get syllabusMessage;

  /// No description provided for @syllabusMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your syllabus'**
  String get syllabusMissingTitle;

  /// No description provided for @syllabusMissingMessage.
  ///
  /// In en, this message translates to:
  /// **'Import the exam\'s syllabus PDF: its subjects and topics are added here, each with a box to tick once you\'ve revised it.'**
  String get syllabusMissingMessage;

  /// No description provided for @syllabusImport.
  ///
  /// In en, this message translates to:
  /// **'Import syllabus PDF'**
  String get syllabusImport;

  /// No description provided for @syllabusNothingFound.
  ///
  /// In en, this message translates to:
  /// **'No topics could be read from this PDF. Add them by hand, or try a clearer copy.'**
  String get syllabusNothingFound;

  /// No description provided for @syllabusDraftLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} topics read from the syllabus ({pages} pages). Untick anything that isn\'t a topic.'**
  String syllabusDraftLabel(int count, int pages);

  /// No description provided for @syllabusUnreadable.
  ///
  /// In en, this message translates to:
  /// **'{count} pages were hard to read, so some topics may be missing.'**
  String syllabusUnreadable(int count);

  /// No description provided for @syllabusTruncated.
  ///
  /// In en, this message translates to:
  /// **'The syllabus lists more topics than one import holds; import the rest separately.'**
  String get syllabusTruncated;

  /// No description provided for @syllabusPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Add the {exam} syllabus first?'**
  String syllabusPromptTitle(String exam);

  /// No description provided for @syllabusPromptMessage.
  ///
  /// In en, this message translates to:
  /// **'With the syllabus imported, PrepLoop lists every topic of the exam, sorts your questions into them and lets you tick each topic once revised. You can also add it later in Exams and topics.'**
  String get syllabusPromptMessage;

  /// No description provided for @syllabusPromptSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get syllabusPromptSkip;

  /// No description provided for @topicsRevisedCount.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} topics revised'**
  String topicsRevisedCount(int done, int total);

  /// No description provided for @topicRevised.
  ///
  /// In en, this message translates to:
  /// **'Revised'**
  String get topicRevised;

  /// No description provided for @topicRevisedCheckbox.
  ///
  /// In en, this message translates to:
  /// **'{topic} revised'**
  String topicRevisedCheckbox(String topic);

  /// No description provided for @syllabusType.
  ///
  /// In en, this message translates to:
  /// **'Type or paste syllabus'**
  String get syllabusType;

  /// No description provided for @syllabusTypeHelp.
  ///
  /// In en, this message translates to:
  /// **'No PDF? Write the syllabus here: subjects as headings, topics one per line or separated by commas. PrepLoop picks out the topics for you to check.'**
  String get syllabusTypeHelp;

  /// No description provided for @syllabusTypeField.
  ///
  /// In en, this message translates to:
  /// **'Syllabus'**
  String get syllabusTypeField;

  /// No description provided for @syllabusTypeExample.
  ///
  /// In en, this message translates to:
  /// **'Quantitative Aptitude:\nPercentage, Ratio, Time and Work\nReasoning:\n- Analogy\n- Coding-Decoding'**
  String get syllabusTypeExample;

  /// No description provided for @syllabusTypeRead.
  ///
  /// In en, this message translates to:
  /// **'Find topics'**
  String get syllabusTypeRead;

  /// No description provided for @syllabusTypedNothingFound.
  ///
  /// In en, this message translates to:
  /// **'No topics found. Put each topic on its own line, or write \"Subject: topic, topic\".'**
  String get syllabusTypedNothingFound;

  /// No description provided for @syllabusTypedDraftLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} topics found in what you wrote. Untick anything that isn\'t a topic.'**
  String syllabusTypedDraftLabel(int count);

  /// No description provided for @topicsSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get topicsSelect;

  /// No description provided for @topicsSelectAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get topicsSelectAll;

  /// No description provided for @topicsSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String topicsSelected(int count);

  /// No description provided for @topicSelectCheckbox.
  ///
  /// In en, this message translates to:
  /// **'Select {topic}'**
  String topicSelectCheckbox(String topic);

  /// No description provided for @topicsRemoveSelected.
  ///
  /// In en, this message translates to:
  /// **'Remove {count}'**
  String topicsRemoveSelected(int count);

  /// No description provided for @topicsRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {count} topics?'**
  String topicsRemoveTitle(int count);

  /// No description provided for @topicsRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'Questions in these topics stay in your bank, without a topic. Revision ticks for them are removed.'**
  String get topicsRemoveBody;

  /// No description provided for @topicsRemoved.
  ///
  /// In en, this message translates to:
  /// **'{count} topics removed.'**
  String topicsRemoved(int count);

  /// No description provided for @syllabusTypedName.
  ///
  /// In en, this message translates to:
  /// **'Typed syllabus'**
  String get syllabusTypedName;

  /// No description provided for @syllabusSectionInfo.
  ///
  /// In en, this message translates to:
  /// **'{count} topics · imported {date}'**
  String syllabusSectionInfo(int count, String date);

  /// No description provided for @syllabusRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove this syllabus and its topics'**
  String get syllabusRemove;

  /// No description provided for @syllabusRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\"?'**
  String syllabusRemoveTitle(String name);

  /// No description provided for @syllabusRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'Its {count} topics are removed too. Questions in them stay in your bank, without a topic.'**
  String syllabusRemoveBody(int count);

  /// No description provided for @paperQuestionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Questions from your papers'**
  String get paperQuestionsTitle;

  /// No description provided for @paperQuestionsTitleExam.
  ///
  /// In en, this message translates to:
  /// **'Questions from your {exam} papers'**
  String paperQuestionsTitleExam(String exam);

  /// No description provided for @paperQuestionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} questions match'**
  String paperQuestionsCount(int count);

  /// No description provided for @paperQuestionsNone.
  ///
  /// In en, this message translates to:
  /// **'No questions in your imported papers match \"{text}\".'**
  String paperQuestionsNone(String text);

  /// No description provided for @paperQuestionsSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all {count}'**
  String paperQuestionsSeeAll(int count);

  /// No description provided for @paperQuestionsOffline.
  ///
  /// In en, this message translates to:
  /// **'Questions can\'t be searched without a connection to the PrepLoop server.'**
  String get paperQuestionsOffline;

  /// No description provided for @webSearchGoogle.
  ///
  /// In en, this message translates to:
  /// **'Search on Google'**
  String get webSearchGoogle;

  /// No description provided for @webSearchLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more on Google'**
  String get webSearchLearnMore;

  /// No description provided for @webSearchOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the browser.'**
  String get webSearchOpenFailed;

  /// No description provided for @quickAnswerTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick AI answer'**
  String get quickAnswerTitle;

  /// No description provided for @quickAnswerOffer.
  ///
  /// In en, this message translates to:
  /// **'Get AI answers from your own papers and notes, like \"10 important topics in history\" or \"summarize this pdf\". Your search and the matching parts of your material are sent to the AI service; a summary sends the whole paper.'**
  String get quickAnswerOffer;

  /// No description provided for @quickAnswerAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask AI'**
  String get quickAnswerAsk;

  /// No description provided for @quickAnswerLoading.
  ///
  /// In en, this message translates to:
  /// **'Asking the AI…'**
  String get quickAnswerLoading;

  /// No description provided for @quickAnswerCaution.
  ///
  /// In en, this message translates to:
  /// **'Written by AI ({model}). It can be wrong: check it before relying on it, and use Google for deeper reading.'**
  String quickAnswerCaution(String model);

  /// No description provided for @quickAnswerTurnOff.
  ///
  /// In en, this message translates to:
  /// **'Stop automatic AI answers'**
  String get quickAnswerTurnOff;

  /// No description provided for @plusTitle.
  ///
  /// In en, this message translates to:
  /// **'PrepLoop Plus'**
  String get plusTitle;

  /// No description provided for @plusCardMessage.
  ///
  /// In en, this message translates to:
  /// **'AI help on top of free studying: quick answers, explanations and practice questions.'**
  String get plusCardMessage;

  /// No description provided for @plusOpen.
  ///
  /// In en, this message translates to:
  /// **'See PrepLoop Plus'**
  String get plusOpen;

  /// No description provided for @plusStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get plusStatusTitle;

  /// No description provided for @plusActiveUntil.
  ///
  /// In en, this message translates to:
  /// **'Plus is active until {date}'**
  String plusActiveUntil(String date);

  /// No description provided for @plusInactive.
  ///
  /// In en, this message translates to:
  /// **'Free plan'**
  String get plusInactive;

  /// No description provided for @plusTestLabel.
  ///
  /// In en, this message translates to:
  /// **'Test subscription: nothing was paid.'**
  String get plusTestLabel;

  /// No description provided for @plusOperatorLabel.
  ///
  /// In en, this message translates to:
  /// **'Given to you by the PrepLoop team.'**
  String get plusOperatorLabel;

  /// No description provided for @plusStartTest.
  ///
  /// In en, this message translates to:
  /// **'Start a {days}-day test'**
  String plusStartTest(int days);

  /// No description provided for @plusTestExplained.
  ///
  /// In en, this message translates to:
  /// **'This server is for testing, so you can try Plus for free. Nothing is charged.'**
  String get plusTestExplained;

  /// No description provided for @plusEndTest.
  ///
  /// In en, this message translates to:
  /// **'End test subscription'**
  String get plusEndTest;

  /// No description provided for @plusNotForSaleYet.
  ///
  /// In en, this message translates to:
  /// **'Plus can\'t be bought yet. It will be offered here soon.'**
  String get plusNotForSaleYet;

  /// No description provided for @plusIncludesTitle.
  ///
  /// In en, this message translates to:
  /// **'What Plus includes'**
  String get plusIncludesTitle;

  /// No description provided for @plusFeatureQuickAnswers.
  ///
  /// In en, this message translates to:
  /// **'Quick AI answers when nothing in your papers matches a search'**
  String get plusFeatureQuickAnswers;

  /// No description provided for @plusFeatureExplanations.
  ///
  /// In en, this message translates to:
  /// **'AI explanations for questions from your papers'**
  String get plusFeatureExplanations;

  /// No description provided for @plusFeatureQuestions.
  ///
  /// In en, this message translates to:
  /// **'AI practice questions on a question or a concept'**
  String get plusFeatureQuestions;

  /// No description provided for @plusFeaturePaperTopics.
  ///
  /// In en, this message translates to:
  /// **'AI topic suggestions for a whole paper'**
  String get plusFeaturePaperTopics;

  /// No description provided for @plusFeatureTopicDraft.
  ///
  /// In en, this message translates to:
  /// **'AI topic list for an exam from your papers'**
  String get plusFeatureTopicDraft;

  /// No description provided for @plusAllowance.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} AI requests a month.'**
  String plusAllowance(int count);

  /// No description provided for @plusPurchaseAllowance.
  ///
  /// In en, this message translates to:
  /// **'{count} AI actions per purchased access period.'**
  String plusPurchaseAllowance(int count);

  /// No description provided for @plusPurchaseUsageTitle.
  ///
  /// In en, this message translates to:
  /// **'AI use this access period'**
  String get plusPurchaseUsageTitle;

  /// No description provided for @plusPurchaseEnds.
  ///
  /// In en, this message translates to:
  /// **'Access period ends on {date}'**
  String plusPurchaseEnds(String date);

  /// No description provided for @plusAiLabelled.
  ///
  /// In en, this message translates to:
  /// **'Everything AI writes is labelled as AI and can be wrong.'**
  String get plusAiLabelled;

  /// No description provided for @plusAiOffOnServer.
  ///
  /// In en, this message translates to:
  /// **'AI isn\'t switched on on this server yet.'**
  String get plusAiOffOnServer;

  /// No description provided for @plusUsageTitle.
  ///
  /// In en, this message translates to:
  /// **'AI use this month'**
  String get plusUsageTitle;

  /// No description provided for @plusUsage.
  ///
  /// In en, this message translates to:
  /// **'{used} of {allowance} AI requests used'**
  String plusUsage(int used, int allowance);

  /// No description provided for @plusResets.
  ///
  /// In en, this message translates to:
  /// **'Starts again on {date}'**
  String plusResets(String date);

  /// No description provided for @plusFreeTitle.
  ///
  /// In en, this message translates to:
  /// **'Free for everyone'**
  String get plusFreeTitle;

  /// No description provided for @plusFreeMessage.
  ///
  /// In en, this message translates to:
  /// **'Importing papers, the question bank, practice, mock tests, revision, reminders and progress stay free.'**
  String get plusFreeMessage;

  /// No description provided for @plusLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Plus details couldn\'t be loaded. Check your connection.'**
  String get plusLoadFailed;

  /// No description provided for @plusChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Please try again.'**
  String get plusChangeFailed;

  /// No description provided for @searchAnswerTitle.
  ///
  /// In en, this message translates to:
  /// **'AI answer from your material'**
  String get searchAnswerTitle;

  /// No description provided for @searchAnswerLoading.
  ///
  /// In en, this message translates to:
  /// **'Searching your material…'**
  String get searchAnswerLoading;

  /// No description provided for @searchAnswerSources.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get searchAnswerSources;

  /// No description provided for @searchAnswerUnchecked.
  ///
  /// In en, this message translates to:
  /// **'Not checked by a reviewer'**
  String get searchAnswerUnchecked;

  /// No description provided for @searchAnswerNotCovered.
  ///
  /// In en, this message translates to:
  /// **'Your material doesn\'t cover this. A general AI answer instead:'**
  String get searchAnswerNotCovered;

  /// No description provided for @searchAnswerCaution.
  ///
  /// In en, this message translates to:
  /// **'Written by AI ({model}) only from the sources above. It can still be wrong: open a source to check it.'**
  String searchAnswerCaution(String model);

  /// No description provided for @aiReadTitle.
  ///
  /// In en, this message translates to:
  /// **'Read with AI'**
  String get aiReadTitle;

  /// No description provided for @aiReadNothingFound.
  ///
  /// In en, this message translates to:
  /// **'PrepLoop couldn\'t find questions in this paper. Its layout may be new to PrepLoop. AI can read the pages like a person would.'**
  String get aiReadNothingFound;

  /// No description provided for @aiReadOffer.
  ///
  /// In en, this message translates to:
  /// **'Questions missing or split wrongly? AI can read the pages like a person would.'**
  String get aiReadOffer;

  /// No description provided for @aiReadButton.
  ///
  /// In en, this message translates to:
  /// **'Read with AI'**
  String get aiReadButton;

  /// No description provided for @aiReadAgain.
  ///
  /// In en, this message translates to:
  /// **'Read again with AI'**
  String get aiReadAgain;

  /// No description provided for @aiReadPrivacy.
  ///
  /// In en, this message translates to:
  /// **'The pages of this paper are sent to the AI service. Reviewed questions are kept.'**
  String get aiReadPrivacy;

  /// No description provided for @aiReadConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Read this paper with AI?'**
  String get aiReadConfirmTitle;

  /// No description provided for @aiReadConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'AI will read the {pages} pages of this paper (images and text are sent to the AI service). The questions PrepLoop found and you haven\'t reviewed are replaced; questions you verified or rejected are kept. Check every question against the source page before verifying it.'**
  String aiReadConfirmBody(int pages);

  /// No description provided for @aiReadStart.
  ///
  /// In en, this message translates to:
  /// **'Read with AI'**
  String get aiReadStart;

  /// No description provided for @aiReadQueued.
  ///
  /// In en, this message translates to:
  /// **'Waiting to start…'**
  String get aiReadQueued;

  /// No description provided for @aiReadProgress.
  ///
  /// In en, this message translates to:
  /// **'AI is reading the paper: page {done} of {total}'**
  String aiReadProgress(int done, int total);

  /// No description provided for @aiReadFailed.
  ///
  /// In en, this message translates to:
  /// **'AI couldn\'t read this paper. Please try again later.'**
  String get aiReadFailed;

  /// No description provided for @aiReadDoneLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} questions read by AI'**
  String aiReadDoneLabel(int count);

  /// No description provided for @aiReadDoneMessage.
  ///
  /// In en, this message translates to:
  /// **'AI can misread. Questions whose wording isn\'t on the page, and questions from scanned pages, are flagged: compare them with the source page before verifying.'**
  String get aiReadDoneMessage;

  /// No description provided for @aiReadSuggestedHint.
  ///
  /// In en, this message translates to:
  /// **'PrepLoop couldn\'t read this paper\'s layout reliably. Let AI read the pages so you can check the questions.'**
  String get aiReadSuggestedHint;

  /// No description provided for @solutionButton.
  ///
  /// In en, this message translates to:
  /// **'Solution'**
  String get solutionButton;

  /// No description provided for @solutionStandard.
  ///
  /// In en, this message translates to:
  /// **'Step by step'**
  String get solutionStandard;

  /// No description provided for @solutionSimple.
  ///
  /// In en, this message translates to:
  /// **'In simple words'**
  String get solutionSimple;

  /// No description provided for @solutionAiLabel.
  ///
  /// In en, this message translates to:
  /// **'AI-generated solution · not checked'**
  String get solutionAiLabel;

  /// No description provided for @solutionNotConfident.
  ///
  /// In en, this message translates to:
  /// **'The AI is not confident this solution is correct.'**
  String get solutionNotConfident;

  /// No description provided for @solutionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get a solution. Please try again.'**
  String get solutionFailed;

  /// No description provided for @questionReadByAi.
  ///
  /// In en, this message translates to:
  /// **'Read by AI'**
  String get questionReadByAi;

  /// No description provided for @issueAiTextMismatch.
  ///
  /// In en, this message translates to:
  /// **'Wording differs from the page'**
  String get issueAiTextMismatch;

  /// No description provided for @issueAiReadUnchecked.
  ///
  /// In en, this message translates to:
  /// **'Read by AI from a scan'**
  String get issueAiReadUnchecked;

  /// No description provided for @searchAnswerFromPapers.
  ///
  /// In en, this message translates to:
  /// **'From your papers'**
  String get searchAnswerFromPapers;

  /// No description provided for @searchAnswerSimple.
  ///
  /// In en, this message translates to:
  /// **'In simple words (AI)'**
  String get searchAnswerSimple;

  /// No description provided for @conceptsNoResultsPapersAbove.
  ///
  /// In en, this message translates to:
  /// **'None of your own concepts match \"{text}\". Matches from your papers are shown above.'**
  String conceptsNoResultsPapersAbove(String text);

  /// No description provided for @answerTypeWritten.
  ///
  /// In en, this message translates to:
  /// **'Written answer'**
  String get answerTypeWritten;

  /// No description provided for @fieldModelAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer (as written in the notes)'**
  String get fieldModelAnswer;

  /// No description provided for @fieldModelAnswerHelp.
  ///
  /// In en, this message translates to:
  /// **'For Q&A notes and interview questions. These are revised as flashcards, not practised as multiple choice.'**
  String get fieldModelAnswerHelp;

  /// No description provided for @writtenFlashcardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Flashcards from these notes'**
  String get writtenFlashcardsTitle;

  /// No description provided for @writtenFlashcardsMessage.
  ///
  /// In en, this message translates to:
  /// **'{count} verified questions have written answers. Revise them as flashcards: question in front, answer behind.'**
  String writtenFlashcardsMessage(int count);

  /// No description provided for @writtenFlashcardsButton.
  ///
  /// In en, this message translates to:
  /// **'Make flashcards'**
  String get writtenFlashcardsButton;

  /// No description provided for @writtenFlashcardsNeedVerify.
  ///
  /// In en, this message translates to:
  /// **'This paper has questions with written answers. Verify them to revise them as flashcards.'**
  String get writtenFlashcardsNeedVerify;

  /// No description provided for @questionWrittenAnswer.
  ///
  /// In en, this message translates to:
  /// **'Written answer'**
  String get questionWrittenAnswer;

  /// No description provided for @focusStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Start a focus session'**
  String get focusStartTitle;

  /// No description provided for @focusMinutesLabel.
  ///
  /// In en, this message translates to:
  /// **'How long?'**
  String get focusMinutesLabel;

  /// No description provided for @focusMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String focusMinutes(int minutes);

  /// No description provided for @focusWhatLabel.
  ///
  /// In en, this message translates to:
  /// **'What will you work on?'**
  String get focusWhatLabel;

  /// No description provided for @focusDoRevision.
  ///
  /// In en, this message translates to:
  /// **'Revise flashcards'**
  String get focusDoRevision;

  /// No description provided for @focusDoPractice.
  ///
  /// In en, this message translates to:
  /// **'Practise questions'**
  String get focusDoPractice;

  /// No description provided for @focusDoStudy.
  ///
  /// In en, this message translates to:
  /// **'Read your notes and papers'**
  String get focusDoStudy;

  /// No description provided for @focusTip.
  ///
  /// In en, this message translates to:
  /// **'One task only. Silence notifications and keep your phone away. After the session, take a 5-minute break: short breaks help you remember.'**
  String get focusTip;

  /// No description provided for @focusBarLeft.
  ///
  /// In en, this message translates to:
  /// **'Focus · {time} left'**
  String focusBarLeft(String time);

  /// No description provided for @focusEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get focusEnd;

  /// No description provided for @focusEndTitle.
  ///
  /// In en, this message translates to:
  /// **'End this focus session?'**
  String get focusEndTitle;

  /// No description provided for @focusEndBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ve focused for {minutes} min. That time still counts.'**
  String focusEndBody(int minutes);

  /// No description provided for @focusKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get focusKeepGoing;

  /// No description provided for @focusDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus session complete'**
  String get focusDoneTitle;

  /// No description provided for @focusDoneBody.
  ///
  /// In en, this message translates to:
  /// **'You focused for {minutes} minutes. Take a short break, then come back.'**
  String focusDoneBody(int minutes);

  /// No description provided for @focusDoneGoal.
  ///
  /// In en, this message translates to:
  /// **'Today\'s goal reached: {done} of {goal} min.'**
  String focusDoneGoal(int done, int goal);

  /// No description provided for @focusDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Today: {done} of {goal} min.'**
  String focusDoneToday(int done, int goal);

  /// No description provided for @focusDoneTodayNoGoal.
  ///
  /// In en, this message translates to:
  /// **'Today: {done} min focused.'**
  String focusDoneTodayNoGoal(int done);

  /// No description provided for @focusDoneOk.
  ///
  /// In en, this message translates to:
  /// **'Back to studying'**
  String get focusDoneOk;

  /// No description provided for @momentumStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Start your streak today} =1{1-day streak} other{{count}-day streak}}'**
  String momentumStreak(int count);

  /// No description provided for @momentumStreakRule.
  ///
  /// In en, this message translates to:
  /// **'Any practice, revision or focus time counts. One rest day a week keeps a streak going.'**
  String get momentumStreakRule;

  /// No description provided for @momentumGoal.
  ///
  /// In en, this message translates to:
  /// **'{done} of {goal} min focused today'**
  String momentumGoal(int done, int goal);

  /// No description provided for @momentumNoGoal.
  ///
  /// In en, this message translates to:
  /// **'{done} min focused today'**
  String momentumNoGoal(int done);

  /// No description provided for @momentumSetGoal.
  ///
  /// In en, this message translates to:
  /// **'Set a daily goal'**
  String get momentumSetGoal;

  /// No description provided for @momentumAnswered.
  ///
  /// In en, this message translates to:
  /// **'{count} questions answered'**
  String momentumAnswered(int count);

  /// No description provided for @momentumReviewed.
  ///
  /// In en, this message translates to:
  /// **'{count} cards reviewed'**
  String momentumReviewed(int count);

  /// No description provided for @momentumStart.
  ///
  /// In en, this message translates to:
  /// **'Start a focus session'**
  String get momentumStart;

  /// No description provided for @momentumRunning.
  ///
  /// In en, this message translates to:
  /// **'Focus running · {time} left'**
  String momentumRunning(String time);

  /// No description provided for @quoteAnother.
  ///
  /// In en, this message translates to:
  /// **'Another'**
  String get quoteAnother;

  /// No description provided for @conceptExamNote.
  ///
  /// In en, this message translates to:
  /// **'Saved under {exam}. Switch exams from Home.'**
  String conceptExamNote(String exam);

  /// No description provided for @importExamNote.
  ///
  /// In en, this message translates to:
  /// **'Adds to {exam}. To add to another exam, switch exams from Home.'**
  String importExamNote(String exam);

  /// No description provided for @examsPreparingFor.
  ///
  /// In en, this message translates to:
  /// **'Exams you\'re preparing for'**
  String get examsPreparingFor;

  /// No description provided for @conceptsNoneInTopic.
  ///
  /// In en, this message translates to:
  /// **'No concepts here yet. Add one with the button above.'**
  String get conceptsNoneInTopic;

  /// No description provided for @masteryNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get masteryNotStarted;

  /// No description provided for @masteryLearning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get masteryLearning;

  /// No description provided for @masteryPractising.
  ///
  /// In en, this message translates to:
  /// **'Practising'**
  String get masteryPractising;

  /// No description provided for @masteryStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get masteryStrong;

  /// No description provided for @masteryMastered.
  ///
  /// In en, this message translates to:
  /// **'Mastered'**
  String get masteryMastered;

  /// No description provided for @masteryLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level: {level}'**
  String masteryLevelLabel(String level);

  /// No description provided for @masterySyllabusTitle.
  ///
  /// In en, this message translates to:
  /// **'Your syllabus'**
  String get masterySyllabusTitle;

  /// No description provided for @masteryEditSyllabus.
  ///
  /// In en, this message translates to:
  /// **'Edit syllabus'**
  String get masteryEditSyllabus;

  /// No description provided for @masteryAddSyllabus.
  ///
  /// In en, this message translates to:
  /// **'Add syllabus'**
  String get masteryAddSyllabus;

  /// No description provided for @masteryNoSyllabus.
  ///
  /// In en, this message translates to:
  /// **'Add your syllabus to see its subjects and topics here, each with your level.'**
  String get masteryNoSyllabus;

  /// No description provided for @masterySubjectProgress.
  ///
  /// In en, this message translates to:
  /// **'{strong} of {total} strong'**
  String masterySubjectProgress(int strong, int total);

  /// No description provided for @masteryRules.
  ///
  /// In en, this message translates to:
  /// **'Levels use the last {days} days. Learning: under {answers} answers. Strong: {strong} correct or more. Mastered: {mastered}+ answers at {masteredPercent} or more, and marked revised.'**
  String masteryRules(int days, int answers, String strong, int mastered, String masteredPercent);

  /// No description provided for @masteryOffline.
  ///
  /// In en, this message translates to:
  /// **'Practice results need a connection, so levels use your flashcards and revised marks only.'**
  String get masteryOffline;

  /// No description provided for @masteryNoAnswers.
  ///
  /// In en, this message translates to:
  /// **'No practice answers in the last {days} days'**
  String masteryNoAnswers(int days);

  /// No description provided for @masteryNextNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Start with a few practice questions or a concept.'**
  String get masteryNextNotStarted;

  /// No description provided for @masteryNextLearning.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Answer 1 more question to see your level.} other{Answer {count} more questions to see your level.}}'**
  String masteryNextLearning(int count);

  /// No description provided for @masteryNextPractising.
  ///
  /// In en, this message translates to:
  /// **'Aim for {percent} correct, and keep its flashcards remembered.'**
  String masteryNextPractising(String percent);

  /// No description provided for @masteryNextStrong.
  ///
  /// In en, this message translates to:
  /// **'To master it: {answers}+ answers at {percent} correct, then mark it revised.'**
  String masteryNextStrong(int answers, String percent);

  /// No description provided for @masteryNextMastered.
  ///
  /// In en, this message translates to:
  /// **'Mastered. Revise it now and then to keep it.'**
  String get masteryNextMastered;

  /// No description provided for @masteryPractise.
  ///
  /// In en, this message translates to:
  /// **'Practise'**
  String get masteryPractise;

  /// No description provided for @masteryAddConcept.
  ///
  /// In en, this message translates to:
  /// **'Add a concept'**
  String get masteryAddConcept;

  /// No description provided for @masteryUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save that. Check your connection and try again.'**
  String get masteryUpdateFailed;

  /// No description provided for @recallOffer.
  ///
  /// In en, this message translates to:
  /// **'Before your break: a 2-minute recall check helps it stick.'**
  String get recallOffer;

  /// No description provided for @recallStart.
  ///
  /// In en, this message translates to:
  /// **'Recall check'**
  String get recallStart;

  /// No description provided for @recallTitle.
  ///
  /// In en, this message translates to:
  /// **'Recall check'**
  String get recallTitle;

  /// No description provided for @recallWritePrompt.
  ///
  /// In en, this message translates to:
  /// **'Without looking at your notes, write down the key points you just studied.'**
  String get recallWritePrompt;

  /// No description provided for @recallWriteHint.
  ///
  /// In en, this message translates to:
  /// **'Facts, formulas, steps, examples…'**
  String get recallWriteHint;

  /// No description provided for @recallWhy.
  ///
  /// In en, this message translates to:
  /// **'Pulling it from memory strengthens it more than reading it again.'**
  String get recallWhy;

  /// No description provided for @recallInMyHead.
  ///
  /// In en, this message translates to:
  /// **'I recalled it in my head'**
  String get recallInMyHead;

  /// No description provided for @recallCheckNow.
  ///
  /// In en, this message translates to:
  /// **'Compare with my notes'**
  String get recallCheckNow;

  /// No description provided for @recallComparePrompt.
  ///
  /// In en, this message translates to:
  /// **'Now open your notes or papers and compare. How much did you remember?'**
  String get recallComparePrompt;

  /// No description provided for @recallBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get recallBack;

  /// No description provided for @recallAlmostAll.
  ///
  /// In en, this message translates to:
  /// **'Almost all'**
  String get recallAlmostAll;

  /// No description provided for @recallMost.
  ///
  /// In en, this message translates to:
  /// **'Most of it'**
  String get recallMost;

  /// No description provided for @recallHalf.
  ///
  /// In en, this message translates to:
  /// **'About half'**
  String get recallHalf;

  /// No description provided for @recallLittle.
  ///
  /// In en, this message translates to:
  /// **'Only a little'**
  String get recallLittle;

  /// No description provided for @recallAdviceAlmostAll.
  ///
  /// In en, this message translates to:
  /// **'Strong recall. Revising it again in a few days will keep it.'**
  String get recallAdviceAlmostAll;

  /// No description provided for @recallAdviceMost.
  ///
  /// In en, this message translates to:
  /// **'Good. Add what you missed to your notes; those gaps are what to revise first.'**
  String get recallAdviceMost;

  /// No description provided for @recallAdviceHalf.
  ///
  /// In en, this message translates to:
  /// **'Normal after a first pass. Re-read only the parts you missed, then recall again tomorrow.'**
  String get recallAdviceHalf;

  /// No description provided for @recallAdviceLittle.
  ///
  /// In en, this message translates to:
  /// **'That\'s useful to know, not a failure: the effort of recalling is what makes it stick. Re-read the material, then try a short recall again.'**
  String get recallAdviceLittle;

  /// No description provided for @recallSaveHint.
  ///
  /// In en, this message translates to:
  /// **'Save your notes as a concept to get them back on the revision schedule.'**
  String get recallSaveHint;

  /// No description provided for @recallSaveConcept.
  ///
  /// In en, this message translates to:
  /// **'Save as a concept'**
  String get recallSaveConcept;

  /// No description provided for @recallDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get recallDone;

  /// No description provided for @momentumRecallChecks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 recall check} other{{count} recall checks}}'**
  String momentumRecallChecks(int count);

  /// No description provided for @weeklyTitle.
  ///
  /// In en, this message translates to:
  /// **'Weekly review'**
  String get weeklyTitle;

  /// No description provided for @weeklyRange.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String weeklyRange(String start, String end);

  /// No description provided for @weeklyLastPlan.
  ///
  /// In en, this message translates to:
  /// **'Last time you planned'**
  String get weeklyLastPlan;

  /// No description provided for @weeklyNumbersTitle.
  ///
  /// In en, this message translates to:
  /// **'Your last 7 days'**
  String get weeklyNumbersTitle;

  /// No description provided for @weeklyActiveDays.
  ///
  /// In en, this message translates to:
  /// **'Days you studied'**
  String get weeklyActiveDays;

  /// No description provided for @weeklyOfDays.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String weeklyOfDays(int count, int total);

  /// No description provided for @weeklyFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus time'**
  String get weeklyFocus;

  /// No description provided for @weeklyAnswered.
  ///
  /// In en, this message translates to:
  /// **'Questions answered'**
  String get weeklyAnswered;

  /// No description provided for @weeklyAnsweredAccuracy.
  ///
  /// In en, this message translates to:
  /// **'{answered} · {percent} correct'**
  String weeklyAnsweredAccuracy(int answered, String percent);

  /// No description provided for @weeklyReviews.
  ///
  /// In en, this message translates to:
  /// **'Flashcard reviews'**
  String get weeklyReviews;

  /// No description provided for @weeklyRecall.
  ///
  /// In en, this message translates to:
  /// **'Recall checks'**
  String get weeklyRecall;

  /// No description provided for @weeklyBefore.
  ///
  /// In en, this message translates to:
  /// **'week before: {value}'**
  String weeklyBefore(String value);

  /// No description provided for @weeklyNoData.
  ///
  /// In en, this message translates to:
  /// **'not available'**
  String get weeklyNoData;

  /// No description provided for @weeklyRules.
  ///
  /// In en, this message translates to:
  /// **'The last 7 days (today included) compared with the 7 days before. Only what you actually did is counted.'**
  String get weeklyRules;

  /// No description provided for @weeklyOffline.
  ///
  /// In en, this message translates to:
  /// **'Practice answers need a connection, so they\'re not shown now.'**
  String get weeklyOffline;

  /// No description provided for @weeklyNextTitle.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get weeklyNextTitle;

  /// No description provided for @weeklyWeakIntro.
  ///
  /// In en, this message translates to:
  /// **'Start with your weakest topics:'**
  String get weeklyWeakIntro;

  /// No description provided for @weeklyNoWeak.
  ///
  /// In en, this message translates to:
  /// **'No weak topics so far. Keep practising: topics are judged after 10 answers.'**
  String get weeklyNoWeak;

  /// No description provided for @weeklyDueCards.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No flashcards due in the next 7 days.} =1{1 flashcard due in the next 7 days.} other{{count} flashcards due in the next 7 days.}}'**
  String weeklyDueCards(int count);

  /// No description provided for @weeklyReflectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reflect'**
  String get weeklyReflectTitle;

  /// No description provided for @weeklyWentWell.
  ///
  /// In en, this message translates to:
  /// **'What went well this week?'**
  String get weeklyWentWell;

  /// No description provided for @weeklyNextWeek.
  ///
  /// In en, this message translates to:
  /// **'What will you do differently next week?'**
  String get weeklyNextWeek;

  /// No description provided for @weeklyPrivate.
  ///
  /// In en, this message translates to:
  /// **'Saved only on this device. Next week\'s review shows your plan.'**
  String get weeklyPrivate;

  /// No description provided for @weeklySave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get weeklySave;

  /// No description provided for @weeklySaved.
  ///
  /// In en, this message translates to:
  /// **'Saved. See you next week.'**
  String get weeklySaved;

  /// No description provided for @weeklyHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your weekly review is ready'**
  String get weeklyHomeTitle;

  /// No description provided for @weeklyHomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Two minutes: see your week, choose what\'s next.'**
  String get weeklyHomeMessage;

  /// No description provided for @weeklyHomeOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get weeklyHomeOpen;

  /// No description provided for @aiErrorPlusRequired.
  ///
  /// In en, this message translates to:
  /// **'AI features are part of PrepLoop Plus.'**
  String get aiErrorPlusRequired;

  /// No description provided for @aiErrorAllowanceUsed.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used the AI requests for your current access period.'**
  String get aiErrorAllowanceUsed;

  /// No description provided for @plusSee.
  ///
  /// In en, this message translates to:
  /// **'See Plus'**
  String get plusSee;

  /// No description provided for @plusPromptSearch.
  ///
  /// In en, this message translates to:
  /// **'AI answers from your papers, explained simply, are part of PrepLoop Plus.'**
  String get plusPromptSearch;

  /// No description provided for @plusPromptRead.
  ///
  /// In en, this message translates to:
  /// **'Reading papers with AI is part of PrepLoop Plus.'**
  String get plusPromptRead;

  /// No description provided for @plusPromptSolution.
  ///
  /// In en, this message translates to:
  /// **'Step-by-step AI solutions are part of PrepLoop Plus.'**
  String get plusPromptSolution;

  /// No description provided for @todayTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayTitle;

  /// No description provided for @todayTasks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 thing to do} other{{count} things to do}}'**
  String todayTasks(int count);

  /// No description provided for @todayNothingPlanned.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned yet. Start with some practice questions, or import a paper to practise from.'**
  String get todayNothingPlanned;

  /// No description provided for @todayImportPaper.
  ///
  /// In en, this message translates to:
  /// **'Import a paper'**
  String get todayImportPaper;

  /// No description provided for @importFindingQuestions.
  ///
  /// In en, this message translates to:
  /// **'Pages read · finding the questions…'**
  String get importFindingQuestions;

  /// No description provided for @importNeedALook.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{all look fine} =1{1 needs a look} other{{count} need a look}}'**
  String importNeedALook(int count);

  /// No description provided for @importReadyNotice.
  ///
  /// In en, this message translates to:
  /// **'{file} is ready: {result}'**
  String importReadyNotice(String file, String result);

  /// No description provided for @importFailedNotice.
  ///
  /// In en, this message translates to:
  /// **'{file} couldn\'t be read. Open your papers to see why.'**
  String importFailedNotice(String file);

  /// No description provided for @importReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get importReview;

  /// No description provided for @importOpenPapers.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get importOpenPapers;

  /// No description provided for @importOnHome.
  ///
  /// In en, this message translates to:
  /// **'Importing {file}: {status}'**
  String importOnHome(String file, String status);

  /// No description provided for @repeatsKindRepeated.
  ///
  /// In en, this message translates to:
  /// **'Repeated'**
  String get repeatsKindRepeated;

  /// No description provided for @repeatsKindNotRepeated.
  ///
  /// In en, this message translates to:
  /// **'Not repeated'**
  String get repeatsKindNotRepeated;

  /// No description provided for @notRepeatedWhatTitle.
  ///
  /// In en, this message translates to:
  /// **'What these papers didn\'t ask'**
  String get notRepeatedWhatTitle;

  /// No description provided for @notRepeatedNotAPrediction.
  ///
  /// In en, this message translates to:
  /// **'This only describes the papers counted above. It is not a prediction: a topic that hasn\'t come in these papers can still be asked. With few papers, many topics show up here.'**
  String get notRepeatedNotAPrediction;

  /// No description provided for @notRepeatedWithoutTopic.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 question has no topic yet, so it may belong to a topic below. Give it a topic on its paper\'s review screen.} other{{count} questions have no topic yet, so some may belong to topics below. Give them topics on each paper\'s review screen.}}'**
  String notRepeatedWithoutTopic(int count);

  /// No description provided for @notRepeatedNotSeenTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Syllabus topics not seen} =1{1 syllabus topic not seen} other{{count} syllabus topics not seen}}'**
  String notRepeatedNotSeenTitle(int count);

  /// No description provided for @notRepeatedNoSyllabus.
  ///
  /// In en, this message translates to:
  /// **'Add your syllabus to see which of its topics haven\'t come in your papers.'**
  String get notRepeatedNoSyllabus;

  /// No description provided for @notRepeatedAllSeen.
  ///
  /// In en, this message translates to:
  /// **'Every syllabus topic has come at least once in these papers.'**
  String get notRepeatedAllSeen;

  /// No description provided for @notRepeatedStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get notRepeatedStudy;

  /// No description provided for @notRepeatedOnceTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 topic came in only one paper} other{{count} topics came in only one paper}}'**
  String notRepeatedOnceTitle(int count);

  /// No description provided for @notRepeatedOnceNote.
  ///
  /// In en, this message translates to:
  /// **'Asked once and not repeated in the others (reviewed questions only).'**
  String get notRepeatedOnceNote;

  /// No description provided for @notRepeatedTypesTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 question type not seen yet} other{{count} question types not seen yet}}'**
  String notRepeatedTypesTitle(int count);

  /// No description provided for @notRepeatedTypesNote.
  ///
  /// In en, this message translates to:
  /// **'Known question types of the topics that did come, which none of these papers used.'**
  String get notRepeatedTypesNote;

  /// No description provided for @starterTitle.
  ///
  /// In en, this message translates to:
  /// **'Starter papers'**
  String get starterTitle;

  /// No description provided for @starterReady.
  ///
  /// In en, this message translates to:
  /// **'{papers, plural, =1{1 previous {exam} paper is ready to practise: {questions} checked questions.} other{{papers} previous {exam} papers are ready to practise: {questions} checked questions.}}'**
  String starterReady(int papers, String exam, int questions);

  /// No description provided for @starterPractise.
  ///
  /// In en, this message translates to:
  /// **'Practise'**
  String get starterPractise;

  /// No description provided for @starterRepeats.
  ///
  /// In en, this message translates to:
  /// **'Topics that repeat'**
  String get starterRepeats;

  /// No description provided for @starterSeeShared.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{See 1 starter paper} other{See {count} starter papers}}'**
  String starterSeeShared(int count);

  /// No description provided for @starterPapersShort.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 paper} other{{count} papers}}'**
  String starterPapersShort(int count);

  /// No description provided for @learnStartTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you want to start?'**
  String get learnStartTitle;

  /// No description provided for @learnOptionLearn.
  ///
  /// In en, this message translates to:
  /// **'I\'m new to a topic: teach me first'**
  String get learnOptionLearn;

  /// No description provided for @learnOptionLearnHint.
  ///
  /// In en, this message translates to:
  /// **'A short lesson with key points, a worked example and common mistakes.'**
  String get learnOptionLearnHint;

  /// No description provided for @learnOptionTest.
  ///
  /// In en, this message translates to:
  /// **'I know a topic: test my knowledge'**
  String get learnOptionTest;

  /// No description provided for @learnOptionTestHint.
  ///
  /// In en, this message translates to:
  /// **'Questions that check what you know, with explanations.'**
  String get learnOptionTestHint;

  /// No description provided for @learnOptionPaper.
  ///
  /// In en, this message translates to:
  /// **'Import a previous year paper'**
  String get learnOptionPaper;

  /// No description provided for @learnOptionPaperHint.
  ///
  /// In en, this message translates to:
  /// **'Upload a PDF: PrepLoop finds its questions, answers and topics.'**
  String get learnOptionPaperHint;

  /// No description provided for @learnNeedsAi.
  ///
  /// In en, this message translates to:
  /// **'Needs AI help, which isn\'t available right now.'**
  String get learnNeedsAi;

  /// No description provided for @learnPlusMessage.
  ///
  /// In en, this message translates to:
  /// **'Lessons and knowledge checks use AI, which is part of PrepLoop Plus.'**
  String get learnPlusMessage;

  /// No description provided for @learnPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a topic'**
  String get learnPickTitle;

  /// No description provided for @learnPickSyllabus.
  ///
  /// In en, this message translates to:
  /// **'From your syllabus'**
  String get learnPickSyllabus;

  /// No description provided for @learnPickNoSyllabus.
  ///
  /// In en, this message translates to:
  /// **'Add your syllabus to pick from its topics, or type one below.'**
  String get learnPickNoSyllabus;

  /// No description provided for @learnPickTyped.
  ///
  /// In en, this message translates to:
  /// **'Or type a topic'**
  String get learnPickTyped;

  /// No description provided for @learnPickTypedHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Percentage, Simple interest'**
  String get learnPickTypedHint;

  /// No description provided for @learnPickGo.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get learnPickGo;

  /// No description provided for @learnPickSends.
  ///
  /// In en, this message translates to:
  /// **'The topic name is sent to the AI service. Nothing else is shared.'**
  String get learnPickSends;

  /// No description provided for @learnLessonTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn: {topic}'**
  String learnLessonTitle(String topic);

  /// No description provided for @learnLessonLoading.
  ///
  /// In en, this message translates to:
  /// **'Writing your lesson…'**
  String get learnLessonLoading;

  /// No description provided for @learnOverview.
  ///
  /// In en, this message translates to:
  /// **'What it is'**
  String get learnOverview;

  /// No description provided for @learnKeyPoints.
  ///
  /// In en, this message translates to:
  /// **'Key points'**
  String get learnKeyPoints;

  /// No description provided for @learnExample.
  ///
  /// In en, this message translates to:
  /// **'Worked example'**
  String get learnExample;

  /// No description provided for @learnShowAnswer.
  ///
  /// In en, this message translates to:
  /// **'Show the answer'**
  String get learnShowAnswer;

  /// No description provided for @learnMistakes.
  ///
  /// In en, this message translates to:
  /// **'Common mistakes'**
  String get learnMistakes;

  /// No description provided for @learnNotConfident.
  ///
  /// In en, this message translates to:
  /// **'The AI wasn\'t sure about this lesson. Check it against your book or notes.'**
  String get learnNotConfident;

  /// No description provided for @learnCaution.
  ///
  /// In en, this message translates to:
  /// **'Written by AI ({model}) and not checked by anyone. It can be wrong: check it before relying on it.'**
  String learnCaution(String model);

  /// No description provided for @learnAiLabel.
  ///
  /// In en, this message translates to:
  /// **'AI-generated · not checked'**
  String get learnAiLabel;

  /// No description provided for @learnTestMe.
  ///
  /// In en, this message translates to:
  /// **'Test my knowledge'**
  String get learnTestMe;

  /// No description provided for @learnSaveConcept.
  ///
  /// In en, this message translates to:
  /// **'Save as a concept'**
  String get learnSaveConcept;

  /// No description provided for @learnQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'Test: {topic}'**
  String learnQuizTitle(String topic);

  /// No description provided for @learnQuizLoading.
  ///
  /// In en, this message translates to:
  /// **'Writing your questions…'**
  String get learnQuizLoading;

  /// No description provided for @learnQuizNote.
  ///
  /// In en, this message translates to:
  /// **'AI questions, not from any paper and not checked. They don\'t count toward your progress.'**
  String get learnQuizNote;

  /// No description provided for @learnQuizProgress.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String learnQuizProgress(int current, int total);

  /// No description provided for @learnQuizCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct.'**
  String get learnQuizCorrect;

  /// No description provided for @learnQuizWrong.
  ///
  /// In en, this message translates to:
  /// **'Not quite. The answer is {option}.'**
  String learnQuizWrong(String option);

  /// No description provided for @learnQuizNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get learnQuizNext;

  /// No description provided for @learnQuizFinish.
  ///
  /// In en, this message translates to:
  /// **'See my result'**
  String get learnQuizFinish;

  /// No description provided for @learnQuizScore.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {total} correct'**
  String learnQuizScore(int correct, int total);

  /// No description provided for @learnQuizKnowsIt.
  ///
  /// In en, this message translates to:
  /// **'You know this topic well. Practise questions from papers to keep it strong.'**
  String get learnQuizKnowsIt;

  /// No description provided for @learnQuizPartly.
  ///
  /// In en, this message translates to:
  /// **'You know parts of it. Read the lesson for the points you missed, then try new questions.'**
  String get learnQuizPartly;

  /// No description provided for @learnQuizLearnFirst.
  ///
  /// In en, this message translates to:
  /// **'This topic needs learning first. Start with the lesson.'**
  String get learnQuizLearnFirst;

  /// No description provided for @learnQuizRules.
  ///
  /// In en, this message translates to:
  /// **'Know it: {knowIt} or more correct. Partly: {partly} or more. Judged only on {min} or more questions.'**
  String learnQuizRules(String knowIt, String partly, int min);

  /// No description provided for @learnQuizAgain.
  ///
  /// In en, this message translates to:
  /// **'New questions'**
  String get learnQuizAgain;

  /// No description provided for @learnQuizLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn this topic'**
  String get learnQuizLearn;

  /// No description provided for @learnQuizDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get learnQuizDone;

  /// No description provided for @learnTopicLearn.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get learnTopicLearn;

  /// No description provided for @learnTopicTest.
  ///
  /// In en, this message translates to:
  /// **'Test me'**
  String get learnTopicTest;

  /// No description provided for @plusFeatureLessons.
  ///
  /// In en, this message translates to:
  /// **'AI lessons and knowledge checks on any topic'**
  String get plusFeatureLessons;

  /// No description provided for @learnConceptSource.
  ///
  /// In en, this message translates to:
  /// **'AI lesson ({model}), not checked'**
  String learnConceptSource(String model);

  /// No description provided for @learnQuizQuestionLabel.
  ///
  /// In en, this message translates to:
  /// **'AI question · not from a paper'**
  String get learnQuizQuestionLabel;

  /// No description provided for @learnQuizKeyCaveat.
  ///
  /// In en, this message translates to:
  /// **'The AI chose this answer and no one has checked it. If it looks wrong, trust your book.'**
  String get learnQuizKeyCaveat;

  /// No description provided for @learnQuizTooFew.
  ///
  /// In en, this message translates to:
  /// **'Too few questions to judge this topic. Try new questions.'**
  String get learnQuizTooFew;

  /// No description provided for @paperActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'{name}'**
  String paperActionsTitle(String name);

  /// No description provided for @paperSolve.
  ///
  /// In en, this message translates to:
  /// **'Solve this paper'**
  String get paperSolve;

  /// No description provided for @paperSolveHint.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 question, one at a time: pick an option or type your answer.} other{{count} questions, one at a time: pick an option or type your answer.}}'**
  String paperSolveHint(int count);

  /// No description provided for @paperSolveNotReady.
  ///
  /// In en, this message translates to:
  /// **'Available once PrepLoop has found this paper\'s questions.'**
  String get paperSolveNotReady;

  /// No description provided for @paperRead.
  ///
  /// In en, this message translates to:
  /// **'Read this paper'**
  String get paperRead;

  /// No description provided for @paperReadHint.
  ///
  /// In en, this message translates to:
  /// **'See the PDF exactly as you uploaded it.'**
  String get paperReadHint;

  /// No description provided for @paperReview.
  ///
  /// In en, this message translates to:
  /// **'Review and correct questions'**
  String get paperReview;

  /// No description provided for @paperReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Check and fix what PrepLoop read from the PDF.'**
  String get paperReviewHint;

  /// No description provided for @paperReadTitle.
  ///
  /// In en, this message translates to:
  /// **'Read: {name}'**
  String paperReadTitle(String name);

  /// No description provided for @paperPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String paperPageOf(int page, int total);

  /// No description provided for @paperPageFailed.
  ///
  /// In en, this message translates to:
  /// **'This page couldn\'t be loaded.'**
  String get paperPageFailed;

  /// No description provided for @paperSolveTitle.
  ///
  /// In en, this message translates to:
  /// **'Solve: {name}'**
  String paperSolveTitle(String name);

  /// No description provided for @paperSolveEmpty.
  ///
  /// In en, this message translates to:
  /// **'No questions were found in this paper yet.'**
  String get paperSolveEmpty;

  /// No description provided for @paperSolveProgress.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String paperSolveProgress(int current, int total);

  /// No description provided for @paperSolveNumber.
  ///
  /// In en, this message translates to:
  /// **'Q. {number} in the paper'**
  String paperSolveNumber(int number);

  /// No description provided for @paperSolveScore.
  ///
  /// In en, this message translates to:
  /// **'{correct} correct of {answered} answered'**
  String paperSolveScore(int correct, int answered);

  /// No description provided for @paperSolveUnreviewed.
  ///
  /// In en, this message translates to:
  /// **'Read from your PDF automatically and not reviewed yet, so it may contain reading mistakes.'**
  String get paperSolveUnreviewed;

  /// No description provided for @paperSolveCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct.'**
  String get paperSolveCorrect;

  /// No description provided for @paperSolveWrong.
  ///
  /// In en, this message translates to:
  /// **'Not quite. The answer is ({label}).'**
  String paperSolveWrong(String label);

  /// No description provided for @paperSolveNoKey.
  ///
  /// In en, this message translates to:
  /// **'Your paper doesn\'t give the answer to this question.'**
  String get paperSolveNoKey;

  /// No description provided for @paperSolveTypeAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get paperSolveTypeAnswer;

  /// No description provided for @paperSolveCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get paperSolveCheck;

  /// No description provided for @paperSolveTypedWrong.
  ///
  /// In en, this message translates to:
  /// **'Not quite. The paper\'s answer is {answer}.'**
  String paperSolveTypedWrong(String answer);

  /// No description provided for @paperSolveCheckAi.
  ///
  /// In en, this message translates to:
  /// **'Check with AI'**
  String get paperSolveCheckAi;

  /// No description provided for @paperSolveCheckingAi.
  ///
  /// In en, this message translates to:
  /// **'The AI is checking your answer…'**
  String get paperSolveCheckingAi;

  /// No description provided for @paperSolveShowPaperAnswer.
  ///
  /// In en, this message translates to:
  /// **'Show the answer from the paper'**
  String get paperSolveShowPaperAnswer;

  /// No description provided for @paperSolvePaperAnswer.
  ///
  /// In en, this message translates to:
  /// **'Answer in your paper'**
  String get paperSolvePaperAnswer;

  /// No description provided for @paperSolveVerdictCorrect.
  ///
  /// In en, this message translates to:
  /// **'Your answer is correct.'**
  String get paperSolveVerdictCorrect;

  /// No description provided for @paperSolveVerdictPartly.
  ///
  /// In en, this message translates to:
  /// **'Your answer is partly right.'**
  String get paperSolveVerdictPartly;

  /// No description provided for @paperSolveVerdictIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Your answer is not right.'**
  String get paperSolveVerdictIncorrect;

  /// No description provided for @paperSolveIdeal.
  ///
  /// In en, this message translates to:
  /// **'A good answer'**
  String get paperSolveIdeal;

  /// No description provided for @paperSolvePaperAgrees.
  ///
  /// In en, this message translates to:
  /// **'The AI\'s answer matches the one in your paper.'**
  String get paperSolvePaperAgrees;

  /// No description provided for @paperSolvePaperDiffers.
  ///
  /// In en, this message translates to:
  /// **'The AI\'s answer differs from the one in your paper. Check your book or notes.'**
  String get paperSolvePaperDiffers;

  /// No description provided for @paperSolveNotConfident.
  ///
  /// In en, this message translates to:
  /// **'The AI wasn\'t sure about this one.'**
  String get paperSolveNotConfident;

  /// No description provided for @paperSolveAiCaution.
  ///
  /// In en, this message translates to:
  /// **'Checked by AI ({model}), not by a person. It can be wrong.'**
  String paperSolveAiCaution(String model);

  /// No description provided for @paperSolveExplanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get paperSolveExplanation;

  /// No description provided for @paperSolveUnmarked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 not marked (no answer key)} other{{count} not marked (no answer key)}}'**
  String paperSolveUnmarked(int count);

  /// No description provided for @paperSolveNoOptions.
  ///
  /// In en, this message translates to:
  /// **'This question\'s options weren\'t read from your PDF, so it can\'t be answered here. Fix it on the paper\'s review screen.'**
  String get paperSolveNoOptions;

  /// No description provided for @paperSolveAiNoFigures.
  ///
  /// In en, this message translates to:
  /// **'This question depends on a figure, so AI can\'t check the answer.'**
  String get paperSolveAiNoFigures;

  /// No description provided for @conceptAiLabelKept.
  ///
  /// In en, this message translates to:
  /// **'Made from an AI lesson: it always stays labelled as AI-generated.'**
  String get conceptAiLabelKept;

  /// No description provided for @topicSecondsPerAnswer.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s per answer'**
  String topicSecondsPerAnswer(String seconds);

  /// No description provided for @topicRepeatedMistakes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 question wrong more than once} other{{count} questions wrong more than once}}'**
  String topicRepeatedMistakes(int count);

  /// No description provided for @reasonOftenForgotten.
  ///
  /// In en, this message translates to:
  /// **'often forgotten'**
  String get reasonOftenForgotten;

  /// No description provided for @reasonRepeatedMistakes.
  ///
  /// In en, this message translates to:
  /// **'the same mistakes again'**
  String get reasonRepeatedMistakes;

  /// No description provided for @reasonSlower.
  ///
  /// In en, this message translates to:
  /// **'slower than your usual pace'**
  String get reasonSlower;

  /// No description provided for @planRefreshTitle.
  ///
  /// In en, this message translates to:
  /// **'Refresh {topic}'**
  String planRefreshTitle(String topic);

  /// No description provided for @reasonNotPractisedFor.
  ///
  /// In en, this message translates to:
  /// **'Not practised for {days} days'**
  String reasonNotPractisedFor(int days);

  /// No description provided for @progressRulesMore.
  ///
  /// In en, this message translates to:
  /// **'A topic is also weak with {mistakes} or more questions answered wrong in two sessions, or when its answers take {factor} times your usual time (after {timed} timed answers). A topic not practised for {days} days is suggested for a refresh.'**
  String progressRulesMore(int mistakes, String factor, int timed, int days);

  /// No description provided for @readinessTitle.
  ///
  /// In en, this message translates to:
  /// **'Readiness'**
  String get readinessTitle;

  /// No description provided for @readinessCoverage.
  ///
  /// In en, this message translates to:
  /// **'{practised} of {topics} syllabus topics practised'**
  String readinessCoverage(int practised, int topics);

  /// No description provided for @readinessStrong.
  ///
  /// In en, this message translates to:
  /// **'{strong} strong or mastered'**
  String readinessStrong(int strong);

  /// No description provided for @readinessSubject.
  ///
  /// In en, this message translates to:
  /// **'{practised}/{topics} practised · {strong} strong'**
  String readinessSubject(int practised, int topics, int strong);

  /// No description provided for @readinessNoSyllabus.
  ///
  /// In en, this message translates to:
  /// **'Add your syllabus topics to see how much of the syllabus you have covered.'**
  String get readinessNoSyllabus;

  /// No description provided for @readinessEvidenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Evidence so far'**
  String get readinessEvidenceTitle;

  /// No description provided for @readinessRecent.
  ///
  /// In en, this message translates to:
  /// **'{answers} answers in the last {days} days, {percent} correct'**
  String readinessRecent(int answers, int days, String percent);

  /// No description provided for @readinessNoRecent.
  ///
  /// In en, this message translates to:
  /// **'No practice answers in the last {days} days.'**
  String readinessNoRecent(int days);

  /// No description provided for @readinessOffline.
  ///
  /// In en, this message translates to:
  /// **'Practice evidence needs a connection.'**
  String get readinessOffline;

  /// No description provided for @readinessMocks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 mock test} other{{count} mock tests}} in the last {days} days; latest: {score} of {max} on {date}'**
  String readinessMocks(int count, int days, String score, String max, String date);

  /// No description provided for @readinessNoMock.
  ///
  /// In en, this message translates to:
  /// **'No mock test submitted yet.'**
  String get readinessNoMock;

  /// No description provided for @readinessNotPrediction.
  ///
  /// In en, this message translates to:
  /// **'This shows what you have covered and what your answers show so far. It is not a prediction of your result.'**
  String get readinessNotPrediction;

  /// No description provided for @settingsAppLanguage.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get settingsAppLanguage;

  /// No description provided for @settingsContentLanguage.
  ///
  /// In en, this message translates to:
  /// **'Papers, syllabus and notes'**
  String get settingsContentLanguage;

  /// No description provided for @settingsContentLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'Chosen first when you add a paper, syllabus or note; you can still pick another each time.'**
  String get settingsContentLanguageHint;

  /// No description provided for @settingsAiLanguage.
  ///
  /// In en, this message translates to:
  /// **'AI lessons and checks'**
  String get settingsAiLanguage;

  /// No description provided for @settingsAiLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'AI explanations are written in their question\'s language.'**
  String get settingsAiLanguageHint;

  /// No description provided for @languageSameAsApp.
  ///
  /// In en, this message translates to:
  /// **'Same as app'**
  String get languageSameAsApp;

  /// No description provided for @mockSectionsIndicative.
  ///
  /// In en, this message translates to:
  /// **'the notice gives this section split as indicative; real papers may vary'**
  String get mockSectionsIndicative;

  /// No description provided for @studyTopicsHeading.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 topic from your papers} other{{count} topics from your papers}}'**
  String studyTopicsHeading(int count);

  /// No description provided for @studyTopicsFewer.
  ///
  /// In en, this message translates to:
  /// **'Your papers cover {found} of the {requested} topics you asked for.'**
  String studyTopicsFewer(int found, int requested);

  /// No description provided for @studyTopicsNote.
  ///
  /// In en, this message translates to:
  /// **'Ordered by how much your papers cover each topic. This is not a prediction of the exam.'**
  String get studyTopicsNote;

  /// No description provided for @studyNotConfident.
  ///
  /// In en, this message translates to:
  /// **'The AI wasn\'t sure about parts of this: the text may be unclear or the papers may disagree.'**
  String get studyNotConfident;

  /// No description provided for @studyCaution.
  ///
  /// In en, this message translates to:
  /// **'Written by AI ({model}) from your papers. It can still be wrong: open a source to check it.'**
  String studyCaution(String model);

  /// No description provided for @studySourcePage.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String studySourcePage(int page);

  /// No description provided for @studyChoosePaper.
  ///
  /// In en, this message translates to:
  /// **'Which paper should be summarised?'**
  String get studyChoosePaper;

  /// No description provided for @studyNoPapers.
  ///
  /// In en, this message translates to:
  /// **'Import a paper first, then ask for its summary.'**
  String get studyNoPapers;

  /// No description provided for @paperSummaryHeading.
  ///
  /// In en, this message translates to:
  /// **'Summary of {name}'**
  String paperSummaryHeading(String name);

  /// No description provided for @paperSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Summary: {name}'**
  String paperSummaryTitle(String name);

  /// No description provided for @paperSummaryPartial.
  ///
  /// In en, this message translates to:
  /// **'This paper is too long to read in full: this covers its first {read} of {total} pages with text.'**
  String paperSummaryPartial(int read, int total);

  /// No description provided for @paperSummaryLoading.
  ///
  /// In en, this message translates to:
  /// **'Reading the whole paper. This can take a minute…'**
  String get paperSummaryLoading;

  /// No description provided for @paperSummaryNoText.
  ///
  /// In en, this message translates to:
  /// **'No readable text was found in this paper, so it can\'t be summarised.'**
  String get paperSummaryNoText;

  /// No description provided for @paperSummarize.
  ///
  /// In en, this message translates to:
  /// **'Summarize this paper'**
  String get paperSummarize;

  /// No description provided for @paperSummarizeHint.
  ///
  /// In en, this message translates to:
  /// **'The whole paper in 10-15 simple points. Its text is sent to the AI service.'**
  String get paperSummarizeHint;

  /// No description provided for @ladderTitle.
  ///
  /// In en, this message translates to:
  /// **'Challenge Ladder'**
  String get ladderTitle;

  /// No description provided for @ladderTagline.
  ///
  /// In en, this message translates to:
  /// **'5 questions. Each one harder. How high can you climb?'**
  String get ladderTagline;

  /// No description provided for @ladderBest.
  ///
  /// In en, this message translates to:
  /// **'Your best: step {step} in {topic}'**
  String ladderBest(int step, String topic);

  /// No description provided for @ladderAnyTopic.
  ///
  /// In en, this message translates to:
  /// **'Any topic'**
  String get ladderAnyTopic;

  /// No description provided for @ladderPickTopic.
  ///
  /// In en, this message translates to:
  /// **'Choose a topic'**
  String get ladderPickTopic;

  /// No description provided for @ladderSearchTopics.
  ///
  /// In en, this message translates to:
  /// **'Search topics'**
  String get ladderSearchTopics;

  /// No description provided for @ladderTopicPapers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{in 1 of your papers} other{in {count} of your papers}}'**
  String ladderTopicPapers(int count);

  /// No description provided for @ladderHonestNote.
  ///
  /// In en, this message translates to:
  /// **'Practice questions written by AI from the patterns in your papers. Not past-paper questions, and not a prediction of the exam.'**
  String get ladderHonestNote;

  /// No description provided for @ladderWebOnly.
  ///
  /// In en, this message translates to:
  /// **'You have no reviewed questions on this topic yet, so these questions will come from web references only.'**
  String get ladderWebOnly;

  /// No description provided for @ladderStart.
  ///
  /// In en, this message translates to:
  /// **'Start climbing'**
  String get ladderStart;

  /// No description provided for @ladderConsentTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get ladderConsentTitle;

  /// No description provided for @ladderConsentBody.
  ///
  /// In en, this message translates to:
  /// **'Questions from your imported papers are sent to an AI service to create practice questions. The topic name is also used in a web search.'**
  String get ladderConsentBody;

  /// No description provided for @ladderConsentYes.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get ladderConsentYes;

  /// No description provided for @ladderConsentNo.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get ladderConsentNo;

  /// No description provided for @ladderWriting.
  ///
  /// In en, this message translates to:
  /// **'Building your ladder…'**
  String get ladderWriting;

  /// No description provided for @ladderWritingHint.
  ///
  /// In en, this message translates to:
  /// **'Each question is written, then solved separately to check its answer.'**
  String get ladderWritingHint;

  /// No description provided for @ladderStepLabel.
  ///
  /// In en, this message translates to:
  /// **'Step {step} · {difficulty}'**
  String ladderStepLabel(int step, String difficulty);

  /// No description provided for @ladderStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total} · {difficulty}'**
  String ladderStepOf(int step, int total, String difficulty);

  /// No description provided for @ladderEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get ladderEasy;

  /// No description provided for @ladderMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get ladderMedium;

  /// No description provided for @ladderMediumHard.
  ///
  /// In en, this message translates to:
  /// **'Medium-hard'**
  String get ladderMediumHard;

  /// No description provided for @ladderHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get ladderHard;

  /// No description provided for @ladderExtremeHard.
  ///
  /// In en, this message translates to:
  /// **'Extreme hard'**
  String get ladderExtremeHard;

  /// No description provided for @ladderBasisPapers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Pattern seen in 1 of your papers} other{Pattern seen in {count} of your papers}}'**
  String ladderBasisPapers(int count);

  /// No description provided for @ladderBasisWeb.
  ///
  /// In en, this message translates to:
  /// **'Pattern from web references'**
  String get ladderBasisWeb;

  /// No description provided for @ladderBasisBoth.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Pattern seen in 1 of your papers and web references} other{Pattern seen in {count} of your papers and web references}}'**
  String ladderBasisBoth(int count);

  /// No description provided for @ladderFromPapers.
  ///
  /// In en, this message translates to:
  /// **'From your papers · {paper}'**
  String ladderFromPapers(String paper);

  /// No description provided for @ladderTimer.
  ///
  /// In en, this message translates to:
  /// **'Timer (target {seconds} s)'**
  String ladderTimer(int seconds);

  /// No description provided for @ladderTimerRunning.
  ///
  /// In en, this message translates to:
  /// **'{elapsed} s of {seconds} s'**
  String ladderTimerRunning(int elapsed, int seconds);

  /// No description provided for @ladderRight.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get ladderRight;

  /// No description provided for @ladderWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong'**
  String get ladderWrong;

  /// No description provided for @ladderSolution.
  ///
  /// In en, this message translates to:
  /// **'Solution'**
  String get ladderSolution;

  /// No description provided for @ladderShortcut.
  ///
  /// In en, this message translates to:
  /// **'Shortcut'**
  String get ladderShortcut;

  /// No description provided for @ladderNext.
  ///
  /// In en, this message translates to:
  /// **'Next step'**
  String get ladderNext;

  /// No description provided for @ladderSeeResults.
  ///
  /// In en, this message translates to:
  /// **'See results'**
  String get ladderSeeResults;

  /// No description provided for @ladderResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your climb'**
  String get ladderResultsTitle;

  /// No description provided for @ladderScore.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {total} right'**
  String ladderScore(int correct, int total);

  /// No description provided for @ladderTime.
  ///
  /// In en, this message translates to:
  /// **'Time: {minutes} min {seconds} s'**
  String ladderTime(int minutes, int seconds);

  /// No description provided for @ladderPartlyRight.
  ///
  /// In en, this message translates to:
  /// **'Partly right'**
  String get ladderPartlyRight;

  /// No description provided for @ladderMarks.
  ///
  /// In en, this message translates to:
  /// **'Marks: {marks} of {possible}'**
  String ladderMarks(String marks, String possible);

  /// No description provided for @ladderCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get ladderCorrectAnswer;

  /// No description provided for @descriptiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Written answers'**
  String get descriptiveTitle;

  /// No description provided for @descriptiveTagline.
  ///
  /// In en, this message translates to:
  /// **'Five questions on a topic, each asking for more, with estimated marks.'**
  String get descriptiveTagline;

  /// No description provided for @descriptiveNoTopics.
  ///
  /// In en, this message translates to:
  /// **'Add topics to this exam first.'**
  String get descriptiveNoTopics;

  /// No description provided for @descriptiveIntro.
  ///
  /// In en, this message translates to:
  /// **'You\'ll answer five practice questions, from a short definition up to a case or critical evaluation. Each one is written by AI and checked against its own marking points.'**
  String get descriptiveIntro;

  /// No description provided for @descriptivePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Your answers, any photo you add and example questions from your papers go to the AI service. Photos aren\'t stored.'**
  String get descriptivePrivacy;

  /// No description provided for @descriptiveEstimateLabel.
  ///
  /// In en, this message translates to:
  /// **'Estimated marks from AI feedback, not an official grade.'**
  String get descriptiveEstimateLabel;

  /// No description provided for @descriptiveStart.
  ///
  /// In en, this message translates to:
  /// **'Start writing'**
  String get descriptiveStart;

  /// No description provided for @descriptiveWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing the question and checking its marking points…'**
  String get descriptiveWriting;

  /// No description provided for @descriptiveMarking.
  ///
  /// In en, this message translates to:
  /// **'Marking your answer. It\'s marked more than once, so this can take a minute.'**
  String get descriptiveMarking;

  /// No description provided for @descriptiveStepOf.
  ///
  /// In en, this message translates to:
  /// **'Question {step} of {total}: {level}'**
  String descriptiveStepOf(int step, int total, String level);

  /// No description provided for @descriptiveMarksAndLength.
  ///
  /// In en, this message translates to:
  /// **'{marks} marks · about {words} words (PrepLoop\'s suggestion, not an exam rule)'**
  String descriptiveMarksAndLength(String marks, int words);

  /// No description provided for @descriptiveAiQuestion.
  ///
  /// In en, this message translates to:
  /// **'AI-generated practice question, not from an official paper.'**
  String get descriptiveAiQuestion;

  /// No description provided for @descriptiveYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get descriptiveYourAnswer;

  /// No description provided for @descriptiveFromPhoto.
  ///
  /// In en, this message translates to:
  /// **'Read from a photo'**
  String get descriptiveFromPhoto;

  /// No description provided for @descriptiveReadingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Reading the photo…'**
  String get descriptiveReadingPhoto;

  /// No description provided for @descriptiveCheckPhoto.
  ///
  /// In en, this message translates to:
  /// **'Check this against your page and correct it before sending. Your corrected text is what gets marked.'**
  String get descriptiveCheckPhoto;

  /// No description provided for @descriptivePhotoUnclear.
  ///
  /// In en, this message translates to:
  /// **'Some of the writing was hard to read. [?] marks what couldn\'t be read.'**
  String get descriptivePhotoUnclear;

  /// No description provided for @descriptiveSubmit.
  ///
  /// In en, this message translates to:
  /// **'Mark my answer'**
  String get descriptiveSubmit;

  /// No description provided for @descriptiveMarks.
  ///
  /// In en, this message translates to:
  /// **'{marks} of {possible} marks'**
  String descriptiveMarks(String marks, String possible);

  /// No description provided for @descriptiveRange.
  ///
  /// In en, this message translates to:
  /// **'The markings differed, from {low} to {high}. This is the middle one.'**
  String descriptiveRange(String low, String high);

  /// No description provided for @descriptiveWordCount.
  ///
  /// In en, this message translates to:
  /// **'Your answer: {words} words'**
  String descriptiveWordCount(int words);

  /// No description provided for @descriptiveByPoint.
  ///
  /// In en, this message translates to:
  /// **'Marks by point'**
  String get descriptiveByPoint;

  /// No description provided for @descriptiveMissing.
  ///
  /// In en, this message translates to:
  /// **'What was missing'**
  String get descriptiveMissing;

  /// No description provided for @descriptiveStructure.
  ///
  /// In en, this message translates to:
  /// **'Structure: {text}'**
  String descriptiveStructure(String text);

  /// No description provided for @descriptiveRelevance.
  ///
  /// In en, this message translates to:
  /// **'Relevance: {text}'**
  String descriptiveRelevance(String text);

  /// No description provided for @descriptiveLength.
  ///
  /// In en, this message translates to:
  /// **'Length: {text}'**
  String descriptiveLength(String text);

  /// No description provided for @descriptiveModelAnswer.
  ///
  /// In en, this message translates to:
  /// **'Model answer (AI-generated)'**
  String get descriptiveModelAnswer;

  /// No description provided for @descriptiveTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get descriptiveTryAgain;

  /// No description provided for @descriptivePlusMessage.
  ///
  /// In en, this message translates to:
  /// **'Written answers are part of PrepLoop Plus.'**
  String get descriptivePlusMessage;

  /// No description provided for @descriptiveLevelDefine.
  ///
  /// In en, this message translates to:
  /// **'Define or list'**
  String get descriptiveLevelDefine;

  /// No description provided for @descriptiveLevelShort.
  ///
  /// In en, this message translates to:
  /// **'Short explanation'**
  String get descriptiveLevelShort;

  /// No description provided for @descriptiveLevelFull.
  ///
  /// In en, this message translates to:
  /// **'Full explanation'**
  String get descriptiveLevelFull;

  /// No description provided for @descriptiveLevelAnalyse.
  ///
  /// In en, this message translates to:
  /// **'Analyse or compare'**
  String get descriptiveLevelAnalyse;

  /// No description provided for @descriptiveLevelCase.
  ///
  /// In en, this message translates to:
  /// **'Case study or critical evaluation'**
  String get descriptiveLevelCase;

  /// No description provided for @descriptiveUsePapers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Use 1 question from my papers} other{Use questions from my papers ({count})}}'**
  String descriptiveUsePapers(int count);

  /// No description provided for @descriptiveFromPaper.
  ///
  /// In en, this message translates to:
  /// **'From your paper: {paper}'**
  String descriptiveFromPaper(String paper);

  /// No description provided for @descriptiveLevelPaper.
  ///
  /// In en, this message translates to:
  /// **'From your paper'**
  String get descriptiveLevelPaper;

  /// No description provided for @descriptiveAnswerFromPaper.
  ///
  /// In en, this message translates to:
  /// **'Answer printed in your paper'**
  String get descriptiveAnswerFromPaper;

  /// No description provided for @descriptiveRubricNote.
  ///
  /// In en, this message translates to:
  /// **'Marking points drafted by AI, not the exam\'s official scheme.'**
  String get descriptiveRubricNote;

  /// No description provided for @progressCombinedTitle.
  ///
  /// In en, this message translates to:
  /// **'Across your exams'**
  String get progressCombinedTitle;

  /// No description provided for @progressCombinedExam.
  ///
  /// In en, this message translates to:
  /// **'{exam}: {correct} of {answered}'**
  String progressCombinedExam(String exam, int correct, int answered);

  /// No description provided for @progressCombinedTotal.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {answered}'**
  String progressCombinedTotal(int correct, int answered);

  /// No description provided for @formatInteger.
  ///
  /// In en, this message translates to:
  /// **'Whole number'**
  String get formatInteger;

  /// No description provided for @formatWholeNumber.
  ///
  /// In en, this message translates to:
  /// **'The whole number'**
  String get formatWholeNumber;

  /// No description provided for @formatDecimals.
  ///
  /// In en, this message translates to:
  /// **'Decimal places'**
  String get formatDecimals;

  /// No description provided for @formatDecimalsHint.
  ///
  /// In en, this message translates to:
  /// **'Only if the paper states it. Answers count if right when truncated or rounded to this many places.'**
  String get formatDecimalsHint;

  /// No description provided for @answerKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Official answer key'**
  String get answerKeyTitle;

  /// No description provided for @answerKeyNoStage.
  ///
  /// In en, this message translates to:
  /// **'No official key'**
  String get answerKeyNoStage;

  /// No description provided for @answerKeyProvisional.
  ///
  /// In en, this message translates to:
  /// **'Provisional key'**
  String get answerKeyProvisional;

  /// No description provided for @answerKeyFinal.
  ///
  /// In en, this message translates to:
  /// **'Final key'**
  String get answerKeyFinal;

  /// No description provided for @answerKeyOne.
  ///
  /// In en, this message translates to:
  /// **'One answer'**
  String get answerKeyOne;

  /// No description provided for @answerKeySeveral.
  ///
  /// In en, this message translates to:
  /// **'Several answers accepted'**
  String get answerKeySeveral;

  /// No description provided for @answerKeyDropped.
  ///
  /// In en, this message translates to:
  /// **'Dropped: marks to everyone'**
  String get answerKeyDropped;

  /// No description provided for @answerKeyChooseOption.
  ///
  /// In en, this message translates to:
  /// **'Choose the answer'**
  String get answerKeyChooseOption;

  /// No description provided for @answerKeyPickTwo.
  ///
  /// In en, this message translates to:
  /// **'Choose at least two accepted answers.'**
  String get answerKeyPickTwo;

  /// No description provided for @answerKeyFinalNote.
  ///
  /// In en, this message translates to:
  /// **'A final key marks every attempt at this question again.'**
  String get answerKeyFinalNote;

  /// No description provided for @answerKeySave.
  ///
  /// In en, this message translates to:
  /// **'Save the key'**
  String get answerKeySave;

  /// No description provided for @answerKeyRemarked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Saved. 1 attempt marked again.} other{Saved. {count} attempts marked again.}}'**
  String answerKeyRemarked(int count);

  /// No description provided for @sessionKeyDropped.
  ///
  /// In en, this message translates to:
  /// **'Dropped in the official key: everyone gets the marks.'**
  String get sessionKeyDropped;

  /// No description provided for @sessionKeySeveral.
  ///
  /// In en, this message translates to:
  /// **'The official key accepts more than one answer: {answers}.'**
  String sessionKeySeveral(String answers);

  /// No description provided for @sessionKeyChanged.
  ///
  /// In en, this message translates to:
  /// **'This answer changed in the final key.'**
  String get sessionKeyChanged;

  /// No description provided for @resultRemarked.
  ///
  /// In en, this message translates to:
  /// **'Marked again with the final answer key.'**
  String get resultRemarked;

  /// No description provided for @ladderCleared.
  ///
  /// In en, this message translates to:
  /// **'Cleared'**
  String get ladderCleared;

  /// No description provided for @ladderMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get ladderMissed;

  /// No description provided for @ladderByModel.
  ///
  /// In en, this message translates to:
  /// **'By question type'**
  String get ladderByModel;

  /// No description provided for @ladderModelScore.
  ///
  /// In en, this message translates to:
  /// **'{name}: {right} of {all}'**
  String ladderModelScore(String name, int right, int all);

  /// No description provided for @ladderMore.
  ///
  /// In en, this message translates to:
  /// **'Test me more'**
  String get ladderMore;

  /// No description provided for @ladderAnother.
  ///
  /// In en, this message translates to:
  /// **'Try another topic'**
  String get ladderAnother;

  /// No description provided for @ladderPlusMessage.
  ///
  /// In en, this message translates to:
  /// **'Challenge Ladder is part of PrepLoop Plus.'**
  String get ladderPlusMessage;

  /// No description provided for @ladderAiOff.
  ///
  /// In en, this message translates to:
  /// **'AI isn\'t available right now, so a ladder can\'t be built.'**
  String get ladderAiOff;

  /// No description provided for @ladderNoConnection.
  ///
  /// In en, this message translates to:
  /// **'You seem to be offline, or the AI service can\'t be reached.'**
  String get ladderNoConnection;

  /// No description provided for @ladderPractiseReal.
  ///
  /// In en, this message translates to:
  /// **'Practise real questions from your papers'**
  String get ladderPractiseReal;

  /// No description provided for @onboardingPreparingTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you preparing for?'**
  String get onboardingPreparingTitle;

  /// No description provided for @onboardingPreparingHint.
  ///
  /// In en, this message translates to:
  /// **'Choose one or more, or create your own.'**
  String get onboardingPreparingHint;

  /// No description provided for @onboardingCustomExam.
  ///
  /// In en, this message translates to:
  /// **'Custom exam'**
  String get onboardingCustomExam;

  /// No description provided for @examBuilderTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom exam'**
  String get examBuilderTitle;

  /// No description provided for @examBuilderIntro.
  ///
  /// In en, this message translates to:
  /// **'Only the name is needed. Add the rest from your exam\'s official notice. What you enter stays yours and is never shown as official.'**
  String get examBuilderIntro;

  /// No description provided for @examBuilderBody.
  ///
  /// In en, this message translates to:
  /// **'Conducting body (optional)'**
  String get examBuilderBody;

  /// No description provided for @examBuilderKind.
  ///
  /// In en, this message translates to:
  /// **'Question style'**
  String get examBuilderKind;

  /// No description provided for @examKindMcq.
  ///
  /// In en, this message translates to:
  /// **'Multiple choice'**
  String get examKindMcq;

  /// No description provided for @examKindDescriptive.
  ///
  /// In en, this message translates to:
  /// **'Written answers'**
  String get examKindDescriptive;

  /// No description provided for @examKindMixed.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get examKindMixed;

  /// No description provided for @examBuilderOptions.
  ///
  /// In en, this message translates to:
  /// **'Options per question'**
  String get examBuilderOptions;

  /// No description provided for @examBuilderOptionsVary.
  ///
  /// In en, this message translates to:
  /// **'Varies'**
  String get examBuilderOptionsVary;

  /// No description provided for @examBuilderLanguages.
  ///
  /// In en, this message translates to:
  /// **'Languages of the paper'**
  String get examBuilderLanguages;

  /// No description provided for @examBuilderDates.
  ///
  /// In en, this message translates to:
  /// **'Exam dates'**
  String get examBuilderDates;

  /// No description provided for @examBuilderAddDate.
  ///
  /// In en, this message translates to:
  /// **'Add a date'**
  String get examBuilderAddDate;

  /// No description provided for @examBuilderStages.
  ///
  /// In en, this message translates to:
  /// **'Stages'**
  String get examBuilderStages;

  /// No description provided for @examBuilderStagesHint.
  ///
  /// In en, this message translates to:
  /// **'For example, a preliminary and a main paper.'**
  String get examBuilderStagesHint;

  /// No description provided for @examBuilderAddStage.
  ///
  /// In en, this message translates to:
  /// **'Add a stage'**
  String get examBuilderAddStage;

  /// No description provided for @examBuilderStageName.
  ///
  /// In en, this message translates to:
  /// **'Stage name'**
  String get examBuilderStageName;

  /// No description provided for @examBuilderMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get examBuilderMinutes;

  /// No description provided for @examBuilderMinutesOptional.
  ///
  /// In en, this message translates to:
  /// **'Minutes (optional)'**
  String get examBuilderMinutesOptional;

  /// No description provided for @examBuilderMarksCorrect.
  ///
  /// In en, this message translates to:
  /// **'Marks for a correct answer'**
  String get examBuilderMarksCorrect;

  /// No description provided for @examBuilderMarksWrong.
  ///
  /// In en, this message translates to:
  /// **'Marks off for a wrong answer'**
  String get examBuilderMarksWrong;

  /// No description provided for @examBuilderSections.
  ///
  /// In en, this message translates to:
  /// **'Sections'**
  String get examBuilderSections;

  /// No description provided for @examBuilderSectionName.
  ///
  /// In en, this message translates to:
  /// **'Section name'**
  String get examBuilderSectionName;

  /// No description provided for @examBuilderQuestions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get examBuilderQuestions;

  /// No description provided for @examBuilderCutoff.
  ///
  /// In en, this message translates to:
  /// **'Cutoff (optional)'**
  String get examBuilderCutoff;

  /// No description provided for @examBuilderAddSection.
  ///
  /// In en, this message translates to:
  /// **'Add a section'**
  String get examBuilderAddSection;

  /// No description provided for @examBuilderNeeded.
  ///
  /// In en, this message translates to:
  /// **'Needed'**
  String get examBuilderNeeded;

  /// No description provided for @examBuilderNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a number'**
  String get examBuilderNumber;

  /// No description provided for @examBuilderSave.
  ///
  /// In en, this message translates to:
  /// **'Create exam'**
  String get examBuilderSave;

  /// No description provided for @notRepeatedDropped.
  ///
  /// In en, this message translates to:
  /// **'Dropped from the current syllabus'**
  String get notRepeatedDropped;

  /// No description provided for @syllabusTreeTitle.
  ///
  /// In en, this message translates to:
  /// **'{exam} syllabus'**
  String syllabusTreeTitle(String exam);

  /// No description provided for @syllabusTreeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Syllabus tree'**
  String get syllabusTreeTooltip;

  /// No description provided for @syllabusFromYear.
  ///
  /// In en, this message translates to:
  /// **'from {year}'**
  String syllabusFromYear(String year);

  /// No description provided for @syllabusInForce.
  ///
  /// In en, this message translates to:
  /// **'In force'**
  String get syllabusInForce;

  /// No description provided for @syllabusYours.
  ///
  /// In en, this message translates to:
  /// **'Yours'**
  String get syllabusYours;

  /// No description provided for @syllabusBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Built-in'**
  String get syllabusBuiltIn;

  /// No description provided for @syllabusEmpty.
  ///
  /// In en, this message translates to:
  /// **'This exam has no syllabus yet. Build one by hand, or add topics from a PDF on the topics screen.'**
  String get syllabusEmpty;

  /// No description provided for @syllabusNoConnection.
  ///
  /// In en, this message translates to:
  /// **'The syllabus can\'t be loaded right now.'**
  String get syllabusNoConnection;

  /// No description provided for @syllabusBuild.
  ///
  /// In en, this message translates to:
  /// **'Build a syllabus'**
  String get syllabusBuild;

  /// No description provided for @syllabusBuildName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get syllabusBuildName;

  /// No description provided for @syllabusBuildYear.
  ///
  /// In en, this message translates to:
  /// **'Effective year (optional)'**
  String get syllabusBuildYear;

  /// No description provided for @syllabusBuildOutline.
  ///
  /// In en, this message translates to:
  /// **'Outline'**
  String get syllabusBuildOutline;

  /// No description provided for @syllabusBuildHint.
  ///
  /// In en, this message translates to:
  /// **'One item per line. Start a line with two more spaces to put it under the one above.'**
  String get syllabusBuildHint;

  /// No description provided for @syllabusDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this syllabus'**
  String get syllabusDelete;

  /// No description provided for @syllabusAcrossExams.
  ///
  /// In en, this message translates to:
  /// **'Same topics across your exams'**
  String get syllabusAcrossExams;

  /// No description provided for @syllabusAcrossAll.
  ///
  /// In en, this message translates to:
  /// **'All exams: {correct} of {answered} correct'**
  String syllabusAcrossAll(int correct, int answered);

  /// No description provided for @syllabusAcrossCount.
  ///
  /// In en, this message translates to:
  /// **'{correct} of {answered} correct'**
  String syllabusAcrossCount(int correct, int answered);

  /// No description provided for @sessionChooseAllThatApply.
  ///
  /// In en, this message translates to:
  /// **'Choose every correct option.'**
  String get sessionChooseAllThatApply;

  /// No description provided for @sessionMatchChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get sessionMatchChoose;

  /// No description provided for @sessionOrderHelp.
  ///
  /// In en, this message translates to:
  /// **'Put these in the right order.'**
  String get sessionOrderHelp;

  /// No description provided for @sessionOrderUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get sessionOrderUp;

  /// No description provided for @sessionOrderDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get sessionOrderDown;

  /// No description provided for @resultYourFullAnswer.
  ///
  /// In en, this message translates to:
  /// **'You answered'**
  String get resultYourFullAnswer;

  /// No description provided for @formatTitle.
  ///
  /// In en, this message translates to:
  /// **'Question format'**
  String get formatTitle;

  /// No description provided for @formatSingleCorrect.
  ///
  /// In en, this message translates to:
  /// **'One correct option'**
  String get formatSingleCorrect;

  /// No description provided for @formatAssertionReason.
  ///
  /// In en, this message translates to:
  /// **'Assertion and reason'**
  String get formatAssertionReason;

  /// No description provided for @formatStatement.
  ///
  /// In en, this message translates to:
  /// **'Statement based'**
  String get formatStatement;

  /// No description provided for @formatTrueFalse.
  ///
  /// In en, this message translates to:
  /// **'True or false'**
  String get formatTrueFalse;

  /// No description provided for @formatMultipleCorrect.
  ///
  /// In en, this message translates to:
  /// **'Several correct options'**
  String get formatMultipleCorrect;

  /// No description provided for @formatNumeric.
  ///
  /// In en, this message translates to:
  /// **'Numerical answer'**
  String get formatNumeric;

  /// No description provided for @formatFillBlank.
  ///
  /// In en, this message translates to:
  /// **'Fill in the blank'**
  String get formatFillBlank;

  /// No description provided for @formatMatch.
  ///
  /// In en, this message translates to:
  /// **'Match the following'**
  String get formatMatch;

  /// No description provided for @formatOrdering.
  ///
  /// In en, this message translates to:
  /// **'Put in order'**
  String get formatOrdering;

  /// No description provided for @formatNumericHint.
  ///
  /// In en, this message translates to:
  /// **'Give a value, with a tolerance if the paper allows one, or a range.'**
  String get formatNumericHint;

  /// No description provided for @formatValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get formatValue;

  /// No description provided for @formatTolerance.
  ///
  /// In en, this message translates to:
  /// **'Tolerance'**
  String get formatTolerance;

  /// No description provided for @formatRangeFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get formatRangeFrom;

  /// No description provided for @formatRangeTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get formatRangeTo;

  /// No description provided for @formatAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted answers'**
  String get formatAccepted;

  /// No description provided for @formatOnePerLine.
  ///
  /// In en, this message translates to:
  /// **'One per line.'**
  String get formatOnePerLine;

  /// No description provided for @formatPairs.
  ///
  /// In en, this message translates to:
  /// **'Pairs'**
  String get formatPairs;

  /// No description provided for @formatPairsHint.
  ///
  /// In en, this message translates to:
  /// **'One pair per line, written as: left = right'**
  String get formatPairsHint;

  /// No description provided for @formatOrderItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get formatOrderItems;

  /// No description provided for @formatOrderHint.
  ///
  /// In en, this message translates to:
  /// **'One per line, in the correct order.'**
  String get formatOrderHint;

  /// No description provided for @formatMarks.
  ///
  /// In en, this message translates to:
  /// **'Marks'**
  String get formatMarks;

  /// No description provided for @formatWordLimit.
  ///
  /// In en, this message translates to:
  /// **'Word limit'**
  String get formatWordLimit;

  /// No description provided for @formatChoiceGroup.
  ///
  /// In en, this message translates to:
  /// **'Choice group'**
  String get formatChoiceGroup;

  /// No description provided for @formatIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Fill in the answer first.'**
  String get formatIncomplete;

  /// No description provided for @formatSave.
  ///
  /// In en, this message translates to:
  /// **'Save format'**
  String get formatSave;

  /// No description provided for @paperDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Paper details and answer key'**
  String get paperDetailsTitle;

  /// No description provided for @paperDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Stage, session, set, or a separate key'**
  String get paperDetailsHint;

  /// No description provided for @paperStage.
  ///
  /// In en, this message translates to:
  /// **'Stage'**
  String get paperStage;

  /// No description provided for @paperSession.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get paperSession;

  /// No description provided for @paperSetCode.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get paperSetCode;

  /// No description provided for @paperOtherSetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Could be the same paper'**
  String get paperOtherSetsTitle;

  /// No description provided for @paperOtherSetsNote.
  ///
  /// In en, this message translates to:
  /// **'These hold the same questions. If one is another set of this paper, mark it so it counts once. Nothing changes until you do.'**
  String get paperOtherSetsNote;

  /// No description provided for @paperOtherSetsShare.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of the questions match'**
  String paperOtherSetsShare(int percent);

  /// No description provided for @paperMarkAsSet.
  ///
  /// In en, this message translates to:
  /// **'Same paper'**
  String get paperMarkAsSet;

  /// No description provided for @paperMarkedAsSet.
  ///
  /// In en, this message translates to:
  /// **'Marked as the same paper'**
  String get paperMarkedAsSet;

  /// No description provided for @paperKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Separate answer key'**
  String get paperKeyTitle;

  /// No description provided for @paperKeyNote.
  ///
  /// In en, this message translates to:
  /// **'This only fills in missing answers. An answer already set stays as it is.'**
  String get paperKeyNote;

  /// No description provided for @paperKeyPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste the key'**
  String get paperKeyPaste;

  /// No description provided for @paperKeyApply.
  ///
  /// In en, this message translates to:
  /// **'Apply key'**
  String get paperKeyApply;

  /// No description provided for @paperKeyPdf.
  ///
  /// In en, this message translates to:
  /// **'Choose a PDF'**
  String get paperKeyPdf;

  /// No description provided for @paperKeyApplied.
  ///
  /// In en, this message translates to:
  /// **'{count} answers filled in'**
  String paperKeyApplied(int count);

  /// No description provided for @paperKeyAgreed.
  ///
  /// In en, this message translates to:
  /// **'{count} already matched'**
  String paperKeyAgreed(int count);

  /// No description provided for @paperKeyConflicts.
  ///
  /// In en, this message translates to:
  /// **'{count} differ from the answer already set: flagged, not changed'**
  String paperKeyConflicts(int count);

  /// No description provided for @paperKeyUnmatched.
  ///
  /// In en, this message translates to:
  /// **'No such question: {numbers}'**
  String paperKeyUnmatched(String numbers);

  /// No description provided for @paperKeyAmbiguous.
  ///
  /// In en, this message translates to:
  /// **'Question numbers repeat in this paper, so the key can\'t be matched. Set these answers in review.'**
  String get paperKeyAmbiguous;

  /// No description provided for @paperKeyWithoutAnswer.
  ///
  /// In en, this message translates to:
  /// **'{count} questions still have no answer'**
  String paperKeyWithoutAnswer(int count);

  /// No description provided for @paperSolvePracticeOnly.
  ///
  /// In en, this message translates to:
  /// **'This kind of question is answered in practice, not here.'**
  String get paperSolvePracticeOnly;

  /// No description provided for @repeatsNameTitle.
  ///
  /// In en, this message translates to:
  /// **'These look alike. Name this type?'**
  String get repeatsNameTitle;

  /// No description provided for @repeatsNameNote.
  ///
  /// In en, this message translates to:
  /// **'Worded alike in {papers} papers under {topic}, with no model yet.'**
  String repeatsNameNote(int papers, String topic);

  /// No description provided for @repeatsNameAction.
  ///
  /// In en, this message translates to:
  /// **'Name it'**
  String get repeatsNameAction;

  /// No description provided for @repeatsByMarks.
  ///
  /// In en, this message translates to:
  /// **'Rank by marks'**
  String get repeatsByMarks;

  /// No description provided for @repeatsMarks.
  ///
  /// In en, this message translates to:
  /// **'{marks} marks'**
  String repeatsMarks(String marks);

  /// No description provided for @repeatsInSessions.
  ///
  /// In en, this message translates to:
  /// **'In {sessions} of {total} sessions · {questions} questions'**
  String repeatsInSessions(int sessions, int total, int questions);

  /// No description provided for @repeatsSessionsNote.
  ///
  /// In en, this message translates to:
  /// **'This exam is counted by session: papers of the same sitting count once.'**
  String get repeatsSessionsNote;

  /// No description provided for @modelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Models in {topic}'**
  String modelsTitle(String topic);

  /// No description provided for @modelsManage.
  ///
  /// In en, this message translates to:
  /// **'Manage models'**
  String get modelsManage;

  /// No description provided for @modelsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a model'**
  String get modelsAdd;

  /// No description provided for @modelsName.
  ///
  /// In en, this message translates to:
  /// **'Model name'**
  String get modelsName;

  /// No description provided for @modelsRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get modelsRename;

  /// No description provided for @modelsMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get modelsMerge;

  /// No description provided for @modelsMergeInto.
  ///
  /// In en, this message translates to:
  /// **'Merge {name} into'**
  String modelsMergeInto(String name);

  /// No description provided for @modelsActions.
  ///
  /// In en, this message translates to:
  /// **'Model actions'**
  String get modelsActions;

  /// No description provided for @modelsEmpty.
  ///
  /// In en, this message translates to:
  /// **'This topic has no models yet.'**
  String get modelsEmpty;

  /// No description provided for @modelsDefaultsNote.
  ///
  /// In en, this message translates to:
  /// **'For written answers, add the usual answer formats: define, short note, compare and others.'**
  String get modelsDefaultsNote;

  /// No description provided for @modelsAddDefaults.
  ///
  /// In en, this message translates to:
  /// **'Add answer formats'**
  String get modelsAddDefaults;

  /// No description provided for @sessionOriginalLanguage.
  ///
  /// In en, this message translates to:
  /// **'As printed'**
  String get sessionOriginalLanguage;

  /// No description provided for @resultCutoffCleared.
  ///
  /// In en, this message translates to:
  /// **'Cutoff {cutoff}: reached'**
  String resultCutoffCleared(String cutoff);

  /// No description provided for @resultCutoffMissed.
  ///
  /// In en, this message translates to:
  /// **'Cutoff {cutoff}: not reached'**
  String resultCutoffMissed(String cutoff);

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Question library'**
  String get libraryTitle;

  /// No description provided for @libraryHubMessage.
  ///
  /// In en, this message translates to:
  /// **'Questions reviewed by PrepLoop. Search them or save a chapter for offline practice.'**
  String get libraryHubMessage;

  /// No description provided for @libraryOpen.
  ///
  /// In en, this message translates to:
  /// **'Open the library'**
  String get libraryOpen;

  /// No description provided for @librarySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search the library'**
  String get librarySearchHint;

  /// No description provided for @libraryFilterChapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get libraryFilterChapter;

  /// No description provided for @libraryFilterTopic.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get libraryFilterTopic;

  /// No description provided for @libraryFilterModel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get libraryFilterModel;

  /// No description provided for @libraryFilterFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get libraryFilterFormat;

  /// No description provided for @libraryFilterYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get libraryFilterYear;

  /// No description provided for @libraryFilterLevel.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get libraryFilterLevel;

  /// No description provided for @libraryLevelEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get libraryLevelEasy;

  /// No description provided for @libraryLevelMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get libraryLevelMedium;

  /// No description provided for @libraryLevelHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get libraryLevelHard;

  /// No description provided for @libraryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No library questions match this yet.'**
  String get libraryEmpty;

  /// No description provided for @libraryFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the library. Check your connection and try again.'**
  String get libraryFailed;

  /// No description provided for @libraryPictured.
  ///
  /// In en, this message translates to:
  /// **'Printed as a picture. Open it to see the question.'**
  String get libraryPictured;

  /// No description provided for @libraryOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapters for offline practice'**
  String get libraryOfflineTitle;

  /// No description provided for @libraryNoPacks.
  ///
  /// In en, this message translates to:
  /// **'No chapters to save for this exam yet.'**
  String get libraryNoPacks;

  /// No description provided for @libraryPackCount.
  ///
  /// In en, this message translates to:
  /// **'{count} questions'**
  String libraryPackCount(int count);

  /// No description provided for @librarySave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get librarySave;

  /// No description provided for @libraryUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get libraryUpdate;

  /// No description provided for @librarySaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get librarySaved;

  /// No description provided for @librarySourceOfficial.
  ///
  /// In en, this message translates to:
  /// **'Previous year paper'**
  String get librarySourceOfficial;

  /// No description provided for @librarySourceExpert.
  ///
  /// In en, this message translates to:
  /// **'Written for PrepLoop'**
  String get librarySourceExpert;

  /// No description provided for @librarySourceAi.
  ///
  /// In en, this message translates to:
  /// **'AI-written, checked by reviewers'**
  String get librarySourceAi;

  /// No description provided for @sessionPercentRight.
  ///
  /// In en, this message translates to:
  /// **'{percent}% got this right'**
  String sessionPercentRight(int percent);

  /// No description provided for @chaptersTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapters by shift'**
  String get chaptersTitle;

  /// No description provided for @chaptersOpen.
  ///
  /// In en, this message translates to:
  /// **'See chapters by shift'**
  String get chaptersOpen;

  /// No description provided for @chaptersBasis.
  ///
  /// In en, this message translates to:
  /// **'{shifts} shifts counted · {questions} reviewed questions'**
  String chaptersBasis(int shifts, int questions);

  /// No description provided for @chaptersNote.
  ///
  /// In en, this message translates to:
  /// **'Counted from reviewed questions in these papers. Not a prediction.'**
  String get chaptersNote;

  /// No description provided for @chaptersSmallSample.
  ///
  /// In en, this message translates to:
  /// **'Only {shifts} shifts counted: a small sample.'**
  String chaptersSmallSample(int shifts);

  /// No description provided for @chaptersUnreviewed.
  ///
  /// In en, this message translates to:
  /// **'{count} questions not reviewed yet are left out.'**
  String chaptersUnreviewed(int count);

  /// No description provided for @chaptersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reviewed questions to count yet.'**
  String get chaptersEmpty;

  /// No description provided for @chaptersFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the chapters. Check your connection and try again.'**
  String get chaptersFailed;

  /// No description provided for @chaptersAppeared.
  ///
  /// In en, this message translates to:
  /// **'Appeared in {shifts} of {total} shifts'**
  String chaptersAppeared(int shifts, int total);

  /// No description provided for @chaptersYear.
  ///
  /// In en, this message translates to:
  /// **'{year}: {percent}% of questions · {shifts} of {total} shifts'**
  String chaptersYear(String year, int percent, int shifts, int total);

  /// No description provided for @chaptersSession.
  ///
  /// In en, this message translates to:
  /// **'{session}: {shifts} of {total} shifts'**
  String chaptersSession(String session, int shifts, int total);

  /// No description provided for @chaptersSharedTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapters shared by your exams'**
  String get chaptersSharedTitle;

  /// No description provided for @chaptersSharedExam.
  ///
  /// In en, this message translates to:
  /// **'{exam}: {shifts} of {total} shifts'**
  String chaptersSharedExam(String exam, int shifts, int total);

  /// No description provided for @chaptersHintsTitle.
  ///
  /// In en, this message translates to:
  /// **'Same idea across shifts'**
  String get chaptersHintsTitle;

  /// No description provided for @chaptersHintsNote.
  ///
  /// In en, this message translates to:
  /// **'AI hint: not checked, and not part of any count here.'**
  String get chaptersHintsNote;

  /// No description provided for @chaptersHintShifts.
  ///
  /// In en, this message translates to:
  /// **'{topic} · {shifts} shifts'**
  String chaptersHintShifts(String topic, int shifts);

  /// No description provided for @chaptersHintQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question {number}'**
  String chaptersHintQuestion(int number);

  /// No description provided for @ladderFromLibrary.
  ///
  /// In en, this message translates to:
  /// **'From PrepLoop\'s question library'**
  String get ladderFromLibrary;

  /// No description provided for @ladderChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked: {solves} independent solves agreed'**
  String ladderChecked(int solves);

  /// No description provided for @ladderCheckedRecalculated.
  ///
  /// In en, this message translates to:
  /// **'Checked: {solves} independent solves agreed and the answer was recalculated'**
  String ladderCheckedRecalculated(int solves);

  /// No description provided for @cbtSaveAndNext.
  ///
  /// In en, this message translates to:
  /// **'Save & Next'**
  String get cbtSaveAndNext;

  /// No description provided for @cbtMarkAndNext.
  ///
  /// In en, this message translates to:
  /// **'Mark for Review & Next'**
  String get cbtMarkAndNext;

  /// No description provided for @cbtClear.
  ///
  /// In en, this message translates to:
  /// **'Clear Response'**
  String get cbtClear;

  /// No description provided for @cbtNotVisited.
  ///
  /// In en, this message translates to:
  /// **'Not visited'**
  String get cbtNotVisited;

  /// No description provided for @cbtNotAnswered.
  ///
  /// In en, this message translates to:
  /// **'Not answered'**
  String get cbtNotAnswered;

  /// No description provided for @cbtAnswered.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get cbtAnswered;

  /// No description provided for @cbtMarked.
  ///
  /// In en, this message translates to:
  /// **'Marked for review'**
  String get cbtMarked;

  /// No description provided for @cbtAnsweredMarked.
  ///
  /// In en, this message translates to:
  /// **'Answered and marked for review (will be evaluated)'**
  String get cbtAnsweredMarked;

  /// No description provided for @cbtNotSaved.
  ///
  /// In en, this message translates to:
  /// **'This answer couldn\'t be saved. Try again.'**
  String get cbtNotSaved;

  /// No description provided for @cbtQuestionStatus.
  ///
  /// In en, this message translates to:
  /// **'Question {number}, {status}'**
  String cbtQuestionStatus(int number, String status);

  /// No description provided for @mockSectional.
  ///
  /// In en, this message translates to:
  /// **'Practise one section'**
  String get mockSectional;

  /// No description provided for @mockSectionalMessage.
  ///
  /// In en, this message translates to:
  /// **'{section} only, on its share of the paper\'s time. This isn\'t how the exam is timed.'**
  String mockSectionalMessage(String section);

  /// No description provided for @analysisTitle.
  ///
  /// In en, this message translates to:
  /// **'How this test went'**
  String get analysisTitle;

  /// No description provided for @analysisHistory.
  ///
  /// In en, this message translates to:
  /// **'Your attempts at this paper'**
  String get analysisHistory;

  /// No description provided for @analysisThisTest.
  ///
  /// In en, this message translates to:
  /// **'this test'**
  String get analysisThisTest;

  /// No description provided for @analysisChapters.
  ///
  /// In en, this message translates to:
  /// **'By chapter'**
  String get analysisChapters;

  /// No description provided for @analysisCounts.
  ///
  /// In en, this message translates to:
  /// **'{correct} right, {wrong} wrong, {left} left'**
  String analysisCounts(int correct, int wrong, int left);

  /// No description provided for @analysisAccuracy.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of attempted'**
  String analysisAccuracy(int percent);

  /// No description provided for @analysisTimes.
  ///
  /// In en, this message translates to:
  /// **'Time and marks per question'**
  String get analysisTimes;

  /// No description provided for @analysisQuestion.
  ///
  /// In en, this message translates to:
  /// **'Question {number}'**
  String analysisQuestion(int number);

  /// No description provided for @analysisUnattempted.
  ///
  /// In en, this message translates to:
  /// **'Not attempted'**
  String get analysisUnattempted;

  /// No description provided for @analysisDropped.
  ///
  /// In en, this message translates to:
  /// **'Dropped'**
  String get analysisDropped;

  /// No description provided for @analysisPercentile.
  ///
  /// In en, this message translates to:
  /// **'Among {accounts} PrepLoop learners who took this paper, you scored higher than {percent}% of their first attempts. Not an exam rank.'**
  String analysisPercentile(int percent, int accounts);

  /// No description provided for @plusWebLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid on the website. It doesn\'t renew by itself.'**
  String get plusWebLabel;

  /// No description provided for @plusWebPrice.
  ///
  /// In en, this message translates to:
  /// **'{price} for {days} days'**
  String plusWebPrice(String price, int days);

  /// No description provided for @plusWebPay.
  ///
  /// In en, this message translates to:
  /// **'Pay with {provider}'**
  String plusWebPay(String provider);

  /// No description provided for @plusWebPayMore.
  ///
  /// In en, this message translates to:
  /// **'Add {days} days with {provider}'**
  String plusWebPayMore(int days, String provider);

  /// No description provided for @plusWebTerms.
  ///
  /// In en, this message translates to:
  /// **'One payment gives {days} days of Plus. Nothing renews or is charged again. If you already have Plus, the days are added after it ends. {provider} takes the payment; PrepLoop never sees your card or bank details.'**
  String plusWebTerms(int days, String provider);

  /// No description provided for @plusWebTestPayments.
  ///
  /// In en, this message translates to:
  /// **'Test payments: no real money is taken on this server.'**
  String get plusWebTestPayments;

  /// No description provided for @plusWebPayFailed.
  ///
  /// In en, this message translates to:
  /// **'The payment page could not be opened. Try again.'**
  String get plusWebPayFailed;

  /// No description provided for @webPayChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking your payment…'**
  String get webPayChecking;

  /// No description provided for @webPayPaid.
  ///
  /// In en, this message translates to:
  /// **'Thank you! PrepLoop Plus is on until {date}.'**
  String webPayPaid(String date);

  /// No description provided for @webPayPending.
  ///
  /// In en, this message translates to:
  /// **'Your payment is still being confirmed. Plus starts as soon as it is.'**
  String get webPayPending;

  /// No description provided for @webPayFailed.
  ///
  /// In en, this message translates to:
  /// **'The payment did not go through. If money left your account, your bank returns it.'**
  String get webPayFailed;

  /// No description provided for @webPayRefunded.
  ///
  /// In en, this message translates to:
  /// **'This payment was refunded, so it gives no Plus time.'**
  String get webPayRefunded;

  /// No description provided for @webPayNotFoundYet.
  ///
  /// In en, this message translates to:
  /// **'No completed payment for this order yet. If you paid, check again in a few minutes.'**
  String get webPayNotFoundYet;

  /// No description provided for @webPayNoOrder.
  ///
  /// In en, this message translates to:
  /// **'No payment to check. Start again from PrepLoop Plus.'**
  String get webPayNoOrder;

  /// No description provided for @webPayTestPayment.
  ///
  /// In en, this message translates to:
  /// **'Test payment: no real money was taken.'**
  String get webPayTestPayment;

  /// No description provided for @webPayCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'PrepLoop could not reach the server just now; still trying.'**
  String get webPayCheckFailed;

  /// No description provided for @webPayCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get webPayCheckAgain;

  /// No description provided for @webPayBackToPlus.
  ///
  /// In en, this message translates to:
  /// **'Back to PrepLoop Plus'**
  String get webPayBackToPlus;

  /// No description provided for @ladderFreeToday.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Free today: 1 ladder without PrepLoop Plus (one round of 5 questions).} other{Free today: {count} ladders without PrepLoop Plus (one round of 5 questions each).}}'**
  String ladderFreeToday(int count);

  /// No description provided for @ladderFreeUsed.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used today\'s free ladder. The next one is free from {time}. With PrepLoop Plus you can climb any time.'**
  String ladderFreeUsed(String time);

  /// No description provided for @ladderMorePlus.
  ///
  /// In en, this message translates to:
  /// **'More rounds are part of PrepLoop Plus.'**
  String get ladderMorePlus;

  /// No description provided for @samplePapersTry.
  ///
  /// In en, this message translates to:
  /// **'Try sample papers'**
  String get samplePapersTry;

  /// No description provided for @samplePapersExplained.
  ///
  /// In en, this message translates to:
  /// **'Two practice papers made up by PrepLoop, so you can try solving, reviewing and repeated models before you import your own. They are not real exam papers.'**
  String get samplePapersExplained;

  /// No description provided for @samplePapersAdded.
  ///
  /// In en, this message translates to:
  /// **'Sample papers added. They are being read now.'**
  String get samplePapersAdded;

  /// No description provided for @samplePapersFailed.
  ///
  /// In en, this message translates to:
  /// **'Sample papers could not be added. Try again.'**
  String get samplePapersFailed;

  /// No description provided for @samplePaperLabel.
  ///
  /// In en, this message translates to:
  /// **'Sample · made up by PrepLoop, not a real exam paper'**
  String get samplePaperLabel;

  /// No description provided for @paperSourcesButton.
  ///
  /// In en, this message translates to:
  /// **'Get papers'**
  String get paperSourcesButton;

  /// No description provided for @paperSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Official places to get papers'**
  String get paperSourcesTitle;

  /// No description provided for @paperSourcesHint.
  ///
  /// In en, this message translates to:
  /// **'These pages open in your browser. Download a paper there, then import it here with Import PDF.'**
  String get paperSourcesHint;

  /// No description provided for @paperSourcesChecked.
  ///
  /// In en, this message translates to:
  /// **'{publisher} · checked {date}'**
  String paperSourcesChecked(String publisher, String date);

  /// No description provided for @paperSourcesOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'The page could not be opened.'**
  String get paperSourcesOpenFailed;

  /// No description provided for @revisionAddWrong.
  ///
  /// In en, this message translates to:
  /// **'Add questions I get wrong'**
  String get revisionAddWrong;

  /// No description provided for @revisionAddWrongHint.
  ///
  /// In en, this message translates to:
  /// **'After practice and mock tests, verified paper questions you answered wrong become revision cards (each question once).'**
  String get revisionAddWrongHint;

  /// No description provided for @solveAddWrong.
  ///
  /// In en, this message translates to:
  /// **'Add wrong answers to revision'**
  String get solveAddWrong;

  /// No description provided for @mistakeAsk.
  ///
  /// In en, this message translates to:
  /// **'Why did it go wrong? (optional)'**
  String get mistakeAsk;

  /// No description provided for @mistakeDidntKnow.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t know'**
  String get mistakeDidntKnow;

  /// No description provided for @mistakeCalculation.
  ///
  /// In en, this message translates to:
  /// **'Calculation slip'**
  String get mistakeCalculation;

  /// No description provided for @mistakeMisread.
  ///
  /// In en, this message translates to:
  /// **'Misread'**
  String get mistakeMisread;

  /// No description provided for @mistakeTime.
  ///
  /// In en, this message translates to:
  /// **'Ran out of time'**
  String get mistakeTime;

  /// No description provided for @mistakeGuessed.
  ///
  /// In en, this message translates to:
  /// **'Guessed'**
  String get mistakeGuessed;

  /// No description provided for @mistakeTipDidntKnow.
  ///
  /// In en, this message translates to:
  /// **'Learn it before practising it: read your notes or a concept card on the topic, then try a few easy questions on it.'**
  String get mistakeTipDidntKnow;

  /// No description provided for @mistakeTipCalculation.
  ///
  /// In en, this message translates to:
  /// **'Write each step down, keep units and signs in view, and check the last line before choosing an option.'**
  String get mistakeTipCalculation;

  /// No description provided for @mistakeTipMisread.
  ///
  /// In en, this message translates to:
  /// **'Read the last line of the question twice, and watch for words like NOT, EXCEPT and \"which of the following\".'**
  String get mistakeTipMisread;

  /// No description provided for @mistakeTipTime.
  ///
  /// In en, this message translates to:
  /// **'In a timed test, leave a question that takes too long and come back to it. Practise the slow question types against the clock.'**
  String get mistakeTipTime;

  /// No description provided for @mistakeTipGuessed.
  ///
  /// In en, this message translates to:
  /// **'Rule out the options you know are wrong before guessing, and put these questions on your revision list.'**
  String get mistakeTipGuessed;

  /// No description provided for @mistakeTopReason.
  ///
  /// In en, this message translates to:
  /// **'Most common reason this week: {reason} ({count, plural, =1{1 answer} other{{count} answers}})'**
  String mistakeTopReason(String reason, int count);

  /// No description provided for @mistakeTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Tip'**
  String get mistakeTipTitle;

  /// No description provided for @mistakeReasonsByTopic.
  ///
  /// In en, this message translates to:
  /// **'Why answers went wrong: {reasons}'**
  String mistakeReasonsByTopic(String reasons);

  /// No description provided for @speedTitle.
  ///
  /// In en, this message translates to:
  /// **'Speed by question type'**
  String get speedTitle;

  /// No description provided for @speedTargetFormat.
  ///
  /// In en, this message translates to:
  /// **'Target: {seconds} s a question, from the verified format ({format}).'**
  String speedTargetFormat(String seconds, String format);

  /// No description provided for @speedTargetOwn.
  ///
  /// In en, this message translates to:
  /// **'Your own target: {seconds} s a question (this exam has no verified format).'**
  String speedTargetOwn(String seconds);

  /// No description provided for @speedNoTarget.
  ///
  /// In en, this message translates to:
  /// **'This exam has no verified format, so there is no target time. You can set your own.'**
  String get speedNoTarget;

  /// No description provided for @speedSetOwn.
  ///
  /// In en, this message translates to:
  /// **'Set my target'**
  String get speedSetOwn;

  /// No description provided for @speedChangeOwn.
  ///
  /// In en, this message translates to:
  /// **'Change my target'**
  String get speedChangeOwn;

  /// No description provided for @speedOwnField.
  ///
  /// In en, this message translates to:
  /// **'Seconds per question'**
  String get speedOwnField;

  /// No description provided for @speedOwnInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from 5 to 600.'**
  String get speedOwnInvalid;

  /// No description provided for @speedTypeLine.
  ///
  /// In en, this message translates to:
  /// **'{accuracy} right of {answered}'**
  String speedTypeLine(String accuracy, int answered);

  /// No description provided for @speedSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s a question'**
  String speedSeconds(String seconds);

  /// No description provided for @speedSlow.
  ///
  /// In en, this message translates to:
  /// **'{count} right but slow'**
  String speedSlow(int count);

  /// No description provided for @speedDrill.
  ///
  /// In en, this message translates to:
  /// **'Timed drill'**
  String get speedDrill;

  /// No description provided for @speedRules.
  ///
  /// In en, this message translates to:
  /// **'Right but slow = a right answer that took more than {factor} times the target. Only answers with a recorded time count; questions without a question type are left out.'**
  String speedRules(String factor);

  /// No description provided for @speedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Practise questions that have a question type to see your speed here.'**
  String get speedEmpty;

  /// No description provided for @drillTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s left of {target} s'**
  String drillTimeLeft(int seconds, int target);

  /// No description provided for @drillOverTime.
  ///
  /// In en, this message translates to:
  /// **'Over the {target} s target'**
  String drillOverTime(int target);

  /// No description provided for @printedNote.
  ///
  /// In en, this message translates to:
  /// **'Shown as printed in the paper: its text didn\'t read correctly from the PDF.'**
  String get printedNote;

  /// No description provided for @printedShowText.
  ///
  /// In en, this message translates to:
  /// **'Show the text as read'**
  String get printedShowText;

  /// No description provided for @printedHideText.
  ///
  /// In en, this message translates to:
  /// **'Hide the text'**
  String get printedHideText;

  /// No description provided for @reviewEditText.
  ///
  /// In en, this message translates to:
  /// **'Edit the question text'**
  String get reviewEditText;

  /// No description provided for @resultWrongNotRevised.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 wrong answer was not added to revision: its question isn\'t reviewed yet, so its answer key may be wrong. Review it (Approve) in Imported papers, and it is added the next time you get it wrong.} other{{count} wrong answers were not added to revision: their questions aren\'t reviewed yet, so their answer keys may be wrong. Review them (Approve) in Imported papers, and they are added the next time you get them wrong.}}'**
  String resultWrongNotRevised(int count);

  /// No description provided for @compTitle.
  ///
  /// In en, this message translates to:
  /// **'Compensatory time'**
  String get compTitle;

  /// No description provided for @compSwitch.
  ///
  /// In en, this message translates to:
  /// **'Compensatory time applies to me'**
  String get compSwitch;

  /// No description provided for @compHint.
  ///
  /// In en, this message translates to:
  /// **'For candidates with disabilities who are entitled to it under the exam\'s notice. You declare it yourself: it is kept only on this device and never sent to PrepLoop except as extra minutes for a mock. Mocks add it only when the paper\'s verified notice states a rule.'**
  String get compHint;

  /// No description provided for @compMock.
  ///
  /// In en, this message translates to:
  /// **'+{minutes} min per hour compensatory time ({reference})'**
  String compMock(int minutes, String reference);

  /// No description provided for @compMockNone.
  ///
  /// In en, this message translates to:
  /// **'This paper\'s notice states no compensatory time, so none is added.'**
  String get compMockNone;

  /// No description provided for @compSession.
  ///
  /// In en, this message translates to:
  /// **'Includes {minutes} min compensatory time'**
  String compSession(int minutes);

  /// No description provided for @issuePossiblyMultipleCorrect.
  ///
  /// In en, this message translates to:
  /// **'May have more than one correct option: set its format and answers'**
  String get issuePossiblyMultipleCorrect;

  /// No description provided for @ladderNoTopics.
  ///
  /// In en, this message translates to:
  /// **'This exam has no topics yet. Add its topics (or its syllabus) first, then pick one here.'**
  String get ladderNoTopics;

  /// No description provided for @ladderNoTopicMatch.
  ///
  /// In en, this message translates to:
  /// **'No topic matches your search.'**
  String get ladderNoTopicMatch;

  /// No description provided for @ladderAddTopics.
  ///
  /// In en, this message translates to:
  /// **'Add topics'**
  String get ladderAddTopics;

  /// No description provided for @ladderChoiceTopics.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get ladderChoiceTopics;

  /// No description provided for @ladderChoicePapers.
  ///
  /// In en, this message translates to:
  /// **'My papers'**
  String get ladderChoicePapers;

  /// No description provided for @ladderChoiceAi.
  ///
  /// In en, this message translates to:
  /// **'AI only'**
  String get ladderChoiceAi;

  /// No description provided for @ladderAllPapers.
  ///
  /// In en, this message translates to:
  /// **'All my papers'**
  String get ladderAllPapers;

  /// No description provided for @ladderAllPapersHint.
  ///
  /// In en, this message translates to:
  /// **'5 questions picked at random from all of this exam\'s papers'**
  String get ladderAllPapersHint;

  /// No description provided for @ladderPaperCounts.
  ///
  /// In en, this message translates to:
  /// **'{questions, plural, =1{1 question} other{{questions} questions}} · {reviewed} reviewed'**
  String ladderPaperCounts(int questions, int reviewed);

  /// No description provided for @ladderNoPapers.
  ///
  /// In en, this message translates to:
  /// **'No imported paper of this exam has questions the ladder can read as text yet. Import a paper, or check its questions in review.'**
  String get ladderNoPapers;

  /// No description provided for @ladderTypedLabel.
  ///
  /// In en, this message translates to:
  /// **'Topic'**
  String get ladderTypedLabel;

  /// No description provided for @ladderTypedHint.
  ///
  /// In en, this message translates to:
  /// **'For example: Mixtures and alligation'**
  String get ladderTypedHint;

  /// No description provided for @ladderTypedStart.
  ///
  /// In en, this message translates to:
  /// **'Start the ladder'**
  String get ladderTypedStart;

  /// No description provided for @ladderTypedNote.
  ///
  /// In en, this message translates to:
  /// **'No topic list or paper needed: the AI writes the questions from web references on what you typed. They are AI-generated practice questions, each checked, never from an official paper.'**
  String get ladderTypedNote;

  /// No description provided for @ladderPaperNote.
  ///
  /// In en, this message translates to:
  /// **'5 questions from your papers are picked at random as examples (reviewed ones first). The AI writes new questions like them, each harder and each checked; your paper\'s questions are not asked as they are.'**
  String get ladderPaperNote;

  /// No description provided for @ladderUnreviewedSeeds.
  ///
  /// In en, this message translates to:
  /// **'Some example questions from your papers aren\'t reviewed yet, so they may contain reading mistakes.'**
  String get ladderUnreviewedSeeds;

  /// No description provided for @mockWeekly.
  ///
  /// In en, this message translates to:
  /// **'This week\'s fixed paper · {week}'**
  String mockWeekly(String week);

  /// No description provided for @mockWeeklyMessage.
  ///
  /// In en, this message translates to:
  /// **'This week\'s fixed paper: everyone who takes it this week gets the same questions from the shared bank, so scores can be compared. Only your first attempt counts toward the percentile.'**
  String get mockWeeklyMessage;

  /// No description provided for @analysisPercentileWaiting.
  ///
  /// In en, this message translates to:
  /// **'A percentile appears once {needed} learners who chose to compare have taken this paper ({accounts} so far).'**
  String analysisPercentileWaiting(int needed, int accounts);

  /// No description provided for @analysisPercentileOptIn.
  ///
  /// In en, this message translates to:
  /// **'Turn on \"Compare scores on fixed papers\" in Settings to see how you did among PrepLoop learners who took this paper.'**
  String get analysisPercentileOptIn;

  /// No description provided for @percentileTitle.
  ///
  /// In en, this message translates to:
  /// **'Compare scores on fixed papers'**
  String get percentileTitle;

  /// No description provided for @percentileSwitch.
  ///
  /// In en, this message translates to:
  /// **'Compare my scores'**
  String get percentileSwitch;

  /// No description provided for @percentileHint.
  ///
  /// In en, this message translates to:
  /// **'Only for the weekly fixed paper, which every learner takes identically. Your first attempt\'s score is counted among learners who chose to compare, and a percentile appears once {min} of them have taken a paper. Never an exam rank; no answers or account details are shared.'**
  String percentileHint(int min);

  /// No description provided for @percentileOffline.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the PrepLoop server to show this choice.'**
  String get percentileOffline;

  /// No description provided for @percentileSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save this choice. Try again.'**
  String get percentileSaveFailed;

  /// No description provided for @snapTitle.
  ///
  /// In en, this message translates to:
  /// **'Snap a question'**
  String get snapTitle;

  /// No description provided for @snapIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo of a printed question. PrepLoop reads its text and looks for it in your papers, your questions and your concepts. The photo isn\'t kept.'**
  String get snapIntro;

  /// No description provided for @snapChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a photo'**
  String get snapChoose;

  /// No description provided for @snapAnother.
  ///
  /// In en, this message translates to:
  /// **'Choose another photo'**
  String get snapAnother;

  /// No description provided for @snapUnsure.
  ///
  /// In en, this message translates to:
  /// **'The photo was hard to read, so the text below may have misread words. Correct it and search again.'**
  String get snapUnsure;

  /// No description provided for @snapReadText.
  ///
  /// In en, this message translates to:
  /// **'Text read from the photo'**
  String get snapReadText;

  /// No description provided for @snapSearchAgain.
  ///
  /// In en, this message translates to:
  /// **'Search again'**
  String get snapSearchAgain;

  /// No description provided for @snapMatches.
  ///
  /// In en, this message translates to:
  /// **'Found in your material'**
  String get snapMatches;

  /// No description provided for @snapNoMatches.
  ///
  /// In en, this message translates to:
  /// **'Nothing like it in your papers or concepts yet.'**
  String get snapNoMatches;

  /// No description provided for @snapPageAsRead.
  ///
  /// In en, this message translates to:
  /// **'Page text as read from the page, not checked.'**
  String get snapPageAsRead;

  /// No description provided for @snapAsk.
  ///
  /// In en, this message translates to:
  /// **'Ask from my material'**
  String get snapAsk;

  /// No description provided for @snapOffline.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the PrepLoop server. Try again when you\'re online.'**
  String get snapOffline;

  /// No description provided for @snapTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This photo is too large. Try a smaller one.'**
  String get snapTooLarge;

  /// No description provided for @snapNoOcr.
  ///
  /// In en, this message translates to:
  /// **'Reading photos isn\'t available on this server.'**
  String get snapNoOcr;

  /// No description provided for @snapUnreadable.
  ///
  /// In en, this message translates to:
  /// **'No text could be read from this photo. Try a sharper, well-lit photo of the question.'**
  String get snapUnreadable;

  /// No description provided for @caTitle.
  ///
  /// In en, this message translates to:
  /// **'Current affairs'**
  String get caTitle;

  /// No description provided for @caIntro.
  ///
  /// In en, this message translates to:
  /// **'Paste news text or choose a PDF you have. AI drafts revision cards from it, each with the words it comes from. You approve each card before it is saved; approved cards are tagged Current affairs with the month and go on your revision schedule. PrepLoop doesn\'t fetch web pages.'**
  String get caIntro;

  /// No description provided for @caPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste text'**
  String get caPaste;

  /// No description provided for @caPdf.
  ///
  /// In en, this message translates to:
  /// **'A PDF'**
  String get caPdf;

  /// No description provided for @caPasteLabel.
  ///
  /// In en, this message translates to:
  /// **'News or current affairs text'**
  String get caPasteLabel;

  /// No description provided for @caDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft cards'**
  String get caDraft;

  /// No description provided for @caChoosePdf.
  ///
  /// In en, this message translates to:
  /// **'Choose a PDF'**
  String get caChoosePdf;

  /// No description provided for @caDraftsTitle.
  ///
  /// In en, this message translates to:
  /// **'Drafted cards'**
  String get caDraftsTitle;

  /// No description provided for @caAiLabel.
  ///
  /// In en, this message translates to:
  /// **'AI-generated from your material. Check each card before approving it.'**
  String get caAiLabel;

  /// No description provided for @caNoText.
  ///
  /// In en, this message translates to:
  /// **'No text could be read from this file.'**
  String get caNoText;

  /// No description provided for @caNoCards.
  ///
  /// In en, this message translates to:
  /// **'No clear facts were found to make cards from.'**
  String get caNoCards;

  /// No description provided for @caLeftOut.
  ///
  /// In en, this message translates to:
  /// **'The material was long, so only its start was read.'**
  String get caLeftOut;

  /// No description provided for @caDropped.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 draft was left out: its quote isn\'t in your material.} other{{count} drafts were left out: their quotes aren\'t in your material.}}'**
  String caDropped(int count);

  /// No description provided for @caSourceLine.
  ///
  /// In en, this message translates to:
  /// **'From {source}: \"{quote}\"'**
  String caSourceLine(String source, String quote);

  /// No description provided for @caApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get caApprove;

  /// No description provided for @caSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get caSkip;

  /// No description provided for @caSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to your concepts and revision schedule'**
  String get caSaved;

  /// No description provided for @caSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get caSkipped;

  /// No description provided for @caSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save this card. Try again.'**
  String get caSaveFailed;

  /// No description provided for @snapTake.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get snapTake;

  /// No description provided for @issuePassageRangeUnclear.
  ///
  /// In en, this message translates to:
  /// **'Linked to the passage above: the directions name fewer questions than the passage says it has. Check it belongs to it'**
  String get issuePassageRangeUnclear;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
