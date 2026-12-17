// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'PrepLoop';

  @override
  String get navHome => 'Home';

  @override
  String get navStudy => 'Study';

  @override
  String get navPractice => 'Practice';

  @override
  String get navProgress => 'Progress';

  @override
  String get navProfile => 'Profile';

  @override
  String get navFeaturesTitle => 'Features';

  @override
  String get homeShortcutsTitle => 'Go straight to';

  @override
  String get homeHeadline => 'Your study loop';

  @override
  String get homeTodayTitle => 'What should I study today?';

  @override
  String get homeTodayEmpty =>
      'No study plan yet. Once you add concepts or import a question paper, your recommended tasks for today will appear here.';

  @override
  String get homeWeakTitle => 'Which topics am I weak in?';

  @override
  String get homeWeakEmpty =>
      'Not enough practice data yet. Weak topics are identified only after you have answered enough questions in a topic.';

  @override
  String get homeUpcomingTitle => 'What is coming up next?';

  @override
  String get homeUpcomingEmpty => 'No revisions or goals are scheduled.';

  @override
  String get studyTitle => 'Study';

  @override
  String get findPdfText => 'Find text in PDF';

  @override
  String get currentFieldText => 'Current text';

  @override
  String get useRegionText => 'Use this reading';

  @override
  String get noPdfPageMatches => 'No pages contain this text.';

  @override
  String get conceptsSearchHint => 'Search concepts';

  @override
  String get conceptsEmptyTitle => 'No concepts yet';

  @override
  String get conceptsEmptyMessage =>
      'Add the topics and notes you are studying. They are saved on this device and work offline.';

  @override
  String conceptsNoResults(String query) {
    return 'No concepts match \"$query\".';
  }

  @override
  String get conceptsLoadError => 'Your concepts could not be loaded.';

  @override
  String get conceptsAdd => 'Add concept';

  @override
  String get conceptArchive => 'Archive';

  @override
  String get conceptArchived => 'Concept archived';

  @override
  String get conceptSaved => 'Concept saved';

  @override
  String get undo => 'Undo';

  @override
  String conceptOptions(String title) {
    return 'Options for $title';
  }

  @override
  String get conceptFormTitle => 'New concept';

  @override
  String get fieldExam => 'Exam';

  @override
  String get studyPdf => 'Study a PDF';

  @override
  String get recallPrompt => 'What do you want to remember?';

  @override
  String get prepareExam => 'Prepare for an exam';

  @override
  String get personalTimer => 'Your practice time limit';

  @override
  String get noTimeLimit => 'Untimed';

  @override
  String personalMinutes(int count) {
    return '$count minutes';
  }

  @override
  String get readStudyText => 'Read extracted text';

  @override
  String get studyCollection => 'Course or collection';

  @override
  String get figuresFromSourceText => 'Locate a passage on this page';

  @override
  String get inspectPage => 'Check this text against the original page above.';

  @override
  String get fieldTitle => 'Title';

  @override
  String get fieldSubject => 'Subject';

  @override
  String get fieldSubjectHint => 'e.g. Quantitative Aptitude';

  @override
  String get fieldTopic => 'Topic';

  @override
  String get fieldTopicHint => 'e.g. Percentage';

  @override
  String get fieldSubtopic => 'Subtopic (optional)';

  @override
  String get fieldContentLanguage => 'Content language';

  @override
  String get fieldTags => 'Tags (optional)';

  @override
  String get fieldTagsHint => 'Separate tags with commas';

  @override
  String get fieldSourceReference => 'Source (optional)';

  @override
  String get fieldSourceReferenceHint => 'e.g. book, page, or paper';

  @override
  String get fieldNotes => 'Notes (optional)';

  @override
  String get save => 'Save';

  @override
  String get saveFailed => 'The concept could not be saved. Please try again.';

  @override
  String get validationRequired => 'This field is required.';

  @override
  String validationTooLong(int max) {
    return 'Please shorten this to $max characters or fewer.';
  }

  @override
  String validationTooManyTags(int max) {
    return 'Use at most $max tags.';
  }

  @override
  String get practiceTitle => 'Practice';

  @override
  String get practiceEmptyTitle => 'Practice sessions';

  @override
  String get practiceEmptyMessage =>
      'Topic-wise practice and timed mock tests will appear here once questions are available. This section is available in an upcoming update.';

  @override
  String get progressTitle => 'Progress';

  @override
  String get progressEmptyTitle => 'No progress data yet';

  @override
  String get progressEmptyMessage =>
      'Your accuracy and revision history will appear here after you start practising.';

  @override
  String get settingsTitle => 'Profile & settings';

  @override
  String get settingsLanguage => 'App language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsServer => 'Server connection';

  @override
  String get serverChecking => 'Checking…';

  @override
  String serverOnline(String version) {
    return 'Connected · API $version';
  }

  @override
  String get serverOffline => 'Cannot reach the PrepLoop server.';

  @override
  String get serverOfflineHint => 'Features that work offline are not affected.';

  @override
  String get retry => 'Try again';

  @override
  String get settingsAbout => 'About';

  @override
  String aboutBuild(String appName, String flavor) {
    return '$appName · $flavor build';
  }

  @override
  String get notFoundTitle => 'Page not found';

  @override
  String get goHome => 'Go to Home';

  @override
  String onboardingStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get onboardingSkipSetup => 'Skip setup';

  @override
  String get back => 'Back';

  @override
  String get next => 'Next';

  @override
  String get onboardingFinish => 'Start studying';

  @override
  String get onboardingWelcomeTitle => 'Welcome to PrepLoop';

  @override
  String get onboardingWelcomeBody =>
      'Let\'s set up your preparation. Every step is optional, and you can change your answers later in Profile. Your answers are stored on this device.';

  @override
  String get onboardingExamTitle => 'Which exam are you preparing for?';

  @override
  String get onboardingExamHint => 'Select one or both.';

  @override
  String get onboardingDateTitle => 'When is your exam?';

  @override
  String get onboardingDateHint =>
      'If you know the date, PrepLoop shows a countdown. You can skip this.';

  @override
  String get onboardingDailyTitle => 'How much time can you study each day?';

  @override
  String get onboardingDailyHint =>
      'Choose a realistic amount. Studying a little every day works better than occasional long sessions.';

  @override
  String get onboardingReminderTitle => 'When should PrepLoop remind you to study?';

  @override
  String get onboardingReminderHint =>
      'Switch on the daily reminder in Profile. PrepLoop asks for notification permission only then.';

  @override
  String get chooseDate => 'Choose date';

  @override
  String get chooseTime => 'Choose time';

  @override
  String get clear => 'Clear';

  @override
  String get notSet => 'Not set';

  @override
  String get cancel => 'Cancel';

  @override
  String get done => 'Done';

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String durationHours(int hours) {
    return '$hours h';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get settingsStudyPlan => 'Study plan';

  @override
  String get fieldExams => 'Exams';

  @override
  String get examsNotChosen => 'Not chosen';

  @override
  String get fieldExamDate => 'Exam date';

  @override
  String get fieldDailyStudy => 'Daily study time';

  @override
  String get fieldReminder => 'Reminder time';

  @override
  String get settingsLicences => 'Open-source licences';

  @override
  String get homeChooseExamTitle => 'Choose your exam';

  @override
  String get homeChooseExamMessage =>
      'Choose the exams you\'re preparing for to personalise PrepLoop.';

  @override
  String get homeChooseExamAction => 'Choose exam';

  @override
  String homeExamCountdown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days to go',
      one: '1 day to go',
      zero: 'Your exam is today',
    );
    return '$_temp0';
  }

  @override
  String get homeExamPassed => 'Your exam date has passed. You can update it in Profile.';

  @override
  String homeExamOn(String date) {
    return 'Exam date: $date';
  }

  @override
  String homeConceptCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have $count concepts saved.',
      one: 'You have 1 concept saved.',
      zero: 'You have not added any concepts yet.',
    );
    return '$_temp0';
  }

  @override
  String homeDailyGoal(String duration) {
    return 'Daily study goal: $duration';
  }

  @override
  String get homeOpenConcepts => 'Open concepts';

  @override
  String get homeSetExamDate => 'Set your exam date in Profile to see a countdown.';

  @override
  String get conceptDetailsTitle => 'Concept';

  @override
  String get conceptEdit => 'Edit';

  @override
  String get conceptEditTitle => 'Edit concept';

  @override
  String get conceptUnarchive => 'Restore';

  @override
  String get conceptRestored => 'Concept restored';

  @override
  String get conceptDelete => 'Delete';

  @override
  String get conceptDeleteTitle => 'Delete this concept?';

  @override
  String conceptDeleteMessage(String title) {
    return '\"$title\" will be permanently deleted from this device. This cannot be undone.';
  }

  @override
  String get conceptDeleted => 'Concept deleted';

  @override
  String get conceptNotFound => 'This concept no longer exists.';

  @override
  String get conceptLoadError => 'This concept could not be loaded.';

  @override
  String get conceptArchivedBanner => 'This concept is archived and hidden from your main list.';

  @override
  String conceptCreatedOn(String date) {
    return 'Created $date';
  }

  @override
  String conceptUpdatedOn(String date) {
    return 'Updated $date';
  }

  @override
  String get conceptMoreActions => 'More actions';

  @override
  String get filterExam => 'Exam';

  @override
  String get filterSubject => 'Subject';

  @override
  String get filterTopic => 'Topic';

  @override
  String get filterAll => 'All';

  @override
  String get filterArchived => 'Archived';

  @override
  String get filterClear => 'Clear filters';

  @override
  String filterBy(String label) {
    return 'Filter by $label';
  }

  @override
  String get conceptsNoFilterResults => 'No concepts match these filters.';

  @override
  String get conceptsArchivedEmpty => 'No archived concepts.';

  @override
  String get documentsTitle => 'Imported papers';

  @override
  String get documentsImport => 'Import PDF';

  @override
  String get documentsEmptyTitle => 'No papers imported yet';

  @override
  String get documentsEmptyMessage =>
      'Import previous-year papers or study PDFs. PrepLoop reads the text page by page and flags pages it cannot read reliably for review.';

  @override
  String get documentsOfflineTitle => 'Can\'t reach the PrepLoop server';

  @override
  String get documentsOfflineMessage =>
      'Importing papers needs an internet connection. Your concepts still work offline.';

  @override
  String get documentsLoadError => 'Your imported papers could not be loaded.';

  @override
  String get documentStatusQueued => 'Waiting to be processed';

  @override
  String documentStatusProcessing(int done, int total) {
    return 'Reading page $done of $total';
  }

  @override
  String get documentStatusCompleted => 'Ready';

  @override
  String get documentStatusFailed => 'Processing failed';

  @override
  String documentPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String documentNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages need review',
      one: '1 page needs review',
    );
    return '$_temp0';
  }

  @override
  String get documentErrorTimeout => 'This document took too long to process.';

  @override
  String get documentErrorSourceMissing => 'The original file is no longer available.';

  @override
  String get documentErrorGeneric => 'Something went wrong while reading this document.';

  @override
  String documentOptions(String filename) {
    return 'Options for $filename';
  }

  @override
  String get documentDeleteTitle => 'Delete this paper?';

  @override
  String documentDeleteMessage(String filename) {
    return '\"$filename\" and the text extracted from it will be permanently deleted from the server.';
  }

  @override
  String get documentDeleted => 'Paper deleted';

  @override
  String importSheetTitle(String filename) {
    return 'Import \"$filename\"';
  }

  @override
  String get importUpload => 'Upload';

  @override
  String importUploading(String filename) {
    return 'Uploading $filename…';
  }

  @override
  String get importDone => 'Upload complete. Processing has started.';

  @override
  String get uploadErrorTooLarge => 'This file is larger than the allowed size.';

  @override
  String get uploadErrorNotPdf => 'Only PDF files can be imported.';

  @override
  String get uploadErrorEncrypted =>
      'This PDF is password-protected. Remove the password and try again.';

  @override
  String get uploadErrorInvalid => 'This file is damaged or is not a valid PDF.';

  @override
  String get uploadErrorTooManyPages => 'This PDF has too many pages.';

  @override
  String get uploadErrorEmpty => 'This file is empty.';

  @override
  String get uploadErrorRateLimited =>
      'You have uploaded several files recently. Please wait a while and try again.';

  @override
  String get uploadErrorOffline => 'Could not upload: there is no connection to the server.';

  @override
  String get uploadErrorGeneric => 'The upload failed. Please try again.';

  @override
  String get issueMissingAnswer => 'Answer not found';

  @override
  String get issueIncompleteOptions => 'Options incomplete';

  @override
  String get issueEmptyOption => 'An option is empty';

  @override
  String get issueDuplicateNumber => 'Question number repeated';

  @override
  String get issueAmbiguousBoundary => 'Question boundary unclear';

  @override
  String get issueImageDependent => 'Needs the original figure';

  @override
  String get issueRepeatedOptionLabels => 'Extra options found (possibly a second language)';

  @override
  String get issueAnswerNotInOptions => 'Answer does not match the options';

  @override
  String get issueConflictingAnswers => 'Different answers found';

  @override
  String get issueSourcePageNeedsReview => 'Source page was hard to read';

  @override
  String get issueNoQuestionsFound => 'No questions were found';

  @override
  String get issueNumberingGaps => 'Some question numbers are missing';

  @override
  String get issueAnswerKeyUnmatched => 'Answer key has numbers that are not in the paper';

  @override
  String get issueAnswerKeyAmbiguous =>
      'Numbering restarts in each section, so answers must be set during review';

  @override
  String get issueCountMismatch => 'Question count differs from the official format';

  @override
  String get issueSectionCountMismatch => 'A section\'s count differs from the official format';

  @override
  String get issueOther => 'Needs review';

  @override
  String get reviewTitle => 'Review questions';

  @override
  String get reviewQuestions => 'Review questions';

  @override
  String reviewSummaryVerified(int count) {
    return '$count verified';
  }

  @override
  String reviewSummaryAttention(int count) {
    return '$count need attention';
  }

  @override
  String reviewSummaryMissingAnswers(int count) {
    return '$count without an answer';
  }

  @override
  String reviewFormat(String name) {
    return 'Format: $name';
  }

  @override
  String get reviewFormatUnknown =>
      'No verified format linked, so question-count checks are skipped.';

  @override
  String get reviewReparse => 'Parse again';

  @override
  String get reviewReparsed => 'Questions parsed again. Your reviewed questions were kept.';

  @override
  String get reviewSegmentationPending =>
      'Questions will appear after the text has been extracted.';

  @override
  String get reviewSegmentationFailed => 'Questions could not be parsed from this paper.';

  @override
  String get reviewNoQuestions => 'No questions in this view.';

  @override
  String get filterAllQuestions => 'All';

  @override
  String get filterNeedsAttention => 'Needs attention';

  @override
  String get filterVerified => 'Verified';

  @override
  String get filterRejected => 'Rejected';

  @override
  String documentQuestionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions found',
      one: '1 question found',
      zero: 'No questions found',
    );
    return '$_temp0';
  }

  @override
  String questionNumberLabel(int number) {
    return 'Q.$number';
  }

  @override
  String questionSource(String filename, int page) {
    return 'From $filename, page $page';
  }

  @override
  String get questionLabelSource => 'From your PDF';

  @override
  String get questionLabelAi => 'AI-generated';

  @override
  String get questionStatusVerified => 'Verified';

  @override
  String get questionStatusRejected => 'Rejected';

  @override
  String get questionStatusUnverified => 'Not reviewed';

  @override
  String get questionTitle => 'Question';

  @override
  String get fieldStem => 'Question text';

  @override
  String get fieldOptions => 'Options';

  @override
  String fieldOption(String label) {
    return 'Option $label';
  }

  @override
  String get addOption => 'Add option';

  @override
  String get fieldCorrectAnswer => 'Correct answer';

  @override
  String get answerNotSet => 'Not set';

  @override
  String get fieldExplanation => 'Explanation (optional)';

  @override
  String get topicSuggested => 'Suggested topic. Approving the question confirms it.';

  @override
  String get topicNone => 'No topic';

  @override
  String get fieldImageDependent => 'Needs the original figure or image';

  @override
  String sharedPassage(int first, int last) {
    return 'Shared passage (Q.$first to Q.$last)';
  }

  @override
  String get sourcePageText => 'Source page text';

  @override
  String get sourcePageLoadError => 'The page text could not be loaded.';

  @override
  String get approve => 'Approve';

  @override
  String get reject => 'Reject';

  @override
  String get saved => 'Saved';

  @override
  String get questionApproved => 'Question approved';

  @override
  String get questionRejected => 'Question rejected';

  @override
  String get cannotVerify => 'Fix the listed problems before approving.';

  @override
  String get openIssues => 'Problems to check';

  @override
  String get bankTitle => 'Question bank';

  @override
  String get bankSearchHint => 'Search questions';

  @override
  String get bankEmptyTitle => 'No questions yet';

  @override
  String get bankEmptyMessage =>
      'Import a previous-year paper in Study, then Imported papers. Its questions appear here for review, and reviewed questions can be practised.';

  @override
  String get bankLoadError => 'Questions could not be loaded.';

  @override
  String get practiceHubTitle => 'Practice';

  @override
  String get practiceStartTitle => 'Practice questions';

  @override
  String get practiceStartMessage => 'Untimed. You see whether you are right after each answer.';

  @override
  String get practiceStart => 'Start practice';

  @override
  String get practiceSetupTitle => 'Set up practice';

  @override
  String get practiceMixed => 'Mixed (all subjects)';

  @override
  String get practiceSubject => 'Subject';

  @override
  String get practiceTopic => 'Topic (optional)';

  @override
  String get practiceTopicAny => 'Any topic';

  @override
  String get practiceCount => 'Number of questions';

  @override
  String get practiceIncludeUnverified => 'Include questions not yet reviewed';

  @override
  String get practiceIncludeUnverifiedHint =>
      'They are labelled, and their answers may contain extraction mistakes.';

  @override
  String get practiceNoQuestions =>
      'No reviewed questions match. Approve questions in the question bank, or include ones not yet reviewed.';

  @override
  String get mockTestsTitle => 'Mock tests';

  @override
  String get mockTestsMessage => 'Timed tests built only from verified official exam formats.';

  @override
  String get mockTestsNone => 'No verified exam formats are available yet.';

  @override
  String mockTestDetails(int questions, int minutes) {
    return '$questions questions · $minutes min';
  }

  @override
  String mockNegative(String marks) {
    return '−$marks per wrong answer';
  }

  @override
  String get mockStart => 'Start mock test';

  @override
  String get mockFormatIncomplete =>
      'This exam format is missing official details (marks, negative marking or time), so this mock is not available yet.';

  @override
  String get mockUnavailable => 'Not enough reviewed questions yet:';

  @override
  String mockSectionShort(String subject, int available, int needed) {
    return '$subject: $available of $needed';
  }

  @override
  String get mockConfirmTitle => 'Start the mock test?';

  @override
  String get mockConfirmMessage =>
      'The timer starts now and keeps running even if you close the app. The test is submitted automatically when time is up.';

  @override
  String get reviewToolsTitle => 'Review';

  @override
  String get bookmarksTitle => 'Bookmarks';

  @override
  String get bookmarksEmpty => 'No bookmarked questions.';

  @override
  String get incorrectTitle => 'Questions to revisit';

  @override
  String get incorrectEmpty => 'No incorrect answers to review.';

  @override
  String get questionBankOpen => 'Question bank';

  @override
  String get historyTitle => 'Recent sessions';

  @override
  String get historyEmpty => 'Your practice sessions will appear here.';

  @override
  String get historyPractice => 'Practice';

  @override
  String historyMock(String name) {
    return 'Mock: $name';
  }

  @override
  String get historyInProgress => 'In progress';

  @override
  String historyScore(String score, String max) {
    return '$score / $max';
  }

  @override
  String sessionQuestionOf(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get sessionNotReviewed => 'Not yet reviewed';

  @override
  String get sessionPrevious => 'Previous';

  @override
  String get sessionNext => 'Next';

  @override
  String get sessionSubmit => 'Submit';

  @override
  String get sessionFinish => 'Finish';

  @override
  String get sessionCorrect => 'Correct';

  @override
  String get sessionIncorrect => 'Incorrect';

  @override
  String sessionCorrectAnswer(String label) {
    return 'Correct answer: ($label)';
  }

  @override
  String get sessionSavedOffline =>
      'Saved on this device. It will be sent when you are back online.';

  @override
  String get sessionFeedbackOffline => 'Feedback will appear when you are back online.';

  @override
  String get sessionSubmitTitle => 'Submit now?';

  @override
  String sessionUnanswered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions are unanswered.',
      one: '1 question is unanswered.',
      zero: 'All questions are answered.',
    );
    return '$_temp0';
  }

  @override
  String get sessionTimeUp => 'Time is up. Your saved answers were submitted.';

  @override
  String sessionTimeLeft(String time) {
    return 'Time left $time';
  }

  @override
  String get sessionQuestionRemoved => 'This question was removed from the question bank.';

  @override
  String get sessionLoadError => 'This session could not be loaded.';

  @override
  String get sessionOfflineOpen =>
      'Opening a session needs a connection. Answers you give during a session are saved on this device if the connection drops.';

  @override
  String get sessionPalette => 'All questions';

  @override
  String get sessionBookmark => 'Bookmark';

  @override
  String get sessionRemoveBookmark => 'Remove bookmark';

  @override
  String get sessionSubmitFailed =>
      'Could not submit. Your answers are saved; try again when you are online.';

  @override
  String get resultTitle => 'Result';

  @override
  String resultScore(String score, String max) {
    return '$score of $max';
  }

  @override
  String resultAccuracy(int percent) {
    return 'Accuracy $percent%';
  }

  @override
  String get resultAccuracyNone => 'No questions attempted';

  @override
  String resultTime(String time) {
    return 'Time taken $time';
  }

  @override
  String resultCounts(int correct, int wrong, int unattempted) {
    return '$correct correct · $wrong wrong · $unattempted unattempted';
  }

  @override
  String get resultHowScored => 'How this score was calculated';

  @override
  String get resultSections => 'By section';

  @override
  String get resultTopics => 'By topic';

  @override
  String get resultReviewAnswers => 'Review answers';

  @override
  String resultYourAnswer(String label) {
    return 'Your answer: ($label)';
  }

  @override
  String get resultNotAnswered => 'Not answered';

  @override
  String get resultSubmittedTimeUp => 'Submitted automatically when time was up.';

  @override
  String get revisionTitle => 'Revision';

  @override
  String get revisionDueTitle => 'Due today';

  @override
  String revisionDueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards to revise',
      one: '1 card to revise',
    );
    return '$_temp0';
  }

  @override
  String revisionOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count of them are overdue',
      one: '1 of them is overdue',
    );
    return '$_temp0';
  }

  @override
  String get revisionStart => 'Start revision';

  @override
  String get revisionNothingDue => 'Nothing to revise today.';

  @override
  String revisionNextReview(String when) {
    return 'Next review: $when';
  }

  @override
  String get revisionUpcomingTitle => 'Next 7 days';

  @override
  String get revisionScheduleTitle => 'Revision schedule';

  @override
  String revisionLadder(String days) {
    return 'Review on day $days after adding a card';
  }

  @override
  String get revisionLadderExplanation =>
      'Remembering moves a card to the next review day; after the last one the gap keeps doubling. Hard repeats with a shorter gap. Forgetting starts the card again from the first day.';

  @override
  String get revisionEditSchedule => 'Change schedule';

  @override
  String get revisionScheduleHelp =>
      'Days after you add a card when it comes back for review. Changes apply to future reviews; cards keep their current due dates.';

  @override
  String get revisionScheduleField => 'Review days';

  @override
  String get revisionScheduleFieldHint => 'For example: 1, 4, 7';

  @override
  String revisionScheduleInvalid(int maxSteps, int maxDay) {
    return 'Enter 1 to $maxSteps different days between 1 and $maxDay.';
  }

  @override
  String get revisionScheduleReset => 'Use 1, 4, 7';

  @override
  String get revisionScheduleSaved => 'Revision schedule saved.';

  @override
  String revisionAllCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All cards ($count)',
      one: '1 card',
    );
    return '$_temp0';
  }

  @override
  String get revisionEmptyTitle => 'No flashcards yet';

  @override
  String get revisionEmptyMessage =>
      'Add a concept to revision from its details page, or add questions from Practice → Bookmarks or Questions to revisit.';

  @override
  String get revisionLoadError => 'Could not load your flashcards.';

  @override
  String get revisionSaveError => 'Could not save. Please try again.';

  @override
  String get revisionRemove => 'Remove';

  @override
  String get revisionRemoved => 'Removed from revision.';

  @override
  String get revisionDueToday => 'Today';

  @override
  String get revisionDueTomorrow => 'Tomorrow';

  @override
  String revisionDueInDays(int days) {
    return 'In $days days';
  }

  @override
  String revisionOverdueBy(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days overdue',
      one: '1 day overdue',
    );
    return '$_temp0';
  }

  @override
  String get revisionReviewTitle => 'Revise';

  @override
  String revisionCardPosition(int position, int total) {
    return 'Card $position of $total';
  }

  @override
  String get revisionShowAnswer => 'Show answer';

  @override
  String get revisionAnswer => 'Answer';

  @override
  String get revisionNoNotes => 'No notes for this concept. Try to recall what you know about it.';

  @override
  String get revisionHowWell => 'How well did you remember it?';

  @override
  String revisionDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You revised $count cards',
      one: 'You revised 1 card',
    );
    return '$_temp0';
  }

  @override
  String get ratingAgain => 'Forgot';

  @override
  String get ratingHard => 'Hard';

  @override
  String get ratingGood => 'Good';

  @override
  String get ratingEasy => 'Easy';

  @override
  String get cardOriginNotes => 'Your notes';

  @override
  String get cardOriginPaper => 'From your PDF';

  @override
  String cardOriginPaperPage(String file, int page) {
    return 'From your PDF · $file, p. $page';
  }

  @override
  String get cardReasonIncorrect => 'Answered wrong in practice';

  @override
  String get conceptAddToRevision => 'Add to revision';

  @override
  String get conceptInRevision => 'In revision';

  @override
  String get revisionAddAll => 'Revise these';

  @override
  String revisionQuestionsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cards added to revision.',
      one: '1 card added to revision.',
      zero: 'No new cards added.',
    );
    return '$_temp0';
  }

  @override
  String revisionQuestionsAlreadyAdded(int count) {
    return '$count already in revision.';
  }

  @override
  String revisionQuestionsNotEligible(int count) {
    return '$count not added: only reviewed questions with an answer and no figure can be revised.';
  }

  @override
  String homeRevisionNoneToday(String when) {
    return 'No revision due today. Next: $when.';
  }

  @override
  String get homeRevisionEmpty => 'No flashcards yet. Add concepts or questions to revision.';

  @override
  String get reminderSwitch => 'Daily study reminder';

  @override
  String reminderOn(String time) {
    return 'Every day at $time';
  }

  @override
  String get reminderOff => 'Off';

  @override
  String get reminderNeedsTime => 'Choose a reminder time to switch it on.';

  @override
  String get reminderBlocked =>
      'Notifications are turned off for PrepLoop. Allow them in system settings to get reminders.';

  @override
  String get reminderFailed => 'The reminder could not be set.';

  @override
  String get reminderUnsupported => 'Reminders work in the Android and iOS apps.';

  @override
  String get reminderOpenSettings => 'Open notification settings';

  @override
  String get reminderNotificationTitle => 'Time to study';

  @override
  String get reminderNotificationBody => 'Open PrepLoop to see what to revise today.';

  @override
  String get reminderChannelName => 'Study reminders';

  @override
  String topicAccuracy(String percent, int answered) {
    return '$percent correct over $answered answers';
  }

  @override
  String topicForgotten(int forgot, int reviews) {
    return 'forgotten in $forgot of $reviews flashcard reviews';
  }

  @override
  String planRevisionTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Revise $count flashcards',
      one: 'Revise 1 flashcard',
    );
    return '$_temp0';
  }

  @override
  String planWeakTopicTitle(String topic) {
    return 'Practise $topic';
  }

  @override
  String get planMixedTitle => 'Practise mixed questions';

  @override
  String planMockTitle(String name) {
    return 'Take a mock test: $name';
  }

  @override
  String planMinutes(int minutes) {
    return 'about $minutes min';
  }

  @override
  String get planStart => 'Start';

  @override
  String reasonCardsDue(int due) {
    return '$due due today';
  }

  @override
  String reasonCardsDueOverdue(int due, int overdue) {
    return '$due due today, $overdue overdue';
  }

  @override
  String reasonBelowThreshold(String threshold) {
    return 'below $threshold';
  }

  @override
  String get reasonNoPracticeData =>
      'No practice answers yet; practising shows which topics need work';

  @override
  String reasonNoWeakTopic(int min) {
    return 'No weak topic found yet (a topic is judged after $min answers)';
  }

  @override
  String get reasonMockNever => 'You have not taken a mock test yet.';

  @override
  String reasonMockSince(int days) {
    return 'Last mock test $days days ago.';
  }

  @override
  String reasonExamIn(int days) {
    return 'Exam in $days days.';
  }

  @override
  String planGoal(int planned, int goal) {
    return 'About $planned min planned for your $goal-minute daily goal.';
  }

  @override
  String get planNoGoal => 'Set a daily study goal in Profile to fit the plan to your time.';

  @override
  String get planOffline => 'Practice suggestions need a connection, so only revision is planned.';

  @override
  String get planEmpty => 'Nothing planned for today: no flashcards are due.';

  @override
  String get homeWeakOffline => 'Practice statistics need a connection.';

  @override
  String homeWeakNone(String threshold) {
    return 'No weak topics: every topic with enough data is at $threshold correct or better.';
  }

  @override
  String homeWeakNeedMore(int answers, int reviews) {
    return 'Not enough data yet. A topic is judged after $answers practice answers or $reviews flashcard reviews.';
  }

  @override
  String get homeSeeProgress => 'See progress';

  @override
  String get progressSummaryTitle => 'Practice overview';

  @override
  String progressAnswered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count practice answers',
      one: '1 practice answer',
    );
    return '$_temp0';
  }

  @override
  String progressAccuracy(String percent) {
    return '$percent correct';
  }

  @override
  String progressSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
    );
    return '$_temp0';
  }

  @override
  String progressDailyTitle(int days) {
    return 'Questions answered, last $days days';
  }

  @override
  String progressChartSummary(int total, int days) {
    return '$total in the last $days days';
  }

  @override
  String get progressSubjectsTitle => 'By subject';

  @override
  String get progressNoAnswers => 'No practice answers yet.';

  @override
  String progressSubjectRow(String percent, int answered) {
    return '$percent correct over $answered answers';
  }

  @override
  String progressNotEnough(int answered, int min) {
    return 'Not enough answers yet ($answered of $min)';
  }

  @override
  String get progressMocksTitle => 'Mock tests';

  @override
  String get progressMocksEmpty => 'No mock tests taken yet.';

  @override
  String progressMockScore(String score, String max) {
    return '$score / $max';
  }

  @override
  String get progressMockTimeUp => 'Submitted when time ran out';

  @override
  String get progressTopicsTitle => 'Topics';

  @override
  String get progressTopicsEmpty =>
      'Topic results appear once practised questions or flashcards have a topic.';

  @override
  String get progressWeakBadge => 'Weak';

  @override
  String get progressTrendImproving => 'Improving';

  @override
  String get progressTrendSteady => 'Steady';

  @override
  String get progressTrendDeclining => 'Declining';

  @override
  String progressNeedsData(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more topics need more data before they are judged.',
      one: '1 more topic needs more data before it is judged.',
    );
    return '$_temp0';
  }

  @override
  String get progressRevisionTitle => 'Flashcard recall';

  @override
  String progressRevisionSummary(int reviews, int forgot, int days) {
    return '$reviews reviews, forgotten $forgot times in the last $days days';
  }

  @override
  String progressRevisionEmpty(int days) {
    return 'No flashcard reviews in the last $days days.';
  }

  @override
  String get progressOffline => 'Practice statistics could not be loaded. Check your connection.';

  @override
  String progressRules(String accuracy, int answers, String forget, int reviews, int recentDays) {
    return 'A topic is weak when it is below $accuracy correct after at least $answers answers, or forgotten in $forget or more of at least $reviews flashcard reviews. Trends compare the last $recentDays days with earlier answers.';
  }

  @override
  String get aiAssistTitle => 'AI assistance';

  @override
  String get aiReviewNote =>
      'AI output is a draft. It is labelled \"AI-generated\" and must be reviewed before learners see it.';

  @override
  String aiProvenance(String model, String version) {
    return 'AI-generated by $model (prompt $version)';
  }

  @override
  String get aiBasedOnQuestion => 'based on a reviewed question';

  @override
  String get aiDraftLabel => 'AI-generated draft, not reviewed';

  @override
  String get aiExplanationApproved => 'AI-generated explanation (approved)';

  @override
  String get aiExplanationLabel => 'AI-generated explanation';

  @override
  String get aiUnsure =>
      'The AI was not sure the given answer is right. Check the answer before approving.';

  @override
  String get aiApprove => 'Approve';

  @override
  String get aiEditApprove => 'Edit and approve';

  @override
  String get aiDraftExplanation => 'Draft an explanation with AI';

  @override
  String get aiSuggestTopic => 'Suggest a topic with AI';

  @override
  String get aiNoTopic => 'The AI found no matching topic. Choose one yourself.';

  @override
  String get aiGenerateSimilar => 'Generate similar practice questions';

  @override
  String get aiApproveFirst =>
      'Approve this question first; AI only works from reviewed questions with an answer.';

  @override
  String get aiGenerateTitle => 'Generate practice questions';

  @override
  String get aiGenerate => 'Generate';

  @override
  String get aiGenerateFromQuestionNotice =>
      'New questions are written by AI on the same topic. They are saved as AI-generated and unreviewed, and never count as previous-year questions.';

  @override
  String get aiGenerateFromConcept => 'Practice questions from my notes (AI)';

  @override
  String get aiConceptNotice =>
      'The concept title and your notes are sent to the AI service to write questions. The questions are saved as AI-generated and need review in the question bank before practice.';

  @override
  String aiGenerated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count AI questions added to the question bank for review.',
      one: '1 AI question added to the question bank for review.',
      zero: 'No usable questions were generated.',
    );
    return '$_temp0';
  }

  @override
  String aiGeneratedRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count were rejected by the checks.',
      one: '1 was rejected by the checks.',
    );
    return '$_temp0';
  }

  @override
  String get aiErrorOffline => 'You are offline. AI assistance needs a connection.';

  @override
  String get aiErrorDisabled => 'AI assistance is not set up on the server.';

  @override
  String get aiErrorUnavailable =>
      'The AI service is not available right now. Please try again in a moment.';

  @override
  String get aiErrorRateLimited => 'Too many AI requests. Please try again later.';

  @override
  String get aiErrorNotEligible =>
      'AI can only work from reviewed questions with an answer and no figure.';

  @override
  String get aiErrorExplanationExists => 'This question already has an explanation.';

  @override
  String get aiErrorTopicSet => 'This question already has a topic.';

  @override
  String get aiErrorGeneric => 'Something went wrong. Please try again.';

  @override
  String get reportTitle => 'Report a problem';

  @override
  String get reportNote => 'What is wrong? (optional)';

  @override
  String get reportSend => 'Send report';

  @override
  String get reportSent => 'Thanks. The question goes back for review.';

  @override
  String get reportWrongAnswer => 'The answer is wrong';

  @override
  String get reportUnclear => 'The question is unclear';

  @override
  String get reportIncorrectContent => 'The content is incorrect';

  @override
  String get reportOther => 'Something else';

  @override
  String get practiceIncludeAi => 'Include AI-generated questions';

  @override
  String get practiceIncludeAiHint =>
      'They are labelled \"AI-generated\" and are not previous-year questions. Mock tests never use them.';

  @override
  String get topicSuggestedByAi => 'Suggested by AI. Confirm or change it.';

  @override
  String get issueLearnerReport => 'Reported by a learner';

  @override
  String get issueAiLanguageReview => 'AI-written Hindi: check the language';

  @override
  String get authSignInTitle => 'Sign in to your study account.';

  @override
  String get authCreateTitle => 'Create your study account.';

  @override
  String get authSessionExpired => 'You were signed out. Please sign in again.';

  @override
  String get authName => 'Name (optional)';

  @override
  String get authEmail => 'Email';

  @override
  String get authEmailInvalid => 'Enter a valid email address.';

  @override
  String get authPassword => 'Password';

  @override
  String authPasswordHint(int min) {
    return 'At least $min characters';
  }

  @override
  String get authPasswordRequired => 'Enter your password.';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authCreate => 'Create account';

  @override
  String get authNoAccount => 'New here? Create an account';

  @override
  String authAgeConfirm(int age) {
    return 'I am $age or older';
  }

  @override
  String authAgeRequired(int age) {
    return 'You must be $age or older to create an account.';
  }

  @override
  String get authHaveAccount => 'Already have an account? Sign in';

  @override
  String get authSyncNote =>
      'Your concepts, flashcards and study plan are saved to your account, so you can continue on another device. Imported papers and practice results are kept on the server for your account only.';

  @override
  String get authErrorCredentials => 'Email or password is not correct.';

  @override
  String get authErrorEmailTaken => 'An account with this email already exists. Sign in instead.';

  @override
  String get authErrorRateLimited => 'Too many attempts. Please wait a few minutes and try again.';

  @override
  String get authErrorInvalid => 'Check the email and password and try again.';

  @override
  String get authErrorOffline => 'You are offline. Connect to the internet to continue.';

  @override
  String get authErrorGeneric => 'Something went wrong. Please try again.';

  @override
  String get accountTitle => 'Account';

  @override
  String get syncNow => 'Sync now';

  @override
  String get syncInProgress => 'Syncing…';

  @override
  String get syncNever => 'Not synced yet';

  @override
  String syncDone(String when) {
    return 'Synced $when';
  }

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes waiting to sync',
      one: '1 change waiting to sync',
    );
    return '$_temp0';
  }

  @override
  String syncOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Offline. $count changes will sync when you are back online.',
      zero: 'Offline. Changes will sync when you are back online.',
    );
    return '$_temp0';
  }

  @override
  String get syncFailed => 'Could not sync. It will be retried.';

  @override
  String get accountDevices => 'Signed-in devices';

  @override
  String get devicesTitle => 'Signed-in devices';

  @override
  String get devicesIntro =>
      'Your account is signed in on these devices. Sign out any you don\'t recognise; they will need your password to sign in again. Only the kind of device is recorded, not its name.';

  @override
  String get devicesThisDevice => 'This device';

  @override
  String devicesLastActive(String date) {
    return 'Last active $date';
  }

  @override
  String devicesSignedInAt(String date) {
    return 'Signed in $date';
  }

  @override
  String get devicePlatformAndroid => 'Android phone or tablet';

  @override
  String get devicePlatformIos => 'iPhone or iPad';

  @override
  String get devicePlatformWeb => 'Web browser';

  @override
  String get devicePlatformWindows => 'Windows computer';

  @override
  String get devicePlatformMacos => 'Mac';

  @override
  String get devicePlatformLinux => 'Linux computer';

  @override
  String get devicePlatformUnknown => 'Device signed in before this list existed';

  @override
  String get devicesSignOut => 'Sign out';

  @override
  String devicesSignOutTitle(String device) {
    return 'Sign out $device?';
  }

  @override
  String get devicesSignOutMessage =>
      'It is signed out straight away. Study data on that device stays there until someone signs in again.';

  @override
  String get devicesSignOutOthers => 'Sign out all other devices';

  @override
  String get devicesSignOutOthersTitle => 'Sign out other devices?';

  @override
  String devicesSignOutOthersMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other devices will be signed out straight away.',
      one: '1 other device will be signed out straight away.',
    );
    return '$_temp0';
  }

  @override
  String devicesSignedOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices signed out.',
      one: '1 device signed out.',
      zero: 'No other devices were signed in.',
    );
    return '$_temp0';
  }

  @override
  String get devicesLoadFailed => 'Could not load your devices';

  @override
  String get answerOriginPaperKey => 'Answer from the paper\'s answer key, as PrepLoop read it.';

  @override
  String get answerOriginPaperInline =>
      'Answer printed with the question in the paper, as PrepLoop read it.';

  @override
  String get answerOriginAi => 'Answer written by AI with the question. Check it before approving.';

  @override
  String answerOriginReviewerPaperSaid(String answer) {
    return 'You set this answer. The paper said $answer.';
  }

  @override
  String get answerOriginReviewerPaperNone => 'You set this answer. The paper gave none.';

  @override
  String get answerOriginReviewerUnknown =>
      'You set or changed this answer. What the paper said was not recorded (read before history was kept).';

  @override
  String get approveIsNotOfficial =>
      'Approving means you checked this question. It is not an official answer key.';

  @override
  String get questionHistoryTitle => 'Edit history';

  @override
  String get questionHistoryFailed => 'Could not load the history';

  @override
  String get questionHistoryNone => 'No history recorded for this question.';

  @override
  String get historyReadByRules => 'Read from the paper by PrepLoop';

  @override
  String get historyReadByAi => 'Read from the paper by AI';

  @override
  String get historyGenerated => 'Written by AI';

  @override
  String get historyBaseline => 'History starts here (read before history was kept)';

  @override
  String historyEdited(String fields) {
    return 'Changed in review: $fields';
  }

  @override
  String get historyFieldWording => 'wording';

  @override
  String get historyFieldOptions => 'options';

  @override
  String get historyFieldAnswer => 'answer';

  @override
  String get historyFieldExplanation => 'explanation';

  @override
  String historyAnswer(String answer) {
    return 'Answer: $answer';
  }

  @override
  String get historyNoAnswer => 'No answer';

  @override
  String syncConflictsKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes were changed on two devices; both versions were kept.',
      one: '1 note was changed on two devices; both versions were kept.',
    );
    return '$_temp0';
  }

  @override
  String get conceptSyncConflictTitle => 'Changed on two devices';

  @override
  String get conceptSyncConflictMessage =>
      'Two devices changed this note before they synced. This copy holds one device\'s version; the note with the same title holds the other. Keep what you need, delete the other note, then remove the sync-conflict tag here.';

  @override
  String get plusPlayLabel => 'Bought with Google Play.';

  @override
  String get plusManageInPlay => 'Manage or cancel in Google Play';

  @override
  String get plusSubscribe => 'Subscribe';

  @override
  String get plusRestore => 'Restore purchases';

  @override
  String get plusPlayTerms =>
      'Google Play takes the payment and renews the subscription until you cancel it in Google Play. Plus starts once PrepLoop has checked the purchase with Google.';

  @override
  String get plusPlayOnly => 'Plus can be bought in the Android app from Google Play.';

  @override
  String get plusPlayUnavailable => 'Google Play could not be reached. Try again later.';

  @override
  String get plusPurchasePending =>
      'Google Play is waiting for your payment. Plus starts when it is complete.';

  @override
  String get plusPurchaseAdded => 'Thank you! PrepLoop Plus is on.';

  @override
  String get plusPurchaseRefused =>
      'Google Play did not confirm this purchase for this account. If you bought Plus with another PrepLoop account, sign in with that one.';

  @override
  String get plusPurchaseFailed =>
      'The purchase couldn\'t be checked right now. It will be checked again; you won\'t be charged twice.';

  @override
  String sessionSectionOf(int index, int count, String name) {
    return 'Section $index of $count: $name';
  }

  @override
  String sessionSectionHint(int minutes) {
    return 'This section has its own $minutes-minute timer. When it ends, or when you finish it, the next section opens; you can\'t come back to it.';
  }

  @override
  String get sessionFinishSection => 'Finish section';

  @override
  String get sessionFinishSectionTitle => 'Finish this section?';

  @override
  String sessionFinishSectionMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions in this section are unanswered.',
      one: '1 question in this section is unanswered.',
      zero: 'Every question in this section is answered.',
    );
    return '$_temp0 You can\'t come back to this section.';
  }

  @override
  String get sessionSectionTimeUp => 'Time\'s up for that section. The next section is open.';

  @override
  String topicCanonicalSuggested(String topic, String subject) {
    return 'Same as the shared topic \"$topic\" ($subject)?';
  }

  @override
  String topicCanonicalLinked(String topic, String subject) {
    return 'Counts as the shared topic \"$topic\" ($subject)';
  }

  @override
  String get topicCanonicalYes => 'Yes, same';

  @override
  String get topicCanonicalNo => 'No';

  @override
  String get starterCheckTitle => 'Starter check';

  @override
  String get starterCheckHint =>
      'A few questions from each subject, with no timer, to see where to start. Answers and explanations come after you submit.';

  @override
  String starterCheckStart(int count) {
    return 'Take a starter check ($count questions)';
  }

  @override
  String get starterCheckDoneTitle => 'Where to start';

  @override
  String get starterCheckDoneMessage =>
      'The subject and topic results below show where to begin. Your study plan on Home now uses these answers. This is a starting point, not an exam score.';

  @override
  String get sharedReportTitle => 'Report this shared paper';

  @override
  String get sharedReportIntro =>
      'This question comes from a paper PrepLoop shares with every learner. Tell the PrepLoop team what\'s wrong; they review every report.';

  @override
  String get sharedReportRights => 'It shouldn\'t be shared (copyright or permission)';

  @override
  String get sharedReportError => 'Something in it is wrong';

  @override
  String get sharedReportOther => 'Something else';

  @override
  String get sharedReportText => 'What\'s the problem?';

  @override
  String get sharedReportTextHelp => 'At least 10 characters. Don\'t include personal details.';

  @override
  String get sharedReportSent => 'Thanks. The PrepLoop team will review it.';

  @override
  String get sharedReportTooMany => 'You\'ve sent 10 reports today. Please try again tomorrow.';

  @override
  String get sharedReportFailed => 'The report couldn\'t be sent. Please try again.';

  @override
  String get markFigureAction => 'Mark a figure on the page';

  @override
  String get markFigureTitle => 'Mark the figure';

  @override
  String get markFigureHint =>
      'Drag a box around the figure on the paper\'s page. PrepLoop keeps that part of the page with the question, as printed.';

  @override
  String get markFigureKeep => 'Keep';

  @override
  String markFigurePage(int page) {
    return 'Page $page';
  }

  @override
  String get markFigurePreviousPage => 'Previous page';

  @override
  String get markFigureNextPage => 'Next page';

  @override
  String get markFigurePageFailed => 'The page couldn\'t be loaded.';

  @override
  String figureMarkedByYou(int page) {
    return 'Figure you marked (page $page)';
  }

  @override
  String get figureRemove => 'Remove this figure';

  @override
  String get accountExport => 'Copy my data';

  @override
  String get accountExported => 'Your data was copied as JSON. Paste it into a file to keep it.';

  @override
  String get accountSignOut => 'Sign out';

  @override
  String get accountSignOutTitle => 'Sign out?';

  @override
  String get accountSignOutMessage =>
      'Your study data will be removed from this device. It stays in your account.';

  @override
  String accountSignOutUnsynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes have not synced yet and will be lost if you sign out now.',
      one: '1 change has not synced yet and will be lost if you sign out now.',
    );
    return '$_temp0';
  }

  @override
  String get accountDelete => 'Delete account';

  @override
  String get accountDeleteTitle => 'Delete your account?';

  @override
  String get accountDeleteMessage =>
      'This permanently deletes your account and everything in it: concepts, flashcards, imported papers, questions and practice history. It cannot be undone. Enter your password to confirm.';

  @override
  String get accountDeleteConfirm => 'Delete permanently';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authErrorCode => 'That code is not valid or has expired. Request a new one.';

  @override
  String get resetTitle => 'Reset password';

  @override
  String get resetIntro => 'Enter your account email. We will send you a 6-digit code.';

  @override
  String get resetCodeSent =>
      'If an account exists for this email, we sent a 6-digit code. It expires in 15 minutes.';

  @override
  String get resetCode => '6-digit code';

  @override
  String get resetCodeInvalid => 'Enter the 6-digit code from the email.';

  @override
  String get resetNewPassword => 'New password';

  @override
  String get resetSend => 'Send code';

  @override
  String get resetSave => 'Set new password';

  @override
  String get resetResend => 'Send a new code';

  @override
  String get resetDone => 'Password changed. Sign in with your new password.';

  @override
  String get legalPrivacy => 'Privacy policy';

  @override
  String get legalTerms => 'Terms of use';

  @override
  String get legalLoadError => 'Could not open the document.';

  @override
  String get verifyTitle => 'Confirm your email';

  @override
  String get verifyMessage =>
      'Confirming your email lets you reset your password if you forget it.';

  @override
  String get verifyAction => 'Confirm';

  @override
  String get verifyCodeSent => 'We sent a 6-digit code to your email.';

  @override
  String get verifyConfirm => 'Confirm';

  @override
  String get verifyDone => 'Email confirmed.';

  @override
  String get close => 'Close';

  @override
  String figureLabel(int page) {
    return 'Figure from the paper (page $page)';
  }

  @override
  String figureOptionLabel(int page) {
    return 'Option figure from the paper (page $page)';
  }

  @override
  String figureOriginalLabel(int page) {
    return 'Question as printed in the paper (page $page)';
  }

  @override
  String get figureLoadError => 'Couldn\'t load the figure.';

  @override
  String get figuresFromPaper => 'Figures from the paper (shown as printed)';

  @override
  String get issueUnreadableText => 'Some characters couldn\'t be read';

  @override
  String get issueFiguresNotExtracted => 'Some figures couldn\'t be extracted';

  @override
  String reviewSummaryFigures(int count) {
    return '$count with figures';
  }

  @override
  String reviewSummaryUnreadable(int count) {
    return '$count with unreadable text';
  }

  @override
  String get topicsCardTitle => 'Subjects and topics';

  @override
  String topicsSummary(int suggested, int unassigned) {
    return '$suggested suggested · $unassigned without a topic';
  }

  @override
  String topicsAcceptAll(int count) {
    return 'Accept all suggestions ($count)';
  }

  @override
  String get topicsAcceptConfirmTitle => 'Accept all suggestions?';

  @override
  String get topicsAcceptConfirmBody =>
      'Every suggested topic and question type of this paper becomes confirmed. Rejected questions are skipped, and you can still change any of them afterwards.';

  @override
  String get topicsAcceptAction => 'Accept all';

  @override
  String topicsAccepted(int count) {
    return '$count topics accepted.';
  }

  @override
  String topicsAiSuggest(int count) {
    return 'Suggest topics with AI ($count questions)';
  }

  @override
  String get topicsAiNotice =>
      'The text of these questions is sent to the AI service. Its suggestions are labelled AI and need your confirmation.';

  @override
  String get topicsAiConfirm => 'Send to AI';

  @override
  String topicsAiRunning(int remaining) {
    return 'Asking the AI… $remaining left';
  }

  @override
  String topicsAiDone(int suggested, int noMatch) {
    return 'AI suggested $suggested topics. $noMatch questions had no match.';
  }

  @override
  String patternsAiSuggest(int count) {
    return 'Suggest types with AI ($count questions)';
  }

  @override
  String patternsAiDone(int suggested, int noMatch) {
    return 'AI suggested $suggested types. $noMatch questions had no match.';
  }

  @override
  String get topicsRulesNote =>
      'Suggestions come from keyword rules (and the AI if you ask). Each one shows why it was made.';

  @override
  String topicSuggestionReason(String reason) {
    return 'Why: $reason';
  }

  @override
  String get repeatsTitle => 'Repeated models';

  @override
  String get repeatsHubMessage =>
      'See which topics and question types came up most often in the papers you imported, so you don\'t miss them.';

  @override
  String get repeatsOpen => 'See repeated models';

  @override
  String get repeatsEmptyTitle => 'No papers yet';

  @override
  String get repeatsEmptyMessage =>
      'Import previous papers. PrepLoop counts how often each topic and question type appears in them.';

  @override
  String get repeatsImportPapers => 'Import papers';

  @override
  String get repeatsNeedsReviewTitle => 'Review topics to count them';

  @override
  String get repeatsNeedsReviewMessage =>
      'Topics are only suggestions so far. Open a paper and accept its suggestions (or approve questions) to count them here.';

  @override
  String get repeatsSimilarTitle => 'Possible repeats across papers';

  @override
  String get repeatsSimilarNote =>
      'Compare the examples and their sources. Only reviewed classifications count toward your topic and pattern totals.';

  @override
  String get repeatSameStem => 'The printed question text matches.';

  @override
  String get repeatPercent =>
      'Possible shared method · multiply the two percentage change factors.';

  @override
  String get repeatStance =>
      'Possible shared method · use passage evidence to infer the author’s position.';

  @override
  String get repeatWording => 'Similar wording after allowing for names, numbers, and OCR errors.';

  @override
  String get tryFreshVariant => 'Practise an unseen example';

  @override
  String get compareMethods => 'Do these use the same method?';

  @override
  String get methodConfirmed => 'Same method';

  @override
  String get differentMethod => 'Different methods';

  @override
  String get regionOcr => 'Read a region with OCR';

  @override
  String get regionHint => 'Drag around the text to read.';

  @override
  String get ocrUnavailable =>
      'The OCR engine or language pack is unavailable. Read the original page or use a PDF with selectable text.';

  @override
  String repeatsBasis(int count) {
    return 'Based on $count of your papers';
  }

  @override
  String repeatsBasisYears(int count, int first, int last) {
    return 'Based on $count of your papers ($first–$last)';
  }

  @override
  String repeatsUndated(int count) {
    return '$count papers have no confirmed date, so they aren\'t in the year counts. Confirm dates on each paper\'s review screen.';
  }

  @override
  String get repeatsReviewedNote =>
      'Counts use questions whose topic or type you have confirmed. Unconfirmed suggestions are shown separately.';

  @override
  String repeatsMostPapersRule(int percent, int min) {
    return '“Seen in most papers” means in at least $percent% of your papers, once you have $min or more.';
  }

  @override
  String repeatsInPapers(int papers, int total, int questions) {
    return 'In $papers of $total papers · $questions questions';
  }

  @override
  String repeatsUnreviewed(int count) {
    return '+$count not yet reviewed';
  }

  @override
  String get repeatsSeenInMost => 'Seen in most papers';

  @override
  String repeatsByYear(String years) {
    return 'By year: $years';
  }

  @override
  String repeatsLastSeen(int year) {
    return 'Last seen: $year';
  }

  @override
  String repeatsInRecent(int count) {
    return 'In $count of the last 3 papers';
  }

  @override
  String get repeatsPractise => 'Practise';

  @override
  String get repeatsPractiseTopic => 'Practise this topic';

  @override
  String repeatsWithoutPattern(int count) {
    return '$count other questions in this topic (no named type)';
  }

  @override
  String get repeatsSimilarUnclassified => 'No topic yet';

  @override
  String repeatsSimilarPapers(int papers, int total) {
    return 'In $papers of $total papers';
  }

  @override
  String get fieldPattern => 'Question type';

  @override
  String get patternNone => 'No type';

  @override
  String get patternSuggested => 'Suggested type. Approving the question confirms it.';

  @override
  String patternsSuggestedCount(int count) {
    return '$count question types suggested';
  }

  @override
  String topicsAcceptedWithPatterns(int topics, int patterns) {
    return '$topics topics and $patterns question types accepted.';
  }

  @override
  String get paperDateTitle => 'When was this paper held?';

  @override
  String get paperDateMissing => 'Not known yet';

  @override
  String get paperDateUnknownConfirmed => 'Date not known';

  @override
  String get paperDateConfirmed => 'Confirmed. Used in year counts.';

  @override
  String get paperDateSuggested => 'Suggested: confirm it to use it in year counts';

  @override
  String get paperDateWhy => 'Set the date to see which years a topic appeared in.';

  @override
  String get paperDateConfirm => 'Confirm';

  @override
  String get paperDateEdit => 'Change';

  @override
  String get paperDateSet => 'Set date';

  @override
  String get paperDateSaved => 'Paper date saved.';

  @override
  String paperShift(int shift) {
    return 'Shift $shift';
  }

  @override
  String get paperYear => 'Year';

  @override
  String get paperShiftLabel => 'Shift';

  @override
  String get paperDateNotKnown => 'Not known';

  @override
  String get paperDatePickDay => 'Pick the day (optional)';

  @override
  String get repeatsYourPapers => 'Your papers';

  @override
  String get repeatsAllLearners => 'All learners';

  @override
  String get radarShareTitle => 'Repeat Radar';

  @override
  String get radarShareSwitch => 'Share my counts with the Repeat Radar';

  @override
  String get radarShareWhat =>
      'Only how many questions of each topic and question type your reviewed papers had, with the paper\'s exam date and shift. Never question text, your papers or your account details. Turning this off removes your counts at once.';

  @override
  String radarShareEligible(int count) {
    return '$count of your papers can join (they need a confirmed date and shift).';
  }

  @override
  String get radarEmptyTitle => 'Not enough shared data yet';

  @override
  String radarEmptyMessage(int min) {
    return 'A paper shift appears here once at least $min learners have reviewed it and their counts agree. Turn on sharing below and confirm your papers\' date and shift to help.';
  }

  @override
  String radarBasis(int shifts) {
    return 'Based on $shifts exam shifts reviewed by learners';
  }

  @override
  String radarBasisYears(int shifts, int first, int last) {
    return 'Based on $shifts exam shifts reviewed by learners ($first–$last)';
  }

  @override
  String radarHowCounted(int min) {
    return 'Each shift counts only when at least $min learners reviewed it, and a number is shown only when their counts agree. One person can\'t change these numbers.';
  }

  @override
  String radarWithheld(int count) {
    return '$count counts are hidden because learners\' numbers didn\'t agree.';
  }

  @override
  String radarMostRule(int percent, int min) {
    return '“In most shifts” means in at least $percent% of the shifts, once there are $min or more.';
  }

  @override
  String radarInShifts(int shifts, int total, int questions) {
    return 'In $shifts of $total shifts · $questions questions';
  }

  @override
  String get radarSeenInMost => 'In most shifts';

  @override
  String radarShiftsByYear(String years) {
    return 'Shifts by year: $years';
  }

  @override
  String get delete => 'Delete';

  @override
  String get examsMore => 'More exams';

  @override
  String get examsOwnGroup => 'My own exams';

  @override
  String get examsSearch => 'Search exams';

  @override
  String get examsNoMatch => 'No exam matches. Create your own below.';

  @override
  String get examsCreateOwn => 'Create my own exam';

  @override
  String get examsCreateOwnHint => 'For any exam not in the list. Only you see it.';

  @override
  String examsDone(int count) {
    return 'Done ($count chosen)';
  }

  @override
  String get examsRename => 'Rename exam';

  @override
  String get examsNameLabel => 'Exam name';

  @override
  String get examsNameHint => 'e.g. Rajasthan Patwari 2026';

  @override
  String get examsInUse => 'Papers, questions or notes still use this exam. Delete them first.';

  @override
  String examsDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get examsDeleteBody =>
      'Its topics are deleted too. Exams still used by papers or notes can\'t be deleted.';

  @override
  String get examsDeleted => 'Exam deleted.';

  @override
  String get examsTitle => 'Exams and topics';

  @override
  String get examsEmptyTitle => 'No exams chosen';

  @override
  String get examsEmptyMessage => 'Choose your exams below, or create your own.';

  @override
  String get examsIntro =>
      'Each exam has its own subjects and topics. PrepLoop uses them to sort the questions in your papers and to show what repeats.';

  @override
  String get examsOwnLabel => 'My own exam (only you see it)';

  @override
  String get examsActions => 'More actions';

  @override
  String get examsManageTile => 'Exams and topics';

  @override
  String get examsManageTileHint => 'Add your own exams, subjects and topics';

  @override
  String get topicsExists => 'This exam already has that topic.';

  @override
  String get topicsDraftNeedsPapers => 'Import at least one paper of this exam first.';

  @override
  String topicsDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get topicsDeleteBody => 'Questions with this topic go back to “no topic”.';

  @override
  String get topicsDraftTitle => 'Draft topics with AI?';

  @override
  String get topicsDraftNotice =>
      'Up to 60 questions from your imported papers of this exam are sent to the AI service to propose subjects and topics. Nothing is saved until you choose which to keep.';

  @override
  String get topicsDraftEmpty => 'The AI proposed no new topics.';

  @override
  String topicsDraftSaved(int count) {
    return '$count topics added.';
  }

  @override
  String topicsScreenTitle(String exam) {
    return '$exam: topics';
  }

  @override
  String get topicsAdd => 'Add topic';

  @override
  String get topicsScreenIntro =>
      'Questions in your papers are matched to these topics by their keywords; you confirm every suggestion. Shared topics come with PrepLoop; your own you can change.';

  @override
  String get topicsDraftAction => 'Draft topics from my papers (AI)';

  @override
  String get topicsEmptyTitle => 'No topics yet';

  @override
  String get topicsEmptyMessage =>
      'Add the subjects and topics of this exam\'s syllabus, e.g. Biology › Cell Biology.';

  @override
  String get topicsOwnLabel => 'Your topic';

  @override
  String get topicsSharedLabel => 'Shared topic';

  @override
  String get topicsEdit => 'Edit topic';

  @override
  String topicsAddTo(String subject) {
    return 'Add a topic to $subject';
  }

  @override
  String get topicsSubjectHint => 'e.g. Biology';

  @override
  String get topicsNameHint => 'e.g. Cell Biology';

  @override
  String get topicsKeywords => 'Keywords (optional)';

  @override
  String get topicsKeywordsHelp =>
      'Words that appear in this topic\'s questions, separated by commas. Without any, the topic\'s name is used.';

  @override
  String topicsDraftLabel(int count, String model) {
    return 'AI suggestion from $count of your questions ($model). Keep only what fits.';
  }

  @override
  String topicsDraftKeep(int count) {
    return 'Add $count topics';
  }

  @override
  String get issueUnrecognisedAnswer => 'Answer isn\'t an option (e.g. typed-in answer)';

  @override
  String sessionCorrectTypedAnswer(String answer) {
    return 'Correct answer: $answer';
  }

  @override
  String get sessionTypedAnswerLabel => 'Your answer';

  @override
  String get sessionTypedAnswerHelp => 'Type the answer, e.g. 12, 2.5 or 3142.';

  @override
  String get sessionTypedAnswerSave => 'Save answer';

  @override
  String resultYourTypedAnswer(String answer) {
    return 'Your answer: $answer';
  }

  @override
  String get fieldAnswerType => 'Answer type';

  @override
  String get answerTypeChoice => 'Options';

  @override
  String get answerTypeTyped => 'Typed answer';

  @override
  String get fieldTypedAnswer => 'Correct typed answer';

  @override
  String get fieldTypedAnswerHelp =>
      'Numbers match by value (2.5 = 2.50, never rounded); other answers must match exactly, ignoring spaces and case.';

  @override
  String sharedBankSource(String source) {
    return 'Shared bank · $source';
  }

  @override
  String get sharedBankReadOnly =>
      'From the shared bank (read-only), shared by the PrepLoop team with permission';

  @override
  String get questionExplanationTitle => 'Explanation';

  @override
  String get practiceIncludeShared => 'Include the shared bank';

  @override
  String get practiceIncludeSharedHint =>
      'Verified questions from papers the PrepLoop team shared (labelled)';

  @override
  String get repeatsSharedBank => 'Shared bank';

  @override
  String get repeatsSharedEmptyTitle => 'No shared papers yet';

  @override
  String get repeatsSharedEmptyMessage =>
      'Papers the PrepLoop team shares, with permission to share them, will appear here.';

  @override
  String repeatsSmallSample(int papers, int min) {
    return 'Small sample: $papers papers. Below $min papers, a topic seen 2 or 3 times can be chance.';
  }

  @override
  String get reviewVerifyClean => 'Verify all clean questions';

  @override
  String get reviewVerifyCleanTitle => 'Verify clean questions?';

  @override
  String get reviewVerifyCleanBody =>
      'Questions with an answer and no open issues are marked verified. Questions that need a look stay for review. You can still edit any question later.';

  @override
  String reviewVerifyCleanDone(int verified, int left) {
    return '$verified verified · $left still need review';
  }

  @override
  String repeatsBasisShared(int count) {
    return 'Based on $count shared papers';
  }

  @override
  String repeatsBasisSharedYears(int count, int first, int last) {
    return 'Based on $count shared papers ($first–$last)';
  }

  @override
  String get offlineSessionNote =>
      'Offline practice: answers are checked on this device and uploaded when you\'re back online.';

  @override
  String get offlineMarkingNote =>
      'Marked on this device: 1 point per correct answer. The server checks it again when it\'s uploaded.';

  @override
  String offlineReady(int count) {
    return '$count questions saved for offline practice';
  }

  @override
  String offlineToUpload(int count) {
    return '$count offline sessions waiting to upload';
  }

  @override
  String get issueOptionLabelUnclear => 'Option number unclear in the scan (check the order)';

  @override
  String get examSwitcherChoose => 'Choose exam';

  @override
  String get examSwitcherTooltip => 'Switch exam';

  @override
  String examSwitcherCurrent(String exam) {
    return 'Current exam: $exam';
  }

  @override
  String get examSwitcherTitle => 'Which exam?';

  @override
  String get examSwitcherHint =>
      'Papers, questions, practice and repeated models show only the exam you choose.';

  @override
  String get examSwitcherManage => 'Add or change exams';

  @override
  String examSwitcherShowing(String exam) {
    return 'Showing $exam';
  }

  @override
  String get suggestionsTitle => 'Suggest a feature';

  @override
  String get suggestionsIntro =>
      'Tell us what would make PrepLoop more useful, or what you\'d rather remove. The PrepLoop team reads every suggestion.';

  @override
  String get suggestionsCardMessage => 'Missing something, or is a feature in your way? Tell us.';

  @override
  String get suggestionsOpen => 'Write a suggestion';

  @override
  String get suggestionKindAdd => 'Add';

  @override
  String get suggestionKindRemove => 'Remove';

  @override
  String get suggestionKindChange => 'Change';

  @override
  String get suggestionKindOther => 'Other';

  @override
  String get suggestionField => 'Your suggestion';

  @override
  String get suggestionHintAdd => 'Which feature should PrepLoop add, and how would it help you?';

  @override
  String get suggestionHintRemove => 'Which feature should be removed, and why?';

  @override
  String get suggestionHintChange => 'What should work differently?';

  @override
  String get suggestionHintOther => 'Anything else you\'d like to tell us';

  @override
  String suggestionTooShort(int count) {
    return 'Write at least $count characters.';
  }

  @override
  String get suggestionSend => 'Send suggestion';

  @override
  String get suggestionPrivacy =>
      'Your suggestion is stored with your account so you can see its status here.';

  @override
  String get suggestionSent => 'Thanks! Your suggestion was sent.';

  @override
  String get suggestionTooMany => 'You\'ve sent many suggestions today. Please try again tomorrow.';

  @override
  String get suggestionOffline =>
      'Can\'t reach the PrepLoop server. Try again when you\'re online.';

  @override
  String get suggestionFailed => 'The suggestion couldn\'t be sent. Please try again.';

  @override
  String get suggestionsMine => 'Your suggestions';

  @override
  String get suggestionsNone => 'You haven\'t sent any suggestions yet.';

  @override
  String get suggestionStatusNew => 'Sent';

  @override
  String get suggestionStatusRead => 'Read by the team';

  @override
  String get suggestionStatusPlanned => 'Planned';

  @override
  String get suggestionStatusDone => 'Done';

  @override
  String get suggestionStatusDeclined => 'Not planned';

  @override
  String get syllabusTitle => 'Syllabus';

  @override
  String get syllabusMessage =>
      'Import the syllabus PDF again to add topics it lists that are missing here.';

  @override
  String get syllabusMissingTitle => 'Add your syllabus';

  @override
  String get syllabusMissingMessage =>
      'Import the exam\'s syllabus PDF: its subjects and topics are added here, each with a box to tick once you\'ve revised it.';

  @override
  String get syllabusImport => 'Import syllabus PDF';

  @override
  String get syllabusNothingFound =>
      'No topics could be read from this PDF. Add them by hand, or try a clearer copy.';

  @override
  String syllabusDraftLabel(int count, int pages) {
    return '$count topics read from the syllabus ($pages pages). Untick anything that isn\'t a topic.';
  }

  @override
  String syllabusUnreadable(int count) {
    return '$count pages were hard to read, so some topics may be missing.';
  }

  @override
  String get syllabusTruncated =>
      'The syllabus lists more topics than one import holds; import the rest separately.';

  @override
  String syllabusPromptTitle(String exam) {
    return 'Add the $exam syllabus first?';
  }

  @override
  String get syllabusPromptMessage =>
      'With the syllabus imported, PrepLoop lists every topic of the exam, sorts your questions into them and lets you tick each topic once revised. You can also add it later in Exams and topics.';

  @override
  String get syllabusPromptSkip => 'Skip for now';

  @override
  String topicsRevisedCount(int done, int total) {
    return '$done of $total topics revised';
  }

  @override
  String get topicRevised => 'Revised';

  @override
  String topicRevisedCheckbox(String topic) {
    return '$topic revised';
  }

  @override
  String get syllabusType => 'Type or paste syllabus';

  @override
  String get syllabusTypeHelp =>
      'No PDF? Write the syllabus here: subjects as headings, topics one per line or separated by commas. PrepLoop picks out the topics for you to check.';

  @override
  String get syllabusTypeField => 'Syllabus';

  @override
  String get syllabusTypeExample =>
      'Quantitative Aptitude:\nPercentage, Ratio, Time and Work\nReasoning:\n- Analogy\n- Coding-Decoding';

  @override
  String get syllabusTypeRead => 'Find topics';

  @override
  String get syllabusTypedNothingFound =>
      'No topics found. Put each topic on its own line, or write \"Subject: topic, topic\".';

  @override
  String syllabusTypedDraftLabel(int count) {
    return '$count topics found in what you wrote. Untick anything that isn\'t a topic.';
  }

  @override
  String get topicsSelect => 'Select';

  @override
  String get topicsSelectAll => 'All';

  @override
  String topicsSelected(int count) {
    return '$count selected';
  }

  @override
  String topicSelectCheckbox(String topic) {
    return 'Select $topic';
  }

  @override
  String topicsRemoveSelected(int count) {
    return 'Remove $count';
  }

  @override
  String topicsRemoveTitle(int count) {
    return 'Remove $count topics?';
  }

  @override
  String get topicsRemoveBody =>
      'Questions in these topics stay in your bank, without a topic. Revision ticks for them are removed.';

  @override
  String topicsRemoved(int count) {
    return '$count topics removed.';
  }

  @override
  String get syllabusTypedName => 'Typed syllabus';

  @override
  String syllabusSectionInfo(int count, String date) {
    return '$count topics · imported $date';
  }

  @override
  String get syllabusRemove => 'Remove this syllabus and its topics';

  @override
  String syllabusRemoveTitle(String name) {
    return 'Remove \"$name\"?';
  }

  @override
  String syllabusRemoveBody(int count) {
    return 'Its $count topics are removed too. Questions in them stay in your bank, without a topic.';
  }

  @override
  String get paperQuestionsTitle => 'Questions from your papers';

  @override
  String paperQuestionsTitleExam(String exam) {
    return 'Questions from your $exam papers';
  }

  @override
  String paperQuestionsCount(int count) {
    return '$count questions match';
  }

  @override
  String paperQuestionsNone(String text) {
    return 'No questions in your imported papers match \"$text\".';
  }

  @override
  String paperQuestionsSeeAll(int count) {
    return 'See all $count';
  }

  @override
  String get paperQuestionsOffline =>
      'Questions can\'t be searched without a connection to the PrepLoop server.';

  @override
  String get webSearchGoogle => 'Search on Google';

  @override
  String get webSearchLearnMore => 'Learn more on Google';

  @override
  String get webSearchOpenFailed => 'Couldn\'t open the browser.';

  @override
  String get quickAnswerTitle => 'Quick AI answer';

  @override
  String get quickAnswerOffer =>
      'Get AI answers from your own papers and notes, like \"10 important topics in history\" or \"summarize this pdf\". Your search and the matching parts of your material are sent to the AI service; a summary sends the whole paper.';

  @override
  String get quickAnswerAsk => 'Ask AI';

  @override
  String get quickAnswerLoading => 'Asking the AI…';

  @override
  String quickAnswerCaution(String model) {
    return 'Written by AI ($model). It can be wrong: check it before relying on it, and use Google for deeper reading.';
  }

  @override
  String get quickAnswerTurnOff => 'Stop automatic AI answers';

  @override
  String get plusTitle => 'PrepLoop Plus';

  @override
  String get plusCardMessage =>
      'AI help on top of free studying: quick answers, explanations and practice questions.';

  @override
  String get plusOpen => 'See PrepLoop Plus';

  @override
  String get plusStatusTitle => 'Your plan';

  @override
  String plusActiveUntil(String date) {
    return 'Plus is active until $date';
  }

  @override
  String get plusInactive => 'Free plan';

  @override
  String get plusTestLabel => 'Test subscription: nothing was paid.';

  @override
  String get plusOperatorLabel => 'Given to you by the PrepLoop team.';

  @override
  String plusStartTest(int days) {
    return 'Start a $days-day test';
  }

  @override
  String get plusTestExplained =>
      'This server is for testing, so you can try Plus for free. Nothing is charged.';

  @override
  String get plusEndTest => 'End test subscription';

  @override
  String get plusNotForSaleYet => 'Plus can\'t be bought yet. It will be offered here soon.';

  @override
  String get plusIncludesTitle => 'What Plus includes';

  @override
  String get plusFeatureQuickAnswers =>
      'Quick AI answers when nothing in your papers matches a search';

  @override
  String get plusFeatureExplanations => 'AI explanations for questions from your papers';

  @override
  String get plusFeatureQuestions => 'AI practice questions on a question or a concept';

  @override
  String get plusFeaturePaperTopics => 'AI topic suggestions for a whole paper';

  @override
  String get plusFeatureTopicDraft => 'AI topic list for an exam from your papers';

  @override
  String plusAllowance(int count) {
    return 'Up to $count AI requests a month.';
  }

  @override
  String plusPurchaseAllowance(int count) {
    return '$count AI actions per purchased access period.';
  }

  @override
  String get plusPurchaseUsageTitle => 'AI use this access period';

  @override
  String plusPurchaseEnds(String date) {
    return 'Access period ends on $date';
  }

  @override
  String get plusAiLabelled => 'Everything AI writes is labelled as AI and can be wrong.';

  @override
  String get plusAiOffOnServer => 'AI isn\'t switched on on this server yet.';

  @override
  String get plusUsageTitle => 'AI use this month';

  @override
  String plusUsage(int used, int allowance) {
    return '$used of $allowance AI requests used';
  }

  @override
  String plusResets(String date) {
    return 'Starts again on $date';
  }

  @override
  String get plusFreeTitle => 'Free for everyone';

  @override
  String get plusFreeMessage =>
      'Importing papers, the question bank, practice, mock tests, revision, reminders and progress stay free.';

  @override
  String get plusLoadFailed => 'Plus details couldn\'t be loaded. Check your connection.';

  @override
  String get plusChangeFailed => 'That didn\'t work. Please try again.';

  @override
  String get searchAnswerTitle => 'AI answer from your material';

  @override
  String get searchAnswerLoading => 'Searching your material…';

  @override
  String get searchAnswerSources => 'Sources';

  @override
  String get searchAnswerUnchecked => 'Not checked by a reviewer';

  @override
  String get searchAnswerNotCovered =>
      'Your material doesn\'t cover this. A general AI answer instead:';

  @override
  String searchAnswerCaution(String model) {
    return 'Written by AI ($model) only from the sources above. It can still be wrong: open a source to check it.';
  }

  @override
  String get aiReadTitle => 'Read with AI';

  @override
  String get aiReadNothingFound =>
      'PrepLoop couldn\'t find questions in this paper. Its layout may be new to PrepLoop. AI can read the pages like a person would.';

  @override
  String get aiReadOffer =>
      'Questions missing or split wrongly? AI can read the pages like a person would.';

  @override
  String get aiReadButton => 'Read with AI';

  @override
  String get aiReadAgain => 'Read again with AI';

  @override
  String get aiReadPrivacy =>
      'The pages of this paper are sent to the AI service. Reviewed questions are kept.';

  @override
  String get aiReadConfirmTitle => 'Read this paper with AI?';

  @override
  String aiReadConfirmBody(int pages) {
    return 'AI will read the $pages pages of this paper (images and text are sent to the AI service). The questions PrepLoop found and you haven\'t reviewed are replaced; questions you verified or rejected are kept. Check every question against the source page before verifying it.';
  }

  @override
  String get aiReadStart => 'Read with AI';

  @override
  String get aiReadQueued => 'Waiting to start…';

  @override
  String aiReadProgress(int done, int total) {
    return 'AI is reading the paper: page $done of $total';
  }

  @override
  String get aiReadFailed => 'AI couldn\'t read this paper. Please try again later.';

  @override
  String aiReadDoneLabel(int count) {
    return '$count questions read by AI';
  }

  @override
  String get aiReadDoneMessage =>
      'AI can misread. Questions whose wording isn\'t on the page, and questions from scanned pages, are flagged: compare them with the source page before verifying.';

  @override
  String get aiReadSuggestedHint =>
      'PrepLoop couldn\'t read this paper\'s layout reliably. Let AI read the pages so you can check the questions.';

  @override
  String get solutionButton => 'Solution';

  @override
  String get solutionStandard => 'Step by step';

  @override
  String get solutionSimple => 'In simple words';

  @override
  String get solutionAiLabel => 'AI-generated solution · not checked';

  @override
  String get solutionNotConfident => 'The AI is not confident this solution is correct.';

  @override
  String get solutionFailed => 'Couldn\'t get a solution. Please try again.';

  @override
  String get questionReadByAi => 'Read by AI';

  @override
  String get issueAiTextMismatch => 'Wording differs from the page';

  @override
  String get issueAiReadUnchecked => 'Read by AI from a scan';

  @override
  String get searchAnswerFromPapers => 'From your papers';

  @override
  String get searchAnswerSimple => 'In simple words (AI)';

  @override
  String conceptsNoResultsPapersAbove(String text) {
    return 'None of your own concepts match \"$text\". Matches from your papers are shown above.';
  }

  @override
  String get answerTypeWritten => 'Written answer';

  @override
  String get fieldModelAnswer => 'Answer (as written in the notes)';

  @override
  String get fieldModelAnswerHelp =>
      'For Q&A notes and interview questions. These are revised as flashcards, not practised as multiple choice.';

  @override
  String get writtenFlashcardsTitle => 'Flashcards from these notes';

  @override
  String writtenFlashcardsMessage(int count) {
    return '$count verified questions have written answers. Revise them as flashcards: question in front, answer behind.';
  }

  @override
  String get writtenFlashcardsButton => 'Make flashcards';

  @override
  String get writtenFlashcardsNeedVerify =>
      'This paper has questions with written answers. Verify them to revise them as flashcards.';

  @override
  String get questionWrittenAnswer => 'Written answer';

  @override
  String get focusStartTitle => 'Start a focus session';

  @override
  String get focusMinutesLabel => 'How long?';

  @override
  String focusMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get focusWhatLabel => 'What will you work on?';

  @override
  String get focusDoRevision => 'Revise flashcards';

  @override
  String get focusDoPractice => 'Practise questions';

  @override
  String get focusDoStudy => 'Read your notes and papers';

  @override
  String get focusTip =>
      'One task only. Silence notifications and keep your phone away. After the session, take a 5-minute break: short breaks help you remember.';

  @override
  String focusBarLeft(String time) {
    return 'Focus · $time left';
  }

  @override
  String get focusEnd => 'End';

  @override
  String get focusEndTitle => 'End this focus session?';

  @override
  String focusEndBody(int minutes) {
    return 'You\'ve focused for $minutes min. That time still counts.';
  }

  @override
  String get focusKeepGoing => 'Keep going';

  @override
  String get focusDoneTitle => 'Focus session complete';

  @override
  String focusDoneBody(int minutes) {
    return 'You focused for $minutes minutes. Take a short break, then come back.';
  }

  @override
  String focusDoneGoal(int done, int goal) {
    return 'Today\'s goal reached: $done of $goal min.';
  }

  @override
  String focusDoneToday(int done, int goal) {
    return 'Today: $done of $goal min.';
  }

  @override
  String focusDoneTodayNoGoal(int done) {
    return 'Today: $done min focused.';
  }

  @override
  String get focusDoneOk => 'Back to studying';

  @override
  String momentumStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-day streak',
      one: '1-day streak',
      zero: 'Start your streak today',
    );
    return '$_temp0';
  }

  @override
  String get momentumStreakRule =>
      'Any practice, revision or focus time counts. One rest day a week keeps a streak going.';

  @override
  String momentumGoal(int done, int goal) {
    return '$done of $goal min focused today';
  }

  @override
  String momentumNoGoal(int done) {
    return '$done min focused today';
  }

  @override
  String get momentumSetGoal => 'Set a daily goal';

  @override
  String momentumAnswered(int count) {
    return '$count questions answered';
  }

  @override
  String momentumReviewed(int count) {
    return '$count cards reviewed';
  }

  @override
  String get momentumStart => 'Start a focus session';

  @override
  String momentumRunning(String time) {
    return 'Focus running · $time left';
  }

  @override
  String get quoteAnother => 'Another';

  @override
  String conceptExamNote(String exam) {
    return 'Saved under $exam. Switch exams from Home.';
  }

  @override
  String importExamNote(String exam) {
    return 'Adds to $exam. To add to another exam, switch exams from Home.';
  }

  @override
  String get examsPreparingFor => 'Exams you\'re preparing for';

  @override
  String get conceptsNoneInTopic => 'No concepts here yet. Add one with the button above.';

  @override
  String get masteryNotStarted => 'Not started';

  @override
  String get masteryLearning => 'Learning';

  @override
  String get masteryPractising => 'Practising';

  @override
  String get masteryStrong => 'Strong';

  @override
  String get masteryMastered => 'Mastered';

  @override
  String masteryLevelLabel(String level) {
    return 'Level: $level';
  }

  @override
  String get masterySyllabusTitle => 'Your syllabus';

  @override
  String get masteryEditSyllabus => 'Edit syllabus';

  @override
  String get masteryAddSyllabus => 'Add syllabus';

  @override
  String get masteryNoSyllabus =>
      'Add your syllabus to see its subjects and topics here, each with your level.';

  @override
  String masterySubjectProgress(int strong, int total) {
    return '$strong of $total strong';
  }

  @override
  String masteryRules(int days, int answers, String strong, int mastered, String masteredPercent) {
    return 'Levels use the last $days days. Learning: under $answers answers. Strong: $strong correct or more. Mastered: $mastered+ answers at $masteredPercent or more, and marked revised.';
  }

  @override
  String get masteryOffline =>
      'Practice results need a connection, so levels use your flashcards and revised marks only.';

  @override
  String masteryNoAnswers(int days) {
    return 'No practice answers in the last $days days';
  }

  @override
  String get masteryNextNotStarted => 'Start with a few practice questions or a concept.';

  @override
  String masteryNextLearning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Answer $count more questions to see your level.',
      one: 'Answer 1 more question to see your level.',
    );
    return '$_temp0';
  }

  @override
  String masteryNextPractising(String percent) {
    return 'Aim for $percent correct, and keep its flashcards remembered.';
  }

  @override
  String masteryNextStrong(int answers, String percent) {
    return 'To master it: $answers+ answers at $percent correct, then mark it revised.';
  }

  @override
  String get masteryNextMastered => 'Mastered. Revise it now and then to keep it.';

  @override
  String get masteryPractise => 'Practise';

  @override
  String get masteryAddConcept => 'Add a concept';

  @override
  String get masteryUpdateFailed => 'Couldn\'t save that. Check your connection and try again.';

  @override
  String get recallOffer => 'Before your break: a 2-minute recall check helps it stick.';

  @override
  String get recallStart => 'Recall check';

  @override
  String get recallTitle => 'Recall check';

  @override
  String get recallWritePrompt =>
      'Without looking at your notes, write down the key points you just studied.';

  @override
  String get recallWriteHint => 'Facts, formulas, steps, examples…';

  @override
  String get recallWhy => 'Pulling it from memory strengthens it more than reading it again.';

  @override
  String get recallInMyHead => 'I recalled it in my head';

  @override
  String get recallCheckNow => 'Compare with my notes';

  @override
  String get recallComparePrompt =>
      'Now open your notes or papers and compare. How much did you remember?';

  @override
  String get recallBack => 'Back';

  @override
  String get recallAlmostAll => 'Almost all';

  @override
  String get recallMost => 'Most of it';

  @override
  String get recallHalf => 'About half';

  @override
  String get recallLittle => 'Only a little';

  @override
  String get recallAdviceAlmostAll =>
      'Strong recall. Revising it again in a few days will keep it.';

  @override
  String get recallAdviceMost =>
      'Good. Add what you missed to your notes; those gaps are what to revise first.';

  @override
  String get recallAdviceHalf =>
      'Normal after a first pass. Re-read only the parts you missed, then recall again tomorrow.';

  @override
  String get recallAdviceLittle =>
      'That\'s useful to know, not a failure: the effort of recalling is what makes it stick. Re-read the material, then try a short recall again.';

  @override
  String get recallSaveHint =>
      'Save your notes as a concept to get them back on the revision schedule.';

  @override
  String get recallSaveConcept => 'Save as a concept';

  @override
  String get recallDone => 'Done';

  @override
  String momentumRecallChecks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recall checks',
      one: '1 recall check',
    );
    return '$_temp0';
  }

  @override
  String get weeklyTitle => 'Weekly review';

  @override
  String weeklyRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get weeklyLastPlan => 'Last time you planned';

  @override
  String get weeklyNumbersTitle => 'Your last 7 days';

  @override
  String get weeklyActiveDays => 'Days you studied';

  @override
  String weeklyOfDays(int count, int total) {
    return '$count of $total';
  }

  @override
  String get weeklyFocus => 'Focus time';

  @override
  String get weeklyAnswered => 'Questions answered';

  @override
  String weeklyAnsweredAccuracy(int answered, String percent) {
    return '$answered · $percent correct';
  }

  @override
  String get weeklyReviews => 'Flashcard reviews';

  @override
  String get weeklyRecall => 'Recall checks';

  @override
  String weeklyBefore(String value) {
    return 'week before: $value';
  }

  @override
  String get weeklyNoData => 'not available';

  @override
  String get weeklyRules =>
      'The last 7 days (today included) compared with the 7 days before. Only what you actually did is counted.';

  @override
  String get weeklyOffline => 'Practice answers need a connection, so they\'re not shown now.';

  @override
  String get weeklyNextTitle => 'Next week';

  @override
  String get weeklyWeakIntro => 'Start with your weakest topics:';

  @override
  String get weeklyNoWeak =>
      'No weak topics so far. Keep practising: topics are judged after 10 answers.';

  @override
  String weeklyDueCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count flashcards due in the next 7 days.',
      one: '1 flashcard due in the next 7 days.',
      zero: 'No flashcards due in the next 7 days.',
    );
    return '$_temp0';
  }

  @override
  String get weeklyReflectTitle => 'Reflect';

  @override
  String get weeklyWentWell => 'What went well this week?';

  @override
  String get weeklyNextWeek => 'What will you do differently next week?';

  @override
  String get weeklyPrivate => 'Saved only on this device. Next week\'s review shows your plan.';

  @override
  String get weeklySave => 'Save';

  @override
  String get weeklySaved => 'Saved. See you next week.';

  @override
  String get weeklyHomeTitle => 'Your weekly review is ready';

  @override
  String get weeklyHomeMessage => 'Two minutes: see your week, choose what\'s next.';

  @override
  String get weeklyHomeOpen => 'Open';

  @override
  String get aiErrorPlusRequired => 'AI features are part of PrepLoop Plus.';

  @override
  String get aiErrorAllowanceUsed => 'You\'ve used the AI requests for your current access period.';

  @override
  String get plusSee => 'See Plus';

  @override
  String get plusPromptSearch =>
      'AI answers from your papers, explained simply, are part of PrepLoop Plus.';

  @override
  String get plusPromptRead => 'Reading papers with AI is part of PrepLoop Plus.';

  @override
  String get plusPromptSolution => 'Step-by-step AI solutions are part of PrepLoop Plus.';

  @override
  String get todayTitle => 'Today';

  @override
  String todayTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things to do',
      one: '1 thing to do',
    );
    return '$_temp0';
  }

  @override
  String get todayNothingPlanned =>
      'Nothing planned yet. Start with some practice questions, or import a paper to practise from.';

  @override
  String get todayImportPaper => 'Import a paper';

  @override
  String get importFindingQuestions => 'Pages read · finding the questions…';

  @override
  String importNeedALook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count need a look',
      one: '1 needs a look',
      zero: 'all look fine',
    );
    return '$_temp0';
  }

  @override
  String importReadyNotice(String file, String result) {
    return '$file is ready: $result';
  }

  @override
  String importFailedNotice(String file) {
    return '$file couldn\'t be read. Open your papers to see why.';
  }

  @override
  String get importReview => 'Review';

  @override
  String get importOpenPapers => 'Open';

  @override
  String importOnHome(String file, String status) {
    return 'Importing $file: $status';
  }

  @override
  String get repeatsKindRepeated => 'Repeated';

  @override
  String get repeatsKindNotRepeated => 'Not repeated';

  @override
  String get notRepeatedWhatTitle => 'What these papers didn\'t ask';

  @override
  String get notRepeatedNotAPrediction =>
      'This only describes the papers counted above. It is not a prediction: a topic that hasn\'t come in these papers can still be asked. With few papers, many topics show up here.';

  @override
  String notRepeatedWithoutTopic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count questions have no topic yet, so some may belong to topics below. Give them topics on each paper\'s review screen.',
      one: '1 question has no topic yet, so it may belong to a topic below. Give it a topic on its paper\'s review screen.',
    );
    return '$_temp0';
  }

  @override
  String notRepeatedNotSeenTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count syllabus topics not seen',
      one: '1 syllabus topic not seen',
      zero: 'Syllabus topics not seen',
    );
    return '$_temp0';
  }

  @override
  String get notRepeatedNoSyllabus =>
      'Add your syllabus to see which of its topics haven\'t come in your papers.';

  @override
  String get notRepeatedAllSeen => 'Every syllabus topic has come at least once in these papers.';

  @override
  String get notRepeatedStudy => 'Study';

  @override
  String notRepeatedOnceTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count topics came in only one paper',
      one: '1 topic came in only one paper',
    );
    return '$_temp0';
  }

  @override
  String get notRepeatedOnceNote =>
      'Asked once and not repeated in the others (reviewed questions only).';

  @override
  String notRepeatedTypesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count question types not seen yet',
      one: '1 question type not seen yet',
    );
    return '$_temp0';
  }

  @override
  String get notRepeatedTypesNote =>
      'Known question types of the topics that did come, which none of these papers used.';

  @override
  String get starterTitle => 'Starter papers';

  @override
  String starterReady(int papers, String exam, int questions) {
    String _temp0 = intl.Intl.pluralLogic(
      papers,
      locale: localeName,
      other: '$papers previous $exam papers are ready to practise: $questions checked questions.',
      one: '1 previous $exam paper is ready to practise: $questions checked questions.',
    );
    return '$_temp0';
  }

  @override
  String get starterPractise => 'Practise';

  @override
  String get starterRepeats => 'Topics that repeat';

  @override
  String starterSeeShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'See $count starter papers',
      one: 'See 1 starter paper',
    );
    return '$_temp0';
  }

  @override
  String starterPapersShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count papers',
      one: '1 paper',
    );
    return '$_temp0';
  }

  @override
  String get learnStartTitle => 'How do you want to start?';

  @override
  String get learnOptionLearn => 'I\'m new to a topic: teach me first';

  @override
  String get learnOptionLearnHint =>
      'A short lesson with key points, a worked example and common mistakes.';

  @override
  String get learnOptionTest => 'I know a topic: test my knowledge';

  @override
  String get learnOptionTestHint => 'Questions that check what you know, with explanations.';

  @override
  String get learnOptionPaper => 'Import a previous year paper';

  @override
  String get learnOptionPaperHint =>
      'Upload a PDF: PrepLoop finds its questions, answers and topics.';

  @override
  String get learnNeedsAi => 'Needs AI help, which isn\'t available right now.';

  @override
  String get learnPlusMessage =>
      'Lessons and knowledge checks use AI, which is part of PrepLoop Plus.';

  @override
  String get learnPickTitle => 'Choose a topic';

  @override
  String get learnPickSyllabus => 'From your syllabus';

  @override
  String get learnPickNoSyllabus => 'Add your syllabus to pick from its topics, or type one below.';

  @override
  String get learnPickTyped => 'Or type a topic';

  @override
  String get learnPickTypedHint => 'e.g. Percentage, Simple interest';

  @override
  String get learnPickGo => 'Continue';

  @override
  String get learnPickSends => 'The topic name is sent to the AI service. Nothing else is shared.';

  @override
  String learnLessonTitle(String topic) {
    return 'Learn: $topic';
  }

  @override
  String get learnLessonLoading => 'Writing your lesson…';

  @override
  String get learnOverview => 'What it is';

  @override
  String get learnKeyPoints => 'Key points';

  @override
  String get learnExample => 'Worked example';

  @override
  String get learnShowAnswer => 'Show the answer';

  @override
  String get learnMistakes => 'Common mistakes';

  @override
  String get learnNotConfident =>
      'The AI wasn\'t sure about this lesson. Check it against your book or notes.';

  @override
  String learnCaution(String model) {
    return 'Written by AI ($model) and not checked by anyone. It can be wrong: check it before relying on it.';
  }

  @override
  String get learnAiLabel => 'AI-generated · not checked';

  @override
  String get learnTestMe => 'Test my knowledge';

  @override
  String get learnSaveConcept => 'Save as a concept';

  @override
  String learnQuizTitle(String topic) {
    return 'Test: $topic';
  }

  @override
  String get learnQuizLoading => 'Writing your questions…';

  @override
  String get learnQuizNote =>
      'AI questions, not from any paper and not checked. They don\'t count toward your progress.';

  @override
  String learnQuizProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String get learnQuizCorrect => 'Correct.';

  @override
  String learnQuizWrong(String option) {
    return 'Not quite. The answer is $option.';
  }

  @override
  String get learnQuizNext => 'Next';

  @override
  String get learnQuizFinish => 'See my result';

  @override
  String learnQuizScore(int correct, int total) {
    return '$correct of $total correct';
  }

  @override
  String get learnQuizKnowsIt =>
      'You know this topic well. Practise questions from papers to keep it strong.';

  @override
  String get learnQuizPartly =>
      'You know parts of it. Read the lesson for the points you missed, then try new questions.';

  @override
  String get learnQuizLearnFirst => 'This topic needs learning first. Start with the lesson.';

  @override
  String learnQuizRules(String knowIt, String partly, int min) {
    return 'Know it: $knowIt or more correct. Partly: $partly or more. Judged only on $min or more questions.';
  }

  @override
  String get learnQuizAgain => 'New questions';

  @override
  String get learnQuizLearn => 'Learn this topic';

  @override
  String get learnQuizDone => 'Done';

  @override
  String get learnTopicLearn => 'Learn';

  @override
  String get learnTopicTest => 'Test me';

  @override
  String get plusFeatureLessons => 'AI lessons and knowledge checks on any topic';

  @override
  String learnConceptSource(String model) {
    return 'AI lesson ($model), not checked';
  }

  @override
  String get learnQuizQuestionLabel => 'AI question · not from a paper';

  @override
  String get learnQuizKeyCaveat =>
      'The AI chose this answer and no one has checked it. If it looks wrong, trust your book.';

  @override
  String get learnQuizTooFew => 'Too few questions to judge this topic. Try new questions.';

  @override
  String paperActionsTitle(String name) {
    return '$name';
  }

  @override
  String get paperSolve => 'Solve this paper';

  @override
  String paperSolveHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions, one at a time: pick an option or type your answer.',
      one: '1 question, one at a time: pick an option or type your answer.',
    );
    return '$_temp0';
  }

  @override
  String get paperSolveNotReady => 'Available once PrepLoop has found this paper\'s questions.';

  @override
  String get paperRead => 'Read this paper';

  @override
  String get paperReadHint => 'See the PDF exactly as you uploaded it.';

  @override
  String get paperReview => 'Review and correct questions';

  @override
  String get paperReviewHint => 'Check and fix what PrepLoop read from the PDF.';

  @override
  String paperReadTitle(String name) {
    return 'Read: $name';
  }

  @override
  String paperPageOf(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get paperPageFailed => 'This page couldn\'t be loaded.';

  @override
  String paperSolveTitle(String name) {
    return 'Solve: $name';
  }

  @override
  String get paperSolveEmpty => 'No questions were found in this paper yet.';

  @override
  String paperSolveProgress(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String paperSolveNumber(int number) {
    return 'Q. $number in the paper';
  }

  @override
  String paperSolveScore(int correct, int answered) {
    return '$correct correct of $answered answered';
  }

  @override
  String get paperSolveUnreviewed =>
      'Read from your PDF automatically and not reviewed yet, so it may contain reading mistakes.';

  @override
  String get paperSolveCorrect => 'Correct.';

  @override
  String paperSolveWrong(String label) {
    return 'Not quite. The answer is ($label).';
  }

  @override
  String get paperSolveNoKey => 'Your paper doesn\'t give the answer to this question.';

  @override
  String get paperSolveTypeAnswer => 'Your answer';

  @override
  String get paperSolveCheck => 'Check';

  @override
  String paperSolveTypedWrong(String answer) {
    return 'Not quite. The paper\'s answer is $answer.';
  }

  @override
  String get paperSolveCheckAi => 'Check with AI';

  @override
  String get paperSolveCheckingAi => 'The AI is checking your answer…';

  @override
  String get paperSolveShowPaperAnswer => 'Show the answer from the paper';

  @override
  String get paperSolvePaperAnswer => 'Answer in your paper';

  @override
  String get paperSolveVerdictCorrect => 'Your answer is correct.';

  @override
  String get paperSolveVerdictPartly => 'Your answer is partly right.';

  @override
  String get paperSolveVerdictIncorrect => 'Your answer is not right.';

  @override
  String get paperSolveIdeal => 'A good answer';

  @override
  String get paperSolvePaperAgrees => 'The AI\'s answer matches the one in your paper.';

  @override
  String get paperSolvePaperDiffers =>
      'The AI\'s answer differs from the one in your paper. Check your book or notes.';

  @override
  String get paperSolveNotConfident => 'The AI wasn\'t sure about this one.';

  @override
  String paperSolveAiCaution(String model) {
    return 'Checked by AI ($model), not by a person. It can be wrong.';
  }

  @override
  String get paperSolveExplanation => 'Explanation';

  @override
  String paperSolveUnmarked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count not marked (no answer key)',
      one: '1 not marked (no answer key)',
    );
    return '$_temp0';
  }

  @override
  String get paperSolveNoOptions =>
      'This question\'s options weren\'t read from your PDF, so it can\'t be answered here. Fix it on the paper\'s review screen.';

  @override
  String get paperSolveAiNoFigures =>
      'This question depends on a figure, so AI can\'t check the answer.';

  @override
  String get conceptAiLabelKept =>
      'Made from an AI lesson: it always stays labelled as AI-generated.';

  @override
  String topicSecondsPerAnswer(String seconds) {
    return '$seconds s per answer';
  }

  @override
  String topicRepeatedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions wrong more than once',
      one: '1 question wrong more than once',
    );
    return '$_temp0';
  }

  @override
  String get reasonOftenForgotten => 'often forgotten';

  @override
  String get reasonRepeatedMistakes => 'the same mistakes again';

  @override
  String get reasonSlower => 'slower than your usual pace';

  @override
  String planRefreshTitle(String topic) {
    return 'Refresh $topic';
  }

  @override
  String reasonNotPractisedFor(int days) {
    return 'Not practised for $days days';
  }

  @override
  String progressRulesMore(int mistakes, String factor, int timed, int days) {
    return 'A topic is also weak with $mistakes or more questions answered wrong in two sessions, or when its answers take $factor times your usual time (after $timed timed answers). A topic not practised for $days days is suggested for a refresh.';
  }

  @override
  String get readinessTitle => 'Readiness';

  @override
  String readinessCoverage(int practised, int topics) {
    return '$practised of $topics syllabus topics practised';
  }

  @override
  String readinessStrong(int strong) {
    return '$strong strong or mastered';
  }

  @override
  String readinessSubject(int practised, int topics, int strong) {
    return '$practised/$topics practised · $strong strong';
  }

  @override
  String get readinessNoSyllabus =>
      'Add your syllabus topics to see how much of the syllabus you have covered.';

  @override
  String get readinessEvidenceTitle => 'Evidence so far';

  @override
  String readinessRecent(int answers, int days, String percent) {
    return '$answers answers in the last $days days, $percent correct';
  }

  @override
  String readinessNoRecent(int days) {
    return 'No practice answers in the last $days days.';
  }

  @override
  String get readinessOffline => 'Practice evidence needs a connection.';

  @override
  String readinessMocks(int count, int days, String score, String max, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mock tests',
      one: '1 mock test',
    );
    return '$_temp0 in the last $days days; latest: $score of $max on $date';
  }

  @override
  String get readinessNoMock => 'No mock test submitted yet.';

  @override
  String get readinessNotPrediction =>
      'This shows what you have covered and what your answers show so far. It is not a prediction of your result.';

  @override
  String get settingsAppLanguage => 'App';

  @override
  String get settingsContentLanguage => 'Papers, syllabus and notes';

  @override
  String get settingsContentLanguageHint =>
      'Chosen first when you add a paper, syllabus or note; you can still pick another each time.';

  @override
  String get settingsAiLanguage => 'AI lessons and checks';

  @override
  String get settingsAiLanguageHint => 'AI explanations are written in their question\'s language.';

  @override
  String get languageSameAsApp => 'Same as app';

  @override
  String get mockSectionsIndicative =>
      'the notice gives this section split as indicative; real papers may vary';

  @override
  String studyTopicsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count topics from your papers',
      one: '1 topic from your papers',
    );
    return '$_temp0';
  }

  @override
  String studyTopicsFewer(int found, int requested) {
    return 'Your papers cover $found of the $requested topics you asked for.';
  }

  @override
  String get studyTopicsNote =>
      'Ordered by how much your papers cover each topic. This is not a prediction of the exam.';

  @override
  String get studyNotConfident =>
      'The AI wasn\'t sure about parts of this: the text may be unclear or the papers may disagree.';

  @override
  String studyCaution(String model) {
    return 'Written by AI ($model) from your papers. It can still be wrong: open a source to check it.';
  }

  @override
  String studySourcePage(int page) {
    return 'Page $page';
  }

  @override
  String get studyChoosePaper => 'Which paper should be summarised?';

  @override
  String get studyNoPapers => 'Import a paper first, then ask for its summary.';

  @override
  String paperSummaryHeading(String name) {
    return 'Summary of $name';
  }

  @override
  String paperSummaryTitle(String name) {
    return 'Summary: $name';
  }

  @override
  String paperSummaryPartial(int read, int total) {
    return 'This paper is too long to read in full: this covers its first $read of $total pages with text.';
  }

  @override
  String get paperSummaryLoading => 'Reading the whole paper. This can take a minute…';

  @override
  String get paperSummaryNoText =>
      'No readable text was found in this paper, so it can\'t be summarised.';

  @override
  String get paperSummarize => 'Summarize this paper';

  @override
  String get paperSummarizeHint =>
      'The whole paper in 10-15 simple points. Its text is sent to the AI service.';

  @override
  String get ladderTitle => 'Challenge Ladder';

  @override
  String get ladderTagline => '5 questions. Each one harder. How high can you climb?';

  @override
  String ladderBest(int step, String topic) {
    return 'Your best: step $step in $topic';
  }

  @override
  String get ladderAnyTopic => 'Any topic';

  @override
  String get ladderPickTopic => 'Choose a topic';

  @override
  String get ladderSearchTopics => 'Search topics';

  @override
  String ladderTopicPapers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count of your papers',
      one: 'in 1 of your papers',
    );
    return '$_temp0';
  }

  @override
  String get ladderHonestNote =>
      'Practice questions written by AI from the patterns in your papers. Not past-paper questions, and not a prediction of the exam.';

  @override
  String get ladderWebOnly =>
      'You have no reviewed questions on this topic yet, so these questions will come from web references only.';

  @override
  String get ladderStart => 'Start climbing';

  @override
  String get ladderConsentTitle => 'Before you start';

  @override
  String get ladderConsentBody =>
      'Questions from your imported papers are sent to an AI service to create practice questions. The topic name is also used in a web search.';

  @override
  String get ladderConsentYes => 'Continue';

  @override
  String get ladderConsentNo => 'Not now';

  @override
  String get ladderWriting => 'Building your ladder…';

  @override
  String get ladderWritingHint =>
      'Each question is written, then solved separately to check its answer.';

  @override
  String ladderStepLabel(int step, String difficulty) {
    return 'Step $step · $difficulty';
  }

  @override
  String ladderStepOf(int step, int total, String difficulty) {
    return 'Step $step of $total · $difficulty';
  }

  @override
  String get ladderEasy => 'Easy';

  @override
  String get ladderMedium => 'Medium';

  @override
  String get ladderMediumHard => 'Medium-hard';

  @override
  String get ladderHard => 'Hard';

  @override
  String get ladderExtremeHard => 'Extreme hard';

  @override
  String ladderBasisPapers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pattern seen in $count of your papers',
      one: 'Pattern seen in 1 of your papers',
    );
    return '$_temp0';
  }

  @override
  String get ladderBasisWeb => 'Pattern from web references';

  @override
  String ladderBasisBoth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pattern seen in $count of your papers and web references',
      one: 'Pattern seen in 1 of your papers and web references',
    );
    return '$_temp0';
  }

  @override
  String ladderFromPapers(String paper) {
    return 'From your papers · $paper';
  }

  @override
  String ladderTimer(int seconds) {
    return 'Timer (target $seconds s)';
  }

  @override
  String ladderTimerRunning(int elapsed, int seconds) {
    return '$elapsed s of $seconds s';
  }

  @override
  String get ladderRight => 'Right';

  @override
  String get ladderWrong => 'Wrong';

  @override
  String get ladderSolution => 'Solution';

  @override
  String get ladderShortcut => 'Shortcut';

  @override
  String get ladderNext => 'Next step';

  @override
  String get ladderSeeResults => 'See results';

  @override
  String get ladderResultsTitle => 'Your climb';

  @override
  String ladderScore(int correct, int total) {
    return '$correct of $total right';
  }

  @override
  String ladderTime(int minutes, int seconds) {
    return 'Time: $minutes min $seconds s';
  }

  @override
  String get ladderPartlyRight => 'Partly right';

  @override
  String ladderMarks(String marks, String possible) {
    return 'Marks: $marks of $possible';
  }

  @override
  String get ladderCorrectAnswer => 'Correct answer';

  @override
  String get descriptiveTitle => 'Written answers';

  @override
  String get descriptiveTagline =>
      'Five questions on a topic, each asking for more, with estimated marks.';

  @override
  String get descriptiveNoTopics => 'Add topics to this exam first.';

  @override
  String get descriptiveIntro =>
      'You\'ll answer five practice questions, from a short definition up to a case or critical evaluation. Each one is written by AI and checked against its own marking points.';

  @override
  String get descriptivePrivacy =>
      'Your answers, any photo you add and example questions from your papers go to the AI service. Photos aren\'t stored.';

  @override
  String get descriptiveEstimateLabel => 'Estimated marks from AI feedback, not an official grade.';

  @override
  String get descriptiveStart => 'Start writing';

  @override
  String get descriptiveWriting => 'Writing the question and checking its marking points…';

  @override
  String get descriptiveMarking =>
      'Marking your answer. It\'s marked more than once, so this can take a minute.';

  @override
  String descriptiveStepOf(int step, int total, String level) {
    return 'Question $step of $total: $level';
  }

  @override
  String descriptiveMarksAndLength(String marks, int words) {
    return '$marks marks · about $words words (PrepLoop\'s suggestion, not an exam rule)';
  }

  @override
  String get descriptiveAiQuestion => 'AI-generated practice question, not from an official paper.';

  @override
  String get descriptiveYourAnswer => 'Your answer';

  @override
  String get descriptiveFromPhoto => 'Read from a photo';

  @override
  String get descriptiveReadingPhoto => 'Reading the photo…';

  @override
  String get descriptiveCheckPhoto =>
      'Check this against your page and correct it before sending. Your corrected text is what gets marked.';

  @override
  String get descriptivePhotoUnclear =>
      'Some of the writing was hard to read. [?] marks what couldn\'t be read.';

  @override
  String get descriptiveSubmit => 'Mark my answer';

  @override
  String descriptiveMarks(String marks, String possible) {
    return '$marks of $possible marks';
  }

  @override
  String descriptiveRange(String low, String high) {
    return 'The markings differed, from $low to $high. This is the middle one.';
  }

  @override
  String descriptiveWordCount(int words) {
    return 'Your answer: $words words';
  }

  @override
  String get descriptiveByPoint => 'Marks by point';

  @override
  String get descriptiveMissing => 'What was missing';

  @override
  String descriptiveStructure(String text) {
    return 'Structure: $text';
  }

  @override
  String descriptiveRelevance(String text) {
    return 'Relevance: $text';
  }

  @override
  String descriptiveLength(String text) {
    return 'Length: $text';
  }

  @override
  String get descriptiveModelAnswer => 'Model answer (AI-generated)';

  @override
  String get descriptiveTryAgain => 'Try again';

  @override
  String get descriptivePlusMessage => 'Written answers are part of PrepLoop Plus.';

  @override
  String get descriptiveLevelDefine => 'Define or list';

  @override
  String get descriptiveLevelShort => 'Short explanation';

  @override
  String get descriptiveLevelFull => 'Full explanation';

  @override
  String get descriptiveLevelAnalyse => 'Analyse or compare';

  @override
  String get descriptiveLevelCase => 'Case study or critical evaluation';

  @override
  String descriptiveUsePapers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Use questions from my papers ($count)',
      one: 'Use 1 question from my papers',
    );
    return '$_temp0';
  }

  @override
  String descriptiveFromPaper(String paper) {
    return 'From your paper: $paper';
  }

  @override
  String get descriptiveLevelPaper => 'From your paper';

  @override
  String get descriptiveAnswerFromPaper => 'Answer printed in your paper';

  @override
  String get descriptiveRubricNote =>
      'Marking points drafted by AI, not the exam\'s official scheme.';

  @override
  String get progressCombinedTitle => 'Across your exams';

  @override
  String progressCombinedExam(String exam, int correct, int answered) {
    return '$exam: $correct of $answered';
  }

  @override
  String progressCombinedTotal(int correct, int answered) {
    return '$correct of $answered';
  }

  @override
  String get formatInteger => 'Whole number';

  @override
  String get formatWholeNumber => 'The whole number';

  @override
  String get formatDecimals => 'Decimal places';

  @override
  String get formatDecimalsHint =>
      'Only if the paper states it. Answers count if right when truncated or rounded to this many places.';

  @override
  String get answerKeyTitle => 'Official answer key';

  @override
  String get answerKeyNoStage => 'No official key';

  @override
  String get answerKeyProvisional => 'Provisional key';

  @override
  String get answerKeyFinal => 'Final key';

  @override
  String get answerKeyOne => 'One answer';

  @override
  String get answerKeySeveral => 'Several answers accepted';

  @override
  String get answerKeyDropped => 'Dropped: marks to everyone';

  @override
  String get answerKeyChooseOption => 'Choose the answer';

  @override
  String get answerKeyPickTwo => 'Choose at least two accepted answers.';

  @override
  String get answerKeyFinalNote => 'A final key marks every attempt at this question again.';

  @override
  String get answerKeySave => 'Save the key';

  @override
  String answerKeyRemarked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Saved. $count attempts marked again.',
      one: 'Saved. 1 attempt marked again.',
    );
    return '$_temp0';
  }

  @override
  String get sessionKeyDropped => 'Dropped in the official key: everyone gets the marks.';

  @override
  String sessionKeySeveral(String answers) {
    return 'The official key accepts more than one answer: $answers.';
  }

  @override
  String get sessionKeyChanged => 'This answer changed in the final key.';

  @override
  String get resultRemarked => 'Marked again with the final answer key.';

  @override
  String get ladderCleared => 'Cleared';

  @override
  String get ladderMissed => 'Missed';

  @override
  String get ladderByModel => 'By question type';

  @override
  String ladderModelScore(String name, int right, int all) {
    return '$name: $right of $all';
  }

  @override
  String get ladderMore => 'Test me more';

  @override
  String get ladderAnother => 'Try another topic';

  @override
  String get ladderPlusMessage => 'Challenge Ladder is part of PrepLoop Plus.';

  @override
  String get ladderAiOff => 'AI isn\'t available right now, so a ladder can\'t be built.';

  @override
  String get ladderNoConnection => 'You seem to be offline, or the AI service can\'t be reached.';

  @override
  String get ladderPractiseReal => 'Practise real questions from your papers';

  @override
  String get onboardingPreparingTitle => 'What are you preparing for?';

  @override
  String get onboardingPreparingHint => 'Choose one or more, or create your own.';

  @override
  String get onboardingCustomExam => 'Custom exam';

  @override
  String get examBuilderTitle => 'Custom exam';

  @override
  String get examBuilderIntro =>
      'Only the name is needed. Add the rest from your exam\'s official notice. What you enter stays yours and is never shown as official.';

  @override
  String get examBuilderBody => 'Conducting body (optional)';

  @override
  String get examBuilderKind => 'Question style';

  @override
  String get examKindMcq => 'Multiple choice';

  @override
  String get examKindDescriptive => 'Written answers';

  @override
  String get examKindMixed => 'Both';

  @override
  String get examBuilderOptions => 'Options per question';

  @override
  String get examBuilderOptionsVary => 'Varies';

  @override
  String get examBuilderLanguages => 'Languages of the paper';

  @override
  String get examBuilderDates => 'Exam dates';

  @override
  String get examBuilderAddDate => 'Add a date';

  @override
  String get examBuilderStages => 'Stages';

  @override
  String get examBuilderStagesHint => 'For example, a preliminary and a main paper.';

  @override
  String get examBuilderAddStage => 'Add a stage';

  @override
  String get examBuilderStageName => 'Stage name';

  @override
  String get examBuilderMinutes => 'Minutes';

  @override
  String get examBuilderMinutesOptional => 'Minutes (optional)';

  @override
  String get examBuilderMarksCorrect => 'Marks for a correct answer';

  @override
  String get examBuilderMarksWrong => 'Marks off for a wrong answer';

  @override
  String get examBuilderSections => 'Sections';

  @override
  String get examBuilderSectionName => 'Section name';

  @override
  String get examBuilderQuestions => 'Questions';

  @override
  String get examBuilderCutoff => 'Cutoff (optional)';

  @override
  String get examBuilderAddSection => 'Add a section';

  @override
  String get examBuilderNeeded => 'Needed';

  @override
  String get examBuilderNumber => 'Enter a number';

  @override
  String get examBuilderSave => 'Create exam';

  @override
  String get notRepeatedDropped => 'Dropped from the current syllabus';

  @override
  String syllabusTreeTitle(String exam) {
    return '$exam syllabus';
  }

  @override
  String get syllabusTreeTooltip => 'Syllabus tree';

  @override
  String syllabusFromYear(String year) {
    return 'from $year';
  }

  @override
  String get syllabusInForce => 'In force';

  @override
  String get syllabusYours => 'Yours';

  @override
  String get syllabusBuiltIn => 'Built-in';

  @override
  String get syllabusEmpty =>
      'This exam has no syllabus yet. Build one by hand, or add topics from a PDF on the topics screen.';

  @override
  String get syllabusNoConnection => 'The syllabus can\'t be loaded right now.';

  @override
  String get syllabusBuild => 'Build a syllabus';

  @override
  String get syllabusBuildName => 'Name';

  @override
  String get syllabusBuildYear => 'Effective year (optional)';

  @override
  String get syllabusBuildOutline => 'Outline';

  @override
  String get syllabusBuildHint =>
      'One item per line. Start a line with two more spaces to put it under the one above.';

  @override
  String get syllabusDelete => 'Delete this syllabus';

  @override
  String get syllabusAcrossExams => 'Same topics across your exams';

  @override
  String syllabusAcrossAll(int correct, int answered) {
    return 'All exams: $correct of $answered correct';
  }

  @override
  String syllabusAcrossCount(int correct, int answered) {
    return '$correct of $answered correct';
  }

  @override
  String get sessionChooseAllThatApply => 'Choose every correct option.';

  @override
  String get sessionMatchChoose => 'Choose';

  @override
  String get sessionOrderHelp => 'Put these in the right order.';

  @override
  String get sessionOrderUp => 'Move up';

  @override
  String get sessionOrderDown => 'Move down';

  @override
  String get resultYourFullAnswer => 'You answered';

  @override
  String get formatTitle => 'Question format';

  @override
  String get formatSingleCorrect => 'One correct option';

  @override
  String get formatAssertionReason => 'Assertion and reason';

  @override
  String get formatStatement => 'Statement based';

  @override
  String get formatTrueFalse => 'True or false';

  @override
  String get formatMultipleCorrect => 'Several correct options';

  @override
  String get formatNumeric => 'Numerical answer';

  @override
  String get formatFillBlank => 'Fill in the blank';

  @override
  String get formatMatch => 'Match the following';

  @override
  String get formatOrdering => 'Put in order';

  @override
  String get formatNumericHint =>
      'Give a value, with a tolerance if the paper allows one, or a range.';

  @override
  String get formatValue => 'Value';

  @override
  String get formatTolerance => 'Tolerance';

  @override
  String get formatRangeFrom => 'From';

  @override
  String get formatRangeTo => 'To';

  @override
  String get formatAccepted => 'Accepted answers';

  @override
  String get formatOnePerLine => 'One per line.';

  @override
  String get formatPairs => 'Pairs';

  @override
  String get formatPairsHint => 'One pair per line, written as: left = right';

  @override
  String get formatOrderItems => 'Items';

  @override
  String get formatOrderHint => 'One per line, in the correct order.';

  @override
  String get formatMarks => 'Marks';

  @override
  String get formatWordLimit => 'Word limit';

  @override
  String get formatChoiceGroup => 'Choice group';

  @override
  String get formatIncomplete => 'Fill in the answer first.';

  @override
  String get formatSave => 'Save format';

  @override
  String get paperDetailsTitle => 'Paper details and answer key';

  @override
  String get paperDetailsHint => 'Stage, session, set, or a separate key';

  @override
  String get paperStage => 'Stage';

  @override
  String get paperSession => 'Session';

  @override
  String get paperSetCode => 'Set';

  @override
  String get paperOtherSetsTitle => 'Could be the same paper';

  @override
  String get paperOtherSetsNote =>
      'These hold the same questions. If one is another set of this paper, mark it so it counts once. Nothing changes until you do.';

  @override
  String paperOtherSetsShare(int percent) {
    return '$percent% of the questions match';
  }

  @override
  String get paperMarkAsSet => 'Same paper';

  @override
  String get paperMarkedAsSet => 'Marked as the same paper';

  @override
  String get paperKeyTitle => 'Separate answer key';

  @override
  String get paperKeyNote =>
      'This only fills in missing answers. An answer already set stays as it is.';

  @override
  String get paperKeyPaste => 'Paste the key';

  @override
  String get paperKeyApply => 'Apply key';

  @override
  String get paperKeyPdf => 'Choose a PDF';

  @override
  String paperKeyApplied(int count) {
    return '$count answers filled in';
  }

  @override
  String paperKeyAgreed(int count) {
    return '$count already matched';
  }

  @override
  String paperKeyConflicts(int count) {
    return '$count differ from the answer already set: flagged, not changed';
  }

  @override
  String paperKeyUnmatched(String numbers) {
    return 'No such question: $numbers';
  }

  @override
  String get paperKeyAmbiguous =>
      'Question numbers repeat in this paper, so the key can\'t be matched. Set these answers in review.';

  @override
  String paperKeyWithoutAnswer(int count) {
    return '$count questions still have no answer';
  }

  @override
  String get paperSolvePracticeOnly => 'This kind of question is answered in practice, not here.';

  @override
  String get repeatsNameTitle => 'These look alike. Name this type?';

  @override
  String repeatsNameNote(int papers, String topic) {
    return 'Worded alike in $papers papers under $topic, with no model yet.';
  }

  @override
  String get repeatsNameAction => 'Name it';

  @override
  String get repeatsByMarks => 'Rank by marks';

  @override
  String repeatsMarks(String marks) {
    return '$marks marks';
  }

  @override
  String repeatsInSessions(int sessions, int total, int questions) {
    return 'In $sessions of $total sessions · $questions questions';
  }

  @override
  String get repeatsSessionsNote =>
      'This exam is counted by session: papers of the same sitting count once.';

  @override
  String modelsTitle(String topic) {
    return 'Models in $topic';
  }

  @override
  String get modelsManage => 'Manage models';

  @override
  String get modelsAdd => 'Add a model';

  @override
  String get modelsName => 'Model name';

  @override
  String get modelsRename => 'Rename';

  @override
  String get modelsMerge => 'Merge';

  @override
  String modelsMergeInto(String name) {
    return 'Merge $name into';
  }

  @override
  String get modelsActions => 'Model actions';

  @override
  String get modelsEmpty => 'This topic has no models yet.';

  @override
  String get modelsDefaultsNote =>
      'For written answers, add the usual answer formats: define, short note, compare and others.';

  @override
  String get modelsAddDefaults => 'Add answer formats';

  @override
  String get sessionOriginalLanguage => 'As printed';

  @override
  String resultCutoffCleared(String cutoff) {
    return 'Cutoff $cutoff: reached';
  }

  @override
  String resultCutoffMissed(String cutoff) {
    return 'Cutoff $cutoff: not reached';
  }

  @override
  String get libraryTitle => 'Question library';

  @override
  String get libraryHubMessage =>
      'Questions reviewed by PrepLoop. Search them or save a chapter for offline practice.';

  @override
  String get libraryOpen => 'Open the library';

  @override
  String get librarySearchHint => 'Search the library';

  @override
  String get libraryFilterChapter => 'Chapter';

  @override
  String get libraryFilterTopic => 'Topic';

  @override
  String get libraryFilterModel => 'Model';

  @override
  String get libraryFilterFormat => 'Format';

  @override
  String get libraryFilterYear => 'Year';

  @override
  String get libraryFilterLevel => 'Difficulty';

  @override
  String get libraryLevelEasy => 'Easy';

  @override
  String get libraryLevelMedium => 'Medium';

  @override
  String get libraryLevelHard => 'Hard';

  @override
  String get libraryEmpty => 'No library questions match this yet.';

  @override
  String get libraryFailed => 'Couldn\'t reach the library. Check your connection and try again.';

  @override
  String get libraryPictured => 'Printed as a picture. Open it to see the question.';

  @override
  String get libraryOfflineTitle => 'Chapters for offline practice';

  @override
  String get libraryNoPacks => 'No chapters to save for this exam yet.';

  @override
  String libraryPackCount(int count) {
    return '$count questions';
  }

  @override
  String get librarySave => 'Save';

  @override
  String get libraryUpdate => 'Update';

  @override
  String get librarySaved => 'Saved';

  @override
  String get librarySourceOfficial => 'Previous year paper';

  @override
  String get librarySourceExpert => 'Written for PrepLoop';

  @override
  String get librarySourceAi => 'AI-written, checked by reviewers';

  @override
  String sessionPercentRight(int percent) {
    return '$percent% got this right';
  }

  @override
  String get chaptersTitle => 'Chapters by shift';

  @override
  String get chaptersOpen => 'See chapters by shift';

  @override
  String chaptersBasis(int shifts, int questions) {
    return '$shifts shifts counted · $questions reviewed questions';
  }

  @override
  String get chaptersNote => 'Counted from reviewed questions in these papers. Not a prediction.';

  @override
  String chaptersSmallSample(int shifts) {
    return 'Only $shifts shifts counted: a small sample.';
  }

  @override
  String chaptersUnreviewed(int count) {
    return '$count questions not reviewed yet are left out.';
  }

  @override
  String get chaptersEmpty => 'No reviewed questions to count yet.';

  @override
  String get chaptersFailed => 'Couldn\'t load the chapters. Check your connection and try again.';

  @override
  String chaptersAppeared(int shifts, int total) {
    return 'Appeared in $shifts of $total shifts';
  }

  @override
  String chaptersYear(String year, int percent, int shifts, int total) {
    return '$year: $percent% of questions · $shifts of $total shifts';
  }

  @override
  String chaptersSession(String session, int shifts, int total) {
    return '$session: $shifts of $total shifts';
  }

  @override
  String get chaptersSharedTitle => 'Chapters shared by your exams';

  @override
  String chaptersSharedExam(String exam, int shifts, int total) {
    return '$exam: $shifts of $total shifts';
  }

  @override
  String get chaptersHintsTitle => 'Same idea across shifts';

  @override
  String get chaptersHintsNote => 'AI hint: not checked, and not part of any count here.';

  @override
  String chaptersHintShifts(String topic, int shifts) {
    return '$topic · $shifts shifts';
  }

  @override
  String chaptersHintQuestion(int number) {
    return 'Question $number';
  }

  @override
  String get ladderFromLibrary => 'From PrepLoop\'s question library';

  @override
  String ladderChecked(int solves) {
    return 'Checked: $solves independent solves agreed';
  }

  @override
  String ladderCheckedRecalculated(int solves) {
    return 'Checked: $solves independent solves agreed and the answer was recalculated';
  }

  @override
  String get cbtSaveAndNext => 'Save & Next';

  @override
  String get cbtMarkAndNext => 'Mark for Review & Next';

  @override
  String get cbtClear => 'Clear Response';

  @override
  String get cbtNotVisited => 'Not visited';

  @override
  String get cbtNotAnswered => 'Not answered';

  @override
  String get cbtAnswered => 'Answered';

  @override
  String get cbtMarked => 'Marked for review';

  @override
  String get cbtAnsweredMarked => 'Answered and marked for review (will be evaluated)';

  @override
  String get cbtNotSaved => 'This answer couldn\'t be saved. Try again.';

  @override
  String cbtQuestionStatus(int number, String status) {
    return 'Question $number, $status';
  }

  @override
  String get mockSectional => 'Practise one section';

  @override
  String mockSectionalMessage(String section) {
    return '$section only, on its share of the paper\'s time. This isn\'t how the exam is timed.';
  }

  @override
  String get analysisTitle => 'How this test went';

  @override
  String get analysisHistory => 'Your attempts at this paper';

  @override
  String get analysisThisTest => 'this test';

  @override
  String get analysisChapters => 'By chapter';

  @override
  String analysisCounts(int correct, int wrong, int left) {
    return '$correct right, $wrong wrong, $left left';
  }

  @override
  String analysisAccuracy(int percent) {
    return '$percent% of attempted';
  }

  @override
  String get analysisTimes => 'Time and marks per question';

  @override
  String analysisQuestion(int number) {
    return 'Question $number';
  }

  @override
  String get analysisUnattempted => 'Not attempted';

  @override
  String get analysisDropped => 'Dropped';

  @override
  String analysisPercentile(int percent, int accounts) {
    return 'Among $accounts PrepLoop learners who took this paper, you scored higher than $percent% of their first attempts. Not an exam rank.';
  }

  @override
  String get plusWebLabel => 'Paid on the website. It doesn\'t renew by itself.';

  @override
  String plusWebPrice(String price, int days) {
    return '$price for $days days';
  }

  @override
  String plusWebPay(String provider) {
    return 'Pay with $provider';
  }

  @override
  String plusWebPayMore(int days, String provider) {
    return 'Add $days days with $provider';
  }

  @override
  String plusWebTerms(int days, String provider) {
    return 'One payment gives $days days of Plus. Nothing renews or is charged again. If you already have Plus, the days are added after it ends. $provider takes the payment; PrepLoop never sees your card or bank details.';
  }

  @override
  String get plusWebTestPayments => 'Test payments: no real money is taken on this server.';

  @override
  String get plusWebPayFailed => 'The payment page could not be opened. Try again.';

  @override
  String get webPayChecking => 'Checking your payment…';

  @override
  String webPayPaid(String date) {
    return 'Thank you! PrepLoop Plus is on until $date.';
  }

  @override
  String get webPayPending =>
      'Your payment is still being confirmed. Plus starts as soon as it is.';

  @override
  String get webPayFailed =>
      'The payment did not go through. If money left your account, your bank returns it.';

  @override
  String get webPayRefunded => 'This payment was refunded, so it gives no Plus time.';

  @override
  String get webPayNotFoundYet =>
      'No completed payment for this order yet. If you paid, check again in a few minutes.';

  @override
  String get webPayNoOrder => 'No payment to check. Start again from PrepLoop Plus.';

  @override
  String get webPayTestPayment => 'Test payment: no real money was taken.';

  @override
  String get webPayCheckFailed => 'PrepLoop could not reach the server just now; still trying.';

  @override
  String get webPayCheckAgain => 'Check again';

  @override
  String get webPayBackToPlus => 'Back to PrepLoop Plus';

  @override
  String ladderFreeToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Free today: $count ladders without PrepLoop Plus (one round of 5 questions each).',
      one: 'Free today: 1 ladder without PrepLoop Plus (one round of 5 questions).',
    );
    return '$_temp0';
  }

  @override
  String ladderFreeUsed(String time) {
    return 'You\'ve used today\'s free ladder. The next one is free from $time. With PrepLoop Plus you can climb any time.';
  }

  @override
  String get ladderMorePlus => 'More rounds are part of PrepLoop Plus.';

  @override
  String get samplePapersTry => 'Try sample papers';

  @override
  String get samplePapersExplained =>
      'Two practice papers made up by PrepLoop, so you can try solving, reviewing and repeated models before you import your own. They are not real exam papers.';

  @override
  String get samplePapersAdded => 'Sample papers added. They are being read now.';

  @override
  String get samplePapersFailed => 'Sample papers could not be added. Try again.';

  @override
  String get samplePaperLabel => 'Sample · made up by PrepLoop, not a real exam paper';

  @override
  String get paperSourcesButton => 'Get papers';

  @override
  String get paperSourcesTitle => 'Official places to get papers';

  @override
  String get paperSourcesHint =>
      'These pages open in your browser. Download a paper there, then import it here with Import PDF.';

  @override
  String paperSourcesChecked(String publisher, String date) {
    return '$publisher · checked $date';
  }

  @override
  String get paperSourcesOpenFailed => 'The page could not be opened.';

  @override
  String get revisionAddWrong => 'Add questions I get wrong';

  @override
  String get revisionAddWrongHint =>
      'After practice and mock tests, verified paper questions you answered wrong become revision cards (each question once).';

  @override
  String get solveAddWrong => 'Add wrong answers to revision';

  @override
  String get mistakeAsk => 'Why did it go wrong? (optional)';

  @override
  String get mistakeDidntKnow => 'Didn\'t know';

  @override
  String get mistakeCalculation => 'Calculation slip';

  @override
  String get mistakeMisread => 'Misread';

  @override
  String get mistakeTime => 'Ran out of time';

  @override
  String get mistakeGuessed => 'Guessed';

  @override
  String get mistakeTipDidntKnow =>
      'Learn it before practising it: read your notes or a concept card on the topic, then try a few easy questions on it.';

  @override
  String get mistakeTipCalculation =>
      'Write each step down, keep units and signs in view, and check the last line before choosing an option.';

  @override
  String get mistakeTipMisread =>
      'Read the last line of the question twice, and watch for words like NOT, EXCEPT and \"which of the following\".';

  @override
  String get mistakeTipTime =>
      'In a timed test, leave a question that takes too long and come back to it. Practise the slow question types against the clock.';

  @override
  String get mistakeTipGuessed =>
      'Rule out the options you know are wrong before guessing, and put these questions on your revision list.';

  @override
  String mistakeTopReason(String reason, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count answers',
      one: '1 answer',
    );
    return 'Most common reason this week: $reason ($_temp0)';
  }

  @override
  String get mistakeTipTitle => 'Tip';

  @override
  String mistakeReasonsByTopic(String reasons) {
    return 'Why answers went wrong: $reasons';
  }

  @override
  String get speedTitle => 'Speed by question type';

  @override
  String speedTargetFormat(String seconds, String format) {
    return 'Target: $seconds s a question, from the verified format ($format).';
  }

  @override
  String speedTargetOwn(String seconds) {
    return 'Your own target: $seconds s a question (this exam has no verified format).';
  }

  @override
  String get speedNoTarget =>
      'This exam has no verified format, so there is no target time. You can set your own.';

  @override
  String get speedSetOwn => 'Set my target';

  @override
  String get speedChangeOwn => 'Change my target';

  @override
  String get speedOwnField => 'Seconds per question';

  @override
  String get speedOwnInvalid => 'Enter a number from 5 to 600.';

  @override
  String speedTypeLine(String accuracy, int answered) {
    return '$accuracy right of $answered';
  }

  @override
  String speedSeconds(String seconds) {
    return '$seconds s a question';
  }

  @override
  String speedSlow(int count) {
    return '$count right but slow';
  }

  @override
  String get speedDrill => 'Timed drill';

  @override
  String speedRules(String factor) {
    return 'Right but slow = a right answer that took more than $factor times the target. Only answers with a recorded time count; questions without a question type are left out.';
  }

  @override
  String get speedEmpty => 'Practise questions that have a question type to see your speed here.';

  @override
  String drillTimeLeft(int seconds, int target) {
    return '$seconds s left of $target s';
  }

  @override
  String drillOverTime(int target) {
    return 'Over the $target s target';
  }

  @override
  String get printedNote =>
      'Shown as printed in the paper: its text didn\'t read correctly from the PDF.';

  @override
  String get printedShowText => 'Show the text as read';

  @override
  String get printedHideText => 'Hide the text';

  @override
  String get reviewEditText => 'Edit the question text';

  @override
  String resultWrongNotRevised(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count wrong answers were not added to revision: their questions aren\'t reviewed yet, so their answer keys may be wrong. Review them (Approve) in Imported papers, and they are added the next time you get them wrong.',
      one: '1 wrong answer was not added to revision: its question isn\'t reviewed yet, so its answer key may be wrong. Review it (Approve) in Imported papers, and it is added the next time you get it wrong.',
    );
    return '$_temp0';
  }

  @override
  String get compTitle => 'Compensatory time';

  @override
  String get compSwitch => 'Compensatory time applies to me';

  @override
  String get compHint =>
      'For candidates with disabilities who are entitled to it under the exam\'s notice. You declare it yourself: it is kept only on this device and never sent to PrepLoop except as extra minutes for a mock. Mocks add it only when the paper\'s verified notice states a rule.';

  @override
  String compMock(int minutes, String reference) {
    return '+$minutes min per hour compensatory time ($reference)';
  }

  @override
  String get compMockNone => 'This paper\'s notice states no compensatory time, so none is added.';

  @override
  String compSession(int minutes) {
    return 'Includes $minutes min compensatory time';
  }

  @override
  String get issuePossiblyMultipleCorrect =>
      'May have more than one correct option: set its format and answers';

  @override
  String get ladderNoTopics =>
      'This exam has no topics yet. Add its topics (or its syllabus) first, then pick one here.';

  @override
  String get ladderNoTopicMatch => 'No topic matches your search.';

  @override
  String get ladderAddTopics => 'Add topics';

  @override
  String get ladderChoiceTopics => 'Topics';

  @override
  String get ladderChoicePapers => 'My papers';

  @override
  String get ladderChoiceAi => 'AI only';

  @override
  String get ladderAllPapers => 'All my papers';

  @override
  String get ladderAllPapersHint => '5 questions picked at random from all of this exam\'s papers';

  @override
  String ladderPaperCounts(int questions, int reviewed) {
    String _temp0 = intl.Intl.pluralLogic(
      questions,
      locale: localeName,
      other: '$questions questions',
      one: '1 question',
    );
    return '$_temp0 · $reviewed reviewed';
  }

  @override
  String get ladderNoPapers =>
      'No imported paper of this exam has questions the ladder can read as text yet. Import a paper, or check its questions in review.';

  @override
  String get ladderTypedLabel => 'Topic';

  @override
  String get ladderTypedHint => 'For example: Mixtures and alligation';

  @override
  String get ladderTypedStart => 'Start the ladder';

  @override
  String get ladderTypedNote =>
      'No topic list or paper needed: the AI writes the questions from web references on what you typed. They are AI-generated practice questions, each checked, never from an official paper.';

  @override
  String get ladderPaperNote =>
      '5 questions from your papers are picked at random as examples (reviewed ones first). The AI writes new questions like them, each harder and each checked; your paper\'s questions are not asked as they are.';

  @override
  String get ladderUnreviewedSeeds =>
      'Some example questions from your papers aren\'t reviewed yet, so they may contain reading mistakes.';

  @override
  String mockWeekly(String week) {
    return 'This week\'s fixed paper · $week';
  }

  @override
  String get mockWeeklyMessage =>
      'This week\'s fixed paper: everyone who takes it this week gets the same questions from the shared bank, so scores can be compared. Only your first attempt counts toward the percentile.';

  @override
  String analysisPercentileWaiting(int needed, int accounts) {
    return 'A percentile appears once $needed learners who chose to compare have taken this paper ($accounts so far).';
  }

  @override
  String get analysisPercentileOptIn =>
      'Turn on \"Compare scores on fixed papers\" in Settings to see how you did among PrepLoop learners who took this paper.';

  @override
  String get percentileTitle => 'Compare scores on fixed papers';

  @override
  String get percentileSwitch => 'Compare my scores';

  @override
  String percentileHint(int min) {
    return 'Only for the weekly fixed paper, which every learner takes identically. Your first attempt\'s score is counted among learners who chose to compare, and a percentile appears once $min of them have taken a paper. Never an exam rank; no answers or account details are shared.';
  }

  @override
  String get percentileOffline => 'Can\'t reach the PrepLoop server to show this choice.';

  @override
  String get percentileSaveFailed => 'Couldn\'t save this choice. Try again.';

  @override
  String get snapTitle => 'Snap a question';

  @override
  String get snapIntro =>
      'Choose a photo of a printed question. PrepLoop reads its text and looks for it in your papers, your questions and your concepts. The photo isn\'t kept.';

  @override
  String get snapChoose => 'Choose a photo';

  @override
  String get snapAnother => 'Choose another photo';

  @override
  String get snapUnsure =>
      'The photo was hard to read, so the text below may have misread words. Correct it and search again.';

  @override
  String get snapReadText => 'Text read from the photo';

  @override
  String get snapSearchAgain => 'Search again';

  @override
  String get snapMatches => 'Found in your material';

  @override
  String get snapNoMatches => 'Nothing like it in your papers or concepts yet.';

  @override
  String get snapPageAsRead => 'Page text as read from the page, not checked.';

  @override
  String get snapAsk => 'Ask from my material';

  @override
  String get snapOffline => 'Can\'t reach the PrepLoop server. Try again when you\'re online.';

  @override
  String get snapTooLarge => 'This photo is too large. Try a smaller one.';

  @override
  String get snapNoOcr => 'Reading photos isn\'t available on this server.';

  @override
  String get snapUnreadable =>
      'No text could be read from this photo. Try a sharper, well-lit photo of the question.';

  @override
  String get caTitle => 'Current affairs';

  @override
  String get caIntro =>
      'Paste news text or choose a PDF you have. AI drafts revision cards from it, each with the words it comes from. You approve each card before it is saved; approved cards are tagged Current affairs with the month and go on your revision schedule. PrepLoop doesn\'t fetch web pages.';

  @override
  String get caPaste => 'Paste text';

  @override
  String get caPdf => 'A PDF';

  @override
  String get caPasteLabel => 'News or current affairs text';

  @override
  String get caDraft => 'Draft cards';

  @override
  String get caChoosePdf => 'Choose a PDF';

  @override
  String get caDraftsTitle => 'Drafted cards';

  @override
  String get caAiLabel => 'AI-generated from your material. Check each card before approving it.';

  @override
  String get caNoText => 'No text could be read from this file.';

  @override
  String get caNoCards => 'No clear facts were found to make cards from.';

  @override
  String get caLeftOut => 'The material was long, so only its start was read.';

  @override
  String caDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count drafts were left out: their quotes aren\'t in your material.',
      one: '1 draft was left out: its quote isn\'t in your material.',
    );
    return '$_temp0';
  }

  @override
  String caSourceLine(String source, String quote) {
    return 'From $source: \"$quote\"';
  }

  @override
  String get caApprove => 'Approve';

  @override
  String get caSkip => 'Skip';

  @override
  String get caSaved => 'Saved to your concepts and revision schedule';

  @override
  String get caSkipped => 'Skipped';

  @override
  String get caSaveFailed => 'Couldn\'t save this card. Try again.';

  @override
  String get snapTake => 'Take a photo';

  @override
  String get issuePassageRangeUnclear =>
      'Linked to the passage above: the directions name fewer questions than the passage says it has. Check it belongs to it';
}
