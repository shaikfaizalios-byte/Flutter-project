// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'PrepLoop';

  @override
  String get navHome => 'होम';

  @override
  String get navStudy => 'अध्ययन';

  @override
  String get navPractice => 'अभ्यास';

  @override
  String get navProgress => 'प्रगति';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get navFeaturesTitle => 'सुविधाएँ';

  @override
  String get homeShortcutsTitle => 'सीधे यहाँ जाएँ';

  @override
  String get homeHeadline => 'आपका अध्ययन चक्र';

  @override
  String get homeTodayTitle => 'आज मुझे क्या पढ़ना चाहिए?';

  @override
  String get homeTodayEmpty =>
      'अभी कोई अध्ययन योजना नहीं है। कॉन्सेप्ट जोड़ने या प्रश्न-पत्र आयात करने के बाद आज के सुझाए गए कार्य यहाँ दिखेंगे।';

  @override
  String get homeWeakTitle => 'मैं किन विषयों में कमज़ोर हूँ?';

  @override
  String get homeWeakEmpty =>
      'अभी पर्याप्त अभ्यास डेटा नहीं है। किसी विषय में पर्याप्त प्रश्न हल करने के बाद ही कमज़ोर विषय पहचाने जाते हैं।';

  @override
  String get homeUpcomingTitle => 'आगे क्या है?';

  @override
  String get homeUpcomingEmpty => 'कोई दोहराव या लक्ष्य निर्धारित नहीं है।';

  @override
  String get studyTitle => 'अध्ययन';

  @override
  String get findPdfText => 'PDF में टेक्स्ट खोजें';

  @override
  String get currentFieldText => 'मौजूदा टेक्स्ट';

  @override
  String get useRegionText => 'यह टेक्स्ट चुनें';

  @override
  String get noPdfPageMatches => 'किसी भी पेज पर यह टेक्स्ट नहीं मिला।';

  @override
  String get conceptsSearchHint => 'कॉन्सेप्ट खोजें';

  @override
  String get conceptsEmptyTitle => 'अभी कोई कॉन्सेप्ट नहीं है';

  @override
  String get conceptsEmptyMessage =>
      'जिन विषयों और नोट्स को आप पढ़ रहे हैं, उन्हें जोड़ें। ये इसी डिवाइस पर सहेजे जाते हैं और ऑफ़लाइन भी काम करते हैं।';

  @override
  String conceptsNoResults(String query) {
    return '\"$query\" से मेल खाता कोई कॉन्सेप्ट नहीं मिला।';
  }

  @override
  String get conceptsLoadError => 'आपके कॉन्सेप्ट लोड नहीं हो सके।';

  @override
  String get conceptsAdd => 'कॉन्सेप्ट जोड़ें';

  @override
  String get conceptArchive => 'संग्रहित करें';

  @override
  String get conceptArchived => 'कॉन्सेप्ट संग्रहित किया गया';

  @override
  String get conceptSaved => 'कॉन्सेप्ट सहेजा गया';

  @override
  String get undo => 'पूर्ववत करें';

  @override
  String conceptOptions(String title) {
    return '$title के विकल्प';
  }

  @override
  String get conceptFormTitle => 'नया कॉन्सेप्ट';

  @override
  String get fieldExam => 'परीक्षा';

  @override
  String get studyPdf => 'PDF से पढ़ें';

  @override
  String get recallPrompt => 'आप क्या याद रखना चाहते हैं?';

  @override
  String get prepareExam => 'परीक्षा की तैयारी करें';

  @override
  String get personalTimer => 'अभ्यास के लिए आपकी समय सीमा';

  @override
  String get noTimeLimit => 'समय सीमा नहीं';

  @override
  String personalMinutes(int count) {
    return '$count मिनट';
  }

  @override
  String get readStudyText => 'निकाला गया पाठ पढ़ें';

  @override
  String get studyCollection => 'पाठ्यक्रम या संग्रह';

  @override
  String get figuresFromSourceText => 'इस पृष्ठ पर पाठ का स्थान देखें';

  @override
  String get inspectPage => 'इस पाठ का मिलान ऊपर दिए गए मूल पृष्ठ से करें।';

  @override
  String get fieldTitle => 'शीर्षक';

  @override
  String get fieldSubject => 'विषय';

  @override
  String get fieldSubjectHint => 'जैसे: मात्रात्मक अभियोग्यता';

  @override
  String get fieldTopic => 'टॉपिक';

  @override
  String get fieldTopicHint => 'जैसे: प्रतिशत';

  @override
  String get fieldSubtopic => 'उप-टॉपिक (वैकल्पिक)';

  @override
  String get fieldContentLanguage => 'सामग्री की भाषा';

  @override
  String get fieldTags => 'टैग (वैकल्पिक)';

  @override
  String get fieldTagsHint => 'टैग को कॉमा से अलग करें';

  @override
  String get fieldSourceReference => 'स्रोत (वैकल्पिक)';

  @override
  String get fieldSourceReferenceHint => 'जैसे: पुस्तक, पृष्ठ या प्रश्न-पत्र';

  @override
  String get fieldNotes => 'नोट्स (वैकल्पिक)';

  @override
  String get save => 'सहेजें';

  @override
  String get saveFailed => 'कॉन्सेप्ट सहेजा नहीं जा सका। कृपया फिर से कोशिश करें।';

  @override
  String get validationRequired => 'यह फ़ील्ड आवश्यक है।';

  @override
  String validationTooLong(int max) {
    return 'कृपया इसे $max अक्षरों या उससे कम में लिखें।';
  }

  @override
  String validationTooManyTags(int max) {
    return 'अधिकतम $max टैग का उपयोग करें।';
  }

  @override
  String get practiceTitle => 'अभ्यास';

  @override
  String get practiceEmptyTitle => 'अभ्यास सत्र';

  @override
  String get practiceEmptyMessage =>
      'प्रश्न उपलब्ध होने पर विषय-वार अभ्यास और समयबद्ध मॉक टेस्ट यहाँ दिखेंगे। यह अनुभाग आगामी अपडेट में उपलब्ध होगा।';

  @override
  String get progressTitle => 'प्रगति';

  @override
  String get progressEmptyTitle => 'अभी कोई प्रगति डेटा नहीं है';

  @override
  String get progressEmptyMessage =>
      'अभ्यास शुरू करने के बाद आपकी सटीकता और दोहराव का इतिहास यहाँ दिखेगा।';

  @override
  String get settingsTitle => 'प्रोफ़ाइल और सेटिंग्स';

  @override
  String get settingsLanguage => 'ऐप की भाषा';

  @override
  String get languageSystem => 'सिस्टम';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get settingsTheme => 'थीम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get settingsServer => 'सर्वर कनेक्शन';

  @override
  String get serverChecking => 'जाँच हो रही है…';

  @override
  String serverOnline(String version) {
    return 'कनेक्टेड · API $version';
  }

  @override
  String get serverOffline => 'PrepLoop सर्वर से संपर्क नहीं हो पा रहा है।';

  @override
  String get serverOfflineHint => 'ऑफ़लाइन काम करने वाली सुविधाएँ प्रभावित नहीं होतीं।';

  @override
  String get retry => 'फिर से कोशिश करें';

  @override
  String get settingsAbout => 'जानकारी';

  @override
  String aboutBuild(String appName, String flavor) {
    return '$appName · $flavor बिल्ड';
  }

  @override
  String get notFoundTitle => 'पेज नहीं मिला';

  @override
  String get goHome => 'होम पर जाएँ';

  @override
  String onboardingStep(int step, int total) {
    return 'चरण $step / $total';
  }

  @override
  String get onboardingSkipSetup => 'सेटअप छोड़ें';

  @override
  String get back => 'पीछे';

  @override
  String get next => 'आगे';

  @override
  String get onboardingFinish => 'पढ़ाई शुरू करें';

  @override
  String get onboardingWelcomeTitle => 'PrepLoop में आपका स्वागत है';

  @override
  String get onboardingWelcomeBody =>
      'आइए आपकी तैयारी सेट करें। हर चरण वैकल्पिक है, और आप बाद में प्रोफ़ाइल में अपने उत्तर बदल सकते हैं। आपके उत्तर इसी डिवाइस पर सहेजे जाते हैं।';

  @override
  String get onboardingExamTitle => 'आप किस परीक्षा की तैयारी कर रहे हैं?';

  @override
  String get onboardingExamHint => 'एक या दोनों चुनें।';

  @override
  String get onboardingDateTitle => 'आपकी परीक्षा कब है?';

  @override
  String get onboardingDateHint =>
      'अगर आपको तारीख पता है, तो PrepLoop उलटी गिनती दिखाएगा। आप इसे छोड़ सकते हैं।';

  @override
  String get onboardingDailyTitle => 'आप रोज़ कितना समय पढ़ाई कर सकते हैं?';

  @override
  String get onboardingDailyHint =>
      'व्यावहारिक समय चुनें। कभी-कभार लंबी पढ़ाई से बेहतर है रोज़ थोड़ा पढ़ना।';

  @override
  String get onboardingReminderTitle => 'PrepLoop आपको पढ़ाई की याद कब दिलाए?';

  @override
  String get onboardingReminderHint =>
      'प्रोफ़ाइल में रोज़ का रिमाइंडर चालू करें। PrepLoop सूचना की अनुमति तभी माँगेगा।';

  @override
  String get chooseDate => 'तारीख चुनें';

  @override
  String get chooseTime => 'समय चुनें';

  @override
  String get clear => 'हटाएँ';

  @override
  String get notSet => 'सेट नहीं';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get done => 'हो गया';

  @override
  String durationMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String durationHours(int hours) {
    return '$hours घंटे';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours घंटे $minutes मिनट';
  }

  @override
  String get settingsStudyPlan => 'अध्ययन योजना';

  @override
  String get fieldExams => 'परीक्षाएँ';

  @override
  String get examsNotChosen => 'नहीं चुनी गई';

  @override
  String get fieldExamDate => 'परीक्षा की तारीख';

  @override
  String get fieldDailyStudy => 'रोज़ाना पढ़ाई का समय';

  @override
  String get fieldReminder => 'रिमाइंडर का समय';

  @override
  String get settingsLicences => 'ओपन-सोर्स लाइसेंस';

  @override
  String get homeChooseExamTitle => 'अपनी परीक्षा चुनें';

  @override
  String get homeChooseExamMessage =>
      'PrepLoop को अपने अनुसार बनाने के लिए वे परीक्षाएँ चुनें जिनकी आप तैयारी कर रहे हैं।';

  @override
  String get homeChooseExamAction => 'परीक्षा चुनें';

  @override
  String homeExamCountdown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन बाकी',
      one: '1 दिन बाकी',
      zero: 'आपकी परीक्षा आज है',
    );
    return '$_temp0';
  }

  @override
  String get homeExamPassed =>
      'आपकी परीक्षा की तारीख बीत चुकी है। आप इसे प्रोफ़ाइल में बदल सकते हैं।';

  @override
  String homeExamOn(String date) {
    return 'परीक्षा की तारीख: $date';
  }

  @override
  String homeConceptCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपके $count कॉन्सेप्ट सहेजे गए हैं।',
      one: 'आपका 1 कॉन्सेप्ट सहेजा गया है।',
      zero: 'आपने अभी तक कोई कॉन्सेप्ट नहीं जोड़ा है।',
    );
    return '$_temp0';
  }

  @override
  String homeDailyGoal(String duration) {
    return 'रोज़ाना पढ़ाई का लक्ष्य: $duration';
  }

  @override
  String get homeOpenConcepts => 'कॉन्सेप्ट खोलें';

  @override
  String get homeSetExamDate => 'उलटी गिनती देखने के लिए प्रोफ़ाइल में परीक्षा की तारीख सेट करें।';

  @override
  String get conceptDetailsTitle => 'कॉन्सेप्ट';

  @override
  String get conceptEdit => 'संपादित करें';

  @override
  String get conceptEditTitle => 'कॉन्सेप्ट संपादित करें';

  @override
  String get conceptUnarchive => 'वापस लाएँ';

  @override
  String get conceptRestored => 'कॉन्सेप्ट वापस लाया गया';

  @override
  String get conceptDelete => 'हटाएँ';

  @override
  String get conceptDeleteTitle => 'यह कॉन्सेप्ट हटाएँ?';

  @override
  String conceptDeleteMessage(String title) {
    return '\"$title\" इस डिवाइस से हमेशा के लिए हटा दिया जाएगा। इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get conceptDeleted => 'कॉन्सेप्ट हटाया गया';

  @override
  String get conceptNotFound => 'यह कॉन्सेप्ट अब मौजूद नहीं है।';

  @override
  String get conceptLoadError => 'यह कॉन्सेप्ट लोड नहीं हो सका।';

  @override
  String get conceptArchivedBanner => 'यह कॉन्सेप्ट संग्रहित है और आपकी मुख्य सूची में नहीं दिखता।';

  @override
  String conceptCreatedOn(String date) {
    return 'बनाया गया $date';
  }

  @override
  String conceptUpdatedOn(String date) {
    return 'अपडेट किया गया $date';
  }

  @override
  String get conceptMoreActions => 'और विकल्प';

  @override
  String get filterExam => 'परीक्षा';

  @override
  String get filterSubject => 'विषय';

  @override
  String get filterTopic => 'टॉपिक';

  @override
  String get filterAll => 'सभी';

  @override
  String get filterArchived => 'संग्रहित';

  @override
  String get filterClear => 'फ़िल्टर हटाएँ';

  @override
  String filterBy(String label) {
    return '$label से फ़िल्टर करें';
  }

  @override
  String get conceptsNoFilterResults => 'इन फ़िल्टर से मेल खाता कोई कॉन्सेप्ट नहीं मिला।';

  @override
  String get conceptsArchivedEmpty => 'कोई संग्रहित कॉन्सेप्ट नहीं है।';

  @override
  String get documentsTitle => 'आयात किए गए प्रश्न-पत्र';

  @override
  String get documentsImport => 'PDF आयात करें';

  @override
  String get documentsEmptyTitle => 'अभी कोई प्रश्न-पत्र आयात नहीं किया गया';

  @override
  String get documentsEmptyMessage =>
      'पिछले वर्षों के प्रश्न-पत्र या अध्ययन PDF आयात करें। PrepLoop हर पृष्ठ का टेक्स्ट पढ़ता है और जिन पृष्ठों को वह भरोसे से नहीं पढ़ पाता, उन्हें जाँच के लिए चिह्नित करता है।';

  @override
  String get documentsOfflineTitle => 'PrepLoop सर्वर से संपर्क नहीं हो पा रहा है';

  @override
  String get documentsOfflineMessage =>
      'प्रश्न-पत्र आयात करने के लिए इंटरनेट कनेक्शन चाहिए। आपके कॉन्सेप्ट ऑफ़लाइन भी काम करते हैं।';

  @override
  String get documentsLoadError => 'आपके आयात किए गए प्रश्न-पत्र लोड नहीं हो सके।';

  @override
  String get documentStatusQueued => 'प्रोसेस होने की प्रतीक्षा में';

  @override
  String documentStatusProcessing(int done, int total) {
    return 'पृष्ठ $done / $total पढ़ा जा रहा है';
  }

  @override
  String get documentStatusCompleted => 'तैयार';

  @override
  String get documentStatusFailed => 'प्रोसेसिंग विफल रही';

  @override
  String documentPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पृष्ठ',
      one: '1 पृष्ठ',
    );
    return '$_temp0';
  }

  @override
  String documentNeedsReview(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पृष्ठों की जाँच ज़रूरी है',
      one: '1 पृष्ठ की जाँच ज़रूरी है',
    );
    return '$_temp0';
  }

  @override
  String get documentErrorTimeout => 'इस दस्तावेज़ को प्रोसेस करने में बहुत समय लगा।';

  @override
  String get documentErrorSourceMissing => 'मूल फ़ाइल अब उपलब्ध नहीं है।';

  @override
  String get documentErrorGeneric => 'इस दस्तावेज़ को पढ़ते समय कुछ गड़बड़ हो गई।';

  @override
  String documentOptions(String filename) {
    return '$filename के विकल्प';
  }

  @override
  String get documentDeleteTitle => 'यह प्रश्न-पत्र हटाएँ?';

  @override
  String documentDeleteMessage(String filename) {
    return '\"$filename\" और उससे निकाला गया टेक्स्ट सर्वर से हमेशा के लिए हटा दिया जाएगा।';
  }

  @override
  String get documentDeleted => 'प्रश्न-पत्र हटाया गया';

  @override
  String importSheetTitle(String filename) {
    return '\"$filename\" आयात करें';
  }

  @override
  String get importUpload => 'अपलोड करें';

  @override
  String importUploading(String filename) {
    return '$filename अपलोड हो रहा है…';
  }

  @override
  String get importDone => 'अपलोड पूरा हुआ। प्रोसेसिंग शुरू हो गई है।';

  @override
  String get uploadErrorTooLarge => 'यह फ़ाइल अनुमत आकार से बड़ी है।';

  @override
  String get uploadErrorNotPdf => 'केवल PDF फ़ाइलें आयात की जा सकती हैं।';

  @override
  String get uploadErrorEncrypted =>
      'यह PDF पासवर्ड से सुरक्षित है। पासवर्ड हटाकर फिर से कोशिश करें।';

  @override
  String get uploadErrorInvalid => 'यह फ़ाइल खराब है या मान्य PDF नहीं है।';

  @override
  String get uploadErrorTooManyPages => 'इस PDF में बहुत अधिक पृष्ठ हैं।';

  @override
  String get uploadErrorEmpty => 'यह फ़ाइल खाली है।';

  @override
  String get uploadErrorRateLimited =>
      'आपने हाल ही में कई फ़ाइलें अपलोड की हैं। कृपया कुछ देर बाद फिर से कोशिश करें।';

  @override
  String get uploadErrorOffline => 'अपलोड नहीं हो सका: सर्वर से कनेक्शन नहीं है।';

  @override
  String get uploadErrorGeneric => 'अपलोड विफल रहा। कृपया फिर से कोशिश करें।';

  @override
  String get issueMissingAnswer => 'उत्तर नहीं मिला';

  @override
  String get issueIncompleteOptions => 'विकल्प अधूरे हैं';

  @override
  String get issueEmptyOption => 'एक विकल्प खाली है';

  @override
  String get issueDuplicateNumber => 'प्रश्न संख्या दोहराई गई है';

  @override
  String get issueAmbiguousBoundary => 'प्रश्न की सीमा स्पष्ट नहीं है';

  @override
  String get issueImageDependent => 'मूल चित्र की आवश्यकता है';

  @override
  String get issueRepeatedOptionLabels => 'अतिरिक्त विकल्प मिले (संभवतः दूसरी भाषा में)';

  @override
  String get issueAnswerNotInOptions => 'उत्तर विकल्पों से मेल नहीं खाता';

  @override
  String get issueConflictingAnswers => 'अलग-अलग उत्तर मिले';

  @override
  String get issueSourcePageNeedsReview => 'स्रोत पृष्ठ पढ़ने में कठिन था';

  @override
  String get issueNoQuestionsFound => 'कोई प्रश्न नहीं मिला';

  @override
  String get issueNumberingGaps => 'कुछ प्रश्न संख्याएँ गायब हैं';

  @override
  String get issueAnswerKeyUnmatched =>
      'उत्तर कुंजी में ऐसी संख्याएँ हैं जो प्रश्न-पत्र में नहीं हैं';

  @override
  String get issueAnswerKeyAmbiguous =>
      'हर खंड में क्रमांक फिर से शुरू होता है, इसलिए उत्तर जाँच के दौरान सेट करें';

  @override
  String get issueCountMismatch => 'प्रश्नों की संख्या आधिकारिक प्रारूप से अलग है';

  @override
  String get issueSectionCountMismatch => 'किसी खंड की संख्या आधिकारिक प्रारूप से अलग है';

  @override
  String get issueOther => 'जाँच ज़रूरी है';

  @override
  String get reviewTitle => 'प्रश्नों की जाँच';

  @override
  String get reviewQuestions => 'प्रश्नों की जाँच करें';

  @override
  String reviewSummaryVerified(int count) {
    return '$count सत्यापित';
  }

  @override
  String reviewSummaryAttention(int count) {
    return '$count पर ध्यान ज़रूरी';
  }

  @override
  String reviewSummaryMissingAnswers(int count) {
    return '$count बिना उत्तर के';
  }

  @override
  String reviewFormat(String name) {
    return 'प्रारूप: $name';
  }

  @override
  String get reviewFormatUnknown =>
      'कोई सत्यापित प्रारूप जुड़ा नहीं है, इसलिए प्रश्न-संख्या की जाँच नहीं होती।';

  @override
  String get reviewReparse => 'फिर से पार्स करें';

  @override
  String get reviewReparsed => 'प्रश्न फिर से पार्स किए गए। आपके जाँचे गए प्रश्न सुरक्षित रखे गए।';

  @override
  String get reviewSegmentationPending => 'टेक्स्ट निकाले जाने के बाद प्रश्न यहाँ दिखेंगे।';

  @override
  String get reviewSegmentationFailed => 'इस प्रश्न-पत्र से प्रश्न नहीं निकाले जा सके।';

  @override
  String get reviewNoQuestions => 'इस दृश्य में कोई प्रश्न नहीं है।';

  @override
  String get filterAllQuestions => 'सभी';

  @override
  String get filterNeedsAttention => 'ध्यान ज़रूरी';

  @override
  String get filterVerified => 'सत्यापित';

  @override
  String get filterRejected => 'अस्वीकृत';

  @override
  String documentQuestionsFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रश्न मिले',
      one: '1 प्रश्न मिला',
      zero: 'कोई प्रश्न नहीं मिला',
    );
    return '$_temp0';
  }

  @override
  String questionNumberLabel(int number) {
    return 'प्र.$number';
  }

  @override
  String questionSource(String filename, int page) {
    return '$filename, पृष्ठ $page से';
  }

  @override
  String get questionLabelSource => 'आपकी PDF से';

  @override
  String get questionLabelAi => 'AI द्वारा बनाया गया';

  @override
  String get questionStatusVerified => 'सत्यापित';

  @override
  String get questionStatusRejected => 'अस्वीकृत';

  @override
  String get questionStatusUnverified => 'जाँच नहीं हुई';

  @override
  String get questionTitle => 'प्रश्न';

  @override
  String get fieldStem => 'प्रश्न का टेक्स्ट';

  @override
  String get fieldOptions => 'विकल्प';

  @override
  String fieldOption(String label) {
    return 'विकल्प $label';
  }

  @override
  String get addOption => 'विकल्प जोड़ें';

  @override
  String get fieldCorrectAnswer => 'सही उत्तर';

  @override
  String get answerNotSet => 'सेट नहीं';

  @override
  String get fieldExplanation => 'व्याख्या (वैकल्पिक)';

  @override
  String get topicSuggested => 'सुझाया गया टॉपिक। प्रश्न स्वीकृत करने पर इसकी पुष्टि हो जाती है।';

  @override
  String get topicNone => 'कोई टॉपिक नहीं';

  @override
  String get fieldImageDependent => 'मूल चित्र या छवि की आवश्यकता है';

  @override
  String sharedPassage(int first, int last) {
    return 'साझा गद्यांश (प्र.$first से प्र.$last)';
  }

  @override
  String get sourcePageText => 'स्रोत पृष्ठ का टेक्स्ट';

  @override
  String get sourcePageLoadError => 'पृष्ठ का टेक्स्ट लोड नहीं हो सका।';

  @override
  String get approve => 'स्वीकृत करें';

  @override
  String get reject => 'अस्वीकार करें';

  @override
  String get saved => 'सहेजा गया';

  @override
  String get questionApproved => 'प्रश्न स्वीकृत किया गया';

  @override
  String get questionRejected => 'प्रश्न अस्वीकार किया गया';

  @override
  String get cannotVerify => 'स्वीकृत करने से पहले सूचीबद्ध समस्याएँ ठीक करें।';

  @override
  String get openIssues => 'जाँचने योग्य समस्याएँ';

  @override
  String get bankTitle => 'प्रश्न बैंक';

  @override
  String get bankSearchHint => 'प्रश्न खोजें';

  @override
  String get bankEmptyTitle => 'अभी कोई प्रश्न नहीं है';

  @override
  String get bankEmptyMessage =>
      'अध्ययन में, फिर आयात किए गए प्रश्न-पत्र में जाकर पिछले वर्ष का प्रश्न-पत्र आयात करें। उसके प्रश्न जाँच के लिए यहाँ दिखेंगे, और जाँचे गए प्रश्नों का अभ्यास किया जा सकता है।';

  @override
  String get bankLoadError => 'प्रश्न लोड नहीं हो सके।';

  @override
  String get practiceHubTitle => 'अभ्यास';

  @override
  String get practiceStartTitle => 'प्रश्नों का अभ्यास';

  @override
  String get practiceStartMessage =>
      'समय सीमा नहीं। हर उत्तर के बाद आप देखेंगे कि वह सही है या नहीं।';

  @override
  String get practiceStart => 'अभ्यास शुरू करें';

  @override
  String get practiceSetupTitle => 'अभ्यास सेट करें';

  @override
  String get practiceMixed => 'मिश्रित (सभी विषय)';

  @override
  String get practiceSubject => 'विषय';

  @override
  String get practiceTopic => 'टॉपिक (वैकल्पिक)';

  @override
  String get practiceTopicAny => 'कोई भी टॉपिक';

  @override
  String get practiceCount => 'प्रश्नों की संख्या';

  @override
  String get practiceIncludeUnverified => 'जिन प्रश्नों की जाँच नहीं हुई, उन्हें भी शामिल करें';

  @override
  String get practiceIncludeUnverifiedHint =>
      'इन पर लेबल लगा होता है, और इनके उत्तरों में निकालने की गलतियाँ हो सकती हैं।';

  @override
  String get practiceNoQuestions =>
      'कोई जाँचा हुआ प्रश्न मेल नहीं खाता। प्रश्न बैंक में प्रश्न स्वीकृत करें, या बिना जाँचे प्रश्न शामिल करें।';

  @override
  String get mockTestsTitle => 'मॉक टेस्ट';

  @override
  String get mockTestsMessage => 'समयबद्ध टेस्ट, केवल सत्यापित आधिकारिक परीक्षा प्रारूपों से बने।';

  @override
  String get mockTestsNone => 'अभी कोई सत्यापित परीक्षा प्रारूप उपलब्ध नहीं है।';

  @override
  String mockTestDetails(int questions, int minutes) {
    return '$questions प्रश्न · $minutes मिनट';
  }

  @override
  String mockNegative(String marks) {
    return 'हर गलत उत्तर पर −$marks';
  }

  @override
  String get mockStart => 'मॉक टेस्ट शुरू करें';

  @override
  String get mockFormatIncomplete =>
      'इस परीक्षा प्रारूप में आधिकारिक जानकारी (अंक, नेगेटिव मार्किंग या समय) अधूरी है, इसलिए यह मॉक टेस्ट अभी उपलब्ध नहीं है।';

  @override
  String get mockUnavailable => 'अभी पर्याप्त जाँचे हुए प्रश्न नहीं हैं:';

  @override
  String mockSectionShort(String subject, int available, int needed) {
    return '$subject: $needed में से $available';
  }

  @override
  String get mockConfirmTitle => 'मॉक टेस्ट शुरू करें?';

  @override
  String get mockConfirmMessage =>
      'टाइमर अभी शुरू होगा और ऐप बंद करने पर भी चलता रहेगा। समय पूरा होने पर टेस्ट अपने-आप सबमिट हो जाएगा।';

  @override
  String get reviewToolsTitle => 'दोहराव';

  @override
  String get bookmarksTitle => 'बुकमार्क';

  @override
  String get bookmarksEmpty => 'कोई बुकमार्क किया हुआ प्रश्न नहीं है।';

  @override
  String get incorrectTitle => 'दोबारा देखने योग्य प्रश्न';

  @override
  String get incorrectEmpty => 'दोबारा देखने के लिए कोई गलत उत्तर नहीं है।';

  @override
  String get questionBankOpen => 'प्रश्न बैंक';

  @override
  String get historyTitle => 'हाल के सत्र';

  @override
  String get historyEmpty => 'आपके अभ्यास सत्र यहाँ दिखेंगे।';

  @override
  String get historyPractice => 'अभ्यास';

  @override
  String historyMock(String name) {
    return 'मॉक: $name';
  }

  @override
  String get historyInProgress => 'जारी है';

  @override
  String historyScore(String score, String max) {
    return '$score / $max';
  }

  @override
  String sessionQuestionOf(int current, int total) {
    return 'प्रश्न $current / $total';
  }

  @override
  String get sessionNotReviewed => 'जाँच नहीं हुई';

  @override
  String get sessionPrevious => 'पिछला';

  @override
  String get sessionNext => 'अगला';

  @override
  String get sessionSubmit => 'सबमिट करें';

  @override
  String get sessionFinish => 'समाप्त करें';

  @override
  String get sessionCorrect => 'सही';

  @override
  String get sessionIncorrect => 'गलत';

  @override
  String sessionCorrectAnswer(String label) {
    return 'सही उत्तर: ($label)';
  }

  @override
  String get sessionSavedOffline => 'इस डिवाइस पर सहेजा गया। ऑनलाइन होने पर भेज दिया जाएगा।';

  @override
  String get sessionFeedbackOffline => 'ऑनलाइन होने पर परिणाम दिखेगा।';

  @override
  String get sessionSubmitTitle => 'अभी सबमिट करें?';

  @override
  String sessionUnanswered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रश्नों के उत्तर नहीं दिए गए हैं।',
      one: '1 प्रश्न का उत्तर नहीं दिया गया है।',
      zero: 'सभी प्रश्नों के उत्तर दिए गए हैं।',
    );
    return '$_temp0';
  }

  @override
  String get sessionTimeUp => 'समय समाप्त। आपके सहेजे गए उत्तर सबमिट कर दिए गए।';

  @override
  String sessionTimeLeft(String time) {
    return 'शेष समय $time';
  }

  @override
  String get sessionQuestionRemoved => 'यह प्रश्न प्रश्न बैंक से हटा दिया गया था।';

  @override
  String get sessionLoadError => 'यह सत्र लोड नहीं हो सका।';

  @override
  String get sessionOfflineOpen =>
      'सत्र खोलने के लिए कनेक्शन चाहिए। सत्र के दौरान कनेक्शन टूटने पर आपके उत्तर इस डिवाइस पर सहेजे जाते हैं।';

  @override
  String get sessionPalette => 'सभी प्रश्न';

  @override
  String get sessionBookmark => 'बुकमार्क करें';

  @override
  String get sessionRemoveBookmark => 'बुकमार्क हटाएँ';

  @override
  String get sessionSubmitFailed =>
      'सबमिट नहीं हो सका। आपके उत्तर सहेजे गए हैं; ऑनलाइन होने पर फिर कोशिश करें।';

  @override
  String get resultTitle => 'परिणाम';

  @override
  String resultScore(String score, String max) {
    return '$max में से $score';
  }

  @override
  String resultAccuracy(int percent) {
    return 'सटीकता $percent%';
  }

  @override
  String get resultAccuracyNone => 'किसी प्रश्न का उत्तर नहीं दिया गया';

  @override
  String resultTime(String time) {
    return 'लगा समय $time';
  }

  @override
  String resultCounts(int correct, int wrong, int unattempted) {
    return '$correct सही · $wrong गलत · $unattempted छोड़े गए';
  }

  @override
  String get resultHowScored => 'यह स्कोर कैसे गिना गया';

  @override
  String get resultSections => 'खंड के अनुसार';

  @override
  String get resultTopics => 'टॉपिक के अनुसार';

  @override
  String get resultReviewAnswers => 'उत्तर देखें';

  @override
  String resultYourAnswer(String label) {
    return 'आपका उत्तर: ($label)';
  }

  @override
  String get resultNotAnswered => 'उत्तर नहीं दिया';

  @override
  String get resultSubmittedTimeUp => 'समय पूरा होने पर अपने-आप सबमिट हुआ।';

  @override
  String get revisionTitle => 'दोहराव';

  @override
  String get revisionDueTitle => 'आज दोहराने के लिए';

  @override
  String revisionDueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दोहराने के लिए $count कार्ड',
      one: 'दोहराने के लिए 1 कार्ड',
    );
    return '$_temp0';
  }

  @override
  String revisionOverdueCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इनमें से $count की तारीख निकल चुकी है',
      one: 'इनमें से 1 की तारीख निकल चुकी है',
    );
    return '$_temp0';
  }

  @override
  String get revisionStart => 'दोहराव शुरू करें';

  @override
  String get revisionNothingDue => 'आज दोहराने के लिए कुछ नहीं है।';

  @override
  String revisionNextReview(String when) {
    return 'अगला दोहराव: $when';
  }

  @override
  String get revisionUpcomingTitle => 'अगले 7 दिन';

  @override
  String get revisionScheduleTitle => 'दोहराव की समय-सारिणी';

  @override
  String revisionLadder(String days) {
    return 'कार्ड जोड़ने के बाद दिन $days पर दोहराएँ';
  }

  @override
  String get revisionLadderExplanation =>
      'याद रहने पर कार्ड अगले दोहराव-दिन पर जाता है; आखिरी दिन के बाद अंतराल दोगुना होता रहता है। कठिन लगने पर छोटे अंतराल पर फिर आता है। भूल जाने पर कार्ड पहले दिन से फिर शुरू होता है।';

  @override
  String get revisionEditSchedule => 'समय-सारिणी बदलें';

  @override
  String get revisionScheduleHelp =>
      'कार्ड जोड़ने के कितने दिन बाद वह दोहराव के लिए लौटे। बदलाव आगे के दोहराव पर लागू होते हैं; कार्डों की मौजूदा तारीखें वही रहती हैं।';

  @override
  String get revisionScheduleField => 'दोहराव के दिन';

  @override
  String get revisionScheduleFieldHint => 'उदाहरण: 1, 4, 7';

  @override
  String revisionScheduleInvalid(int maxSteps, int maxDay) {
    return '1 से $maxDay के बीच 1 से $maxSteps अलग-अलग दिन लिखें।';
  }

  @override
  String get revisionScheduleReset => '1, 4, 7 रखें';

  @override
  String get revisionScheduleSaved => 'दोहराव की समय-सारिणी सहेजी गई।';

  @override
  String revisionAllCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सभी कार्ड ($count)',
      one: '1 कार्ड',
    );
    return '$_temp0';
  }

  @override
  String get revisionEmptyTitle => 'अभी कोई फ्लैशकार्ड नहीं';

  @override
  String get revisionEmptyMessage =>
      'किसी कॉन्सेप्ट के विवरण पेज से उसे दोहराव में जोड़ें, या अभ्यास → बुकमार्क या फिर से देखने वाले प्रश्नों से प्रश्न जोड़ें।';

  @override
  String get revisionLoadError => 'आपके फ्लैशकार्ड लोड नहीं हो सके।';

  @override
  String get revisionSaveError => 'सहेजा नहीं जा सका। कृपया फिर से कोशिश करें।';

  @override
  String get revisionRemove => 'हटाएँ';

  @override
  String get revisionRemoved => 'दोहराव से हटा दिया गया।';

  @override
  String get revisionDueToday => 'आज';

  @override
  String get revisionDueTomorrow => 'कल';

  @override
  String revisionDueInDays(int days) {
    return '$days दिन में';
  }

  @override
  String revisionOverdueBy(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन देर',
      one: '1 दिन देर',
    );
    return '$_temp0';
  }

  @override
  String get revisionReviewTitle => 'दोहराएँ';

  @override
  String revisionCardPosition(int position, int total) {
    return 'कार्ड $position / $total';
  }

  @override
  String get revisionShowAnswer => 'उत्तर दिखाएँ';

  @override
  String get revisionAnswer => 'उत्तर';

  @override
  String get revisionNoNotes =>
      'इस कॉन्सेप्ट के लिए कोई नोट्स नहीं हैं। जो याद है उसे याद करने की कोशिश करें।';

  @override
  String get revisionHowWell => 'आपको कितनी अच्छी तरह याद था?';

  @override
  String revisionDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपने $count कार्ड दोहराए',
      one: 'आपने 1 कार्ड दोहराया',
    );
    return '$_temp0';
  }

  @override
  String get ratingAgain => 'भूल गया';

  @override
  String get ratingHard => 'कठिन';

  @override
  String get ratingGood => 'ठीक';

  @override
  String get ratingEasy => 'आसान';

  @override
  String get cardOriginNotes => 'आपके नोट्स';

  @override
  String get cardOriginPaper => 'आपकी PDF से';

  @override
  String cardOriginPaperPage(String file, int page) {
    return 'आपकी PDF से · $file, पृ. $page';
  }

  @override
  String get cardReasonIncorrect => 'अभ्यास में गलत उत्तर दिया';

  @override
  String get conceptAddToRevision => 'दोहराव में जोड़ें';

  @override
  String get conceptInRevision => 'दोहराव में है';

  @override
  String get revisionAddAll => 'इन्हें दोहराएँ';

  @override
  String revisionQuestionsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कार्ड दोहराव में जोड़े गए।',
      one: '1 कार्ड दोहराव में जोड़ा गया।',
      zero: 'कोई नया कार्ड नहीं जोड़ा गया।',
    );
    return '$_temp0';
  }

  @override
  String revisionQuestionsAlreadyAdded(int count) {
    return '$count पहले से दोहराव में हैं।';
  }

  @override
  String revisionQuestionsNotEligible(int count) {
    return '$count नहीं जोड़े गए: केवल जाँचे गए, उत्तर वाले और बिना चित्र वाले प्रश्न दोहराए जा सकते हैं।';
  }

  @override
  String homeRevisionNoneToday(String when) {
    return 'आज कोई दोहराव नहीं। अगला: $when।';
  }

  @override
  String get homeRevisionEmpty => 'अभी कोई फ्लैशकार्ड नहीं। कॉन्सेप्ट या प्रश्न दोहराव में जोड़ें।';

  @override
  String get reminderSwitch => 'रोज़ पढ़ाई का रिमाइंडर';

  @override
  String reminderOn(String time) {
    return 'हर दिन $time बजे';
  }

  @override
  String get reminderOff => 'बंद';

  @override
  String get reminderNeedsTime => 'चालू करने के लिए रिमाइंडर का समय चुनें।';

  @override
  String get reminderBlocked =>
      'PrepLoop के लिए सूचनाएँ बंद हैं। रिमाइंडर पाने के लिए सिस्टम सेटिंग में इन्हें अनुमति दें।';

  @override
  String get reminderFailed => 'रिमाइंडर सेट नहीं हो सका।';

  @override
  String get reminderUnsupported => 'रिमाइंडर Android और iOS ऐप में काम करते हैं।';

  @override
  String get reminderOpenSettings => 'सूचना सेटिंग खोलें';

  @override
  String get reminderNotificationTitle => 'पढ़ाई का समय';

  @override
  String get reminderNotificationBody => 'आज क्या दोहराना है, देखने के लिए PrepLoop खोलें।';

  @override
  String get reminderChannelName => 'पढ़ाई के रिमाइंडर';

  @override
  String topicAccuracy(String percent, int answered) {
    return '$answered उत्तरों में $percent सही';
  }

  @override
  String topicForgotten(int forgot, int reviews) {
    return '$reviews फ्लैशकार्ड दोहराव में $forgot बार भूले';
  }

  @override
  String planRevisionTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ्लैशकार्ड दोहराएँ',
      one: '1 फ्लैशकार्ड दोहराएँ',
    );
    return '$_temp0';
  }

  @override
  String planWeakTopicTitle(String topic) {
    return '$topic का अभ्यास करें';
  }

  @override
  String get planMixedTitle => 'मिश्रित प्रश्नों का अभ्यास करें';

  @override
  String planMockTitle(String name) {
    return 'मॉक टेस्ट दें: $name';
  }

  @override
  String planMinutes(int minutes) {
    return 'लगभग $minutes मिनट';
  }

  @override
  String get planStart => 'शुरू करें';

  @override
  String reasonCardsDue(int due) {
    return 'आज $due बाकी';
  }

  @override
  String reasonCardsDueOverdue(int due, int overdue) {
    return 'आज $due बाकी, $overdue देर से';
  }

  @override
  String reasonBelowThreshold(String threshold) {
    return '$threshold से कम';
  }

  @override
  String get reasonNoPracticeData =>
      'अभी कोई अभ्यास उत्तर नहीं; अभ्यास से पता चलता है कि किन टॉपिक पर काम चाहिए';

  @override
  String reasonNoWeakTopic(int min) {
    return 'अभी कोई कमज़ोर टॉपिक नहीं मिला ($min उत्तरों के बाद टॉपिक का आकलन होता है)';
  }

  @override
  String get reasonMockNever => 'आपने अभी तक कोई मॉक टेस्ट नहीं दिया है।';

  @override
  String reasonMockSince(int days) {
    return 'पिछला मॉक टेस्ट $days दिन पहले।';
  }

  @override
  String reasonExamIn(int days) {
    return 'परीक्षा $days दिन में।';
  }

  @override
  String planGoal(int planned, int goal) {
    return 'आपके $goal मिनट के दैनिक लक्ष्य के लिए लगभग $planned मिनट की योजना।';
  }

  @override
  String get planNoGoal =>
      'योजना को अपने समय के अनुसार बनाने के लिए प्रोफ़ाइल में दैनिक अध्ययन लक्ष्य सेट करें।';

  @override
  String get planOffline => 'अभ्यास सुझावों के लिए इंटरनेट चाहिए, इसलिए केवल दोहराव की योजना है।';

  @override
  String get planEmpty => 'आज के लिए कुछ नहीं: कोई फ्लैशकार्ड बाकी नहीं है।';

  @override
  String get homeWeakOffline => 'अभ्यास आँकड़ों के लिए इंटरनेट चाहिए।';

  @override
  String homeWeakNone(String threshold) {
    return 'कोई कमज़ोर टॉपिक नहीं: पर्याप्त डेटा वाले हर टॉपिक में $threshold या उससे अधिक सही है।';
  }

  @override
  String homeWeakNeedMore(int answers, int reviews) {
    return 'अभी पर्याप्त डेटा नहीं। किसी टॉपिक का आकलन $answers अभ्यास उत्तरों या $reviews फ्लैशकार्ड दोहराव के बाद होता है।';
  }

  @override
  String get homeSeeProgress => 'प्रगति देखें';

  @override
  String get progressSummaryTitle => 'अभ्यास का सारांश';

  @override
  String progressAnswered(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अभ्यास उत्तर',
      one: '1 अभ्यास उत्तर',
    );
    return '$_temp0';
  }

  @override
  String progressAccuracy(String percent) {
    return '$percent सही';
  }

  @override
  String progressSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सत्र',
      one: '1 सत्र',
    );
    return '$_temp0';
  }

  @override
  String progressDailyTitle(int days) {
    return 'उत्तर दिए गए प्रश्न, पिछले $days दिन';
  }

  @override
  String progressChartSummary(int total, int days) {
    return 'पिछले $days दिनों में $total';
  }

  @override
  String get progressSubjectsTitle => 'विषय के अनुसार';

  @override
  String get progressNoAnswers => 'अभी कोई अभ्यास उत्तर नहीं।';

  @override
  String progressSubjectRow(String percent, int answered) {
    return '$answered उत्तरों में $percent सही';
  }

  @override
  String progressNotEnough(int answered, int min) {
    return 'अभी पर्याप्त उत्तर नहीं ($min में से $answered)';
  }

  @override
  String get progressMocksTitle => 'मॉक टेस्ट';

  @override
  String get progressMocksEmpty => 'अभी तक कोई मॉक टेस्ट नहीं दिया।';

  @override
  String progressMockScore(String score, String max) {
    return '$score / $max';
  }

  @override
  String get progressMockTimeUp => 'समय समाप्त होने पर जमा हुआ';

  @override
  String get progressTopicsTitle => 'टॉपिक';

  @override
  String get progressTopicsEmpty =>
      'अभ्यास किए गए प्रश्नों या फ्लैशकार्ड का टॉपिक होने पर टॉपिक परिणाम दिखेंगे।';

  @override
  String get progressWeakBadge => 'कमज़ोर';

  @override
  String get progressTrendImproving => 'सुधार हो रहा है';

  @override
  String get progressTrendSteady => 'स्थिर';

  @override
  String get progressTrendDeclining => 'गिरावट';

  @override
  String progressNeedsData(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और टॉपिक का आकलन करने के लिए अधिक डेटा चाहिए।',
      one: '1 और टॉपिक का आकलन करने के लिए अधिक डेटा चाहिए।',
    );
    return '$_temp0';
  }

  @override
  String get progressRevisionTitle => 'फ्लैशकार्ड याददाश्त';

  @override
  String progressRevisionSummary(int reviews, int forgot, int days) {
    return 'पिछले $days दिनों में $reviews दोहराव, $forgot बार भूले';
  }

  @override
  String progressRevisionEmpty(int days) {
    return 'पिछले $days दिनों में कोई फ्लैशकार्ड दोहराव नहीं।';
  }

  @override
  String get progressOffline => 'अभ्यास आँकड़े लोड नहीं हो सके। अपना इंटरनेट कनेक्शन जाँचें।';

  @override
  String progressRules(String accuracy, int answers, String forget, int reviews, int recentDays) {
    return 'कोई टॉपिक कमज़ोर तब माना जाता है जब कम से कम $answers उत्तरों के बाद $accuracy से कम सही हो, या कम से कम $reviews फ्लैशकार्ड दोहराव में से $forget या अधिक में भूले हों। रुझान पिछले $recentDays दिनों की तुलना पहले के उत्तरों से करता है।';
  }

  @override
  String get aiAssistTitle => 'AI सहायता';

  @override
  String get aiReviewNote =>
      'AI का आउटपुट एक मसौदा है। इस पर \"AI द्वारा बनाया गया\" लिखा होता है और शिक्षार्थियों को दिखाने से पहले इसकी जाँच ज़रूरी है।';

  @override
  String aiProvenance(String model, String version) {
    return '$model द्वारा AI से बनाया गया (प्रॉम्प्ट $version)';
  }

  @override
  String get aiBasedOnQuestion => 'एक जाँचे गए प्रश्न के आधार पर';

  @override
  String get aiDraftLabel => 'AI द्वारा बनाया गया मसौदा, जाँचा नहीं गया';

  @override
  String get aiExplanationApproved => 'AI द्वारा बनाई गई व्याख्या (स्वीकृत)';

  @override
  String get aiExplanationLabel => 'AI द्वारा बनाई गई व्याख्या';

  @override
  String get aiUnsure =>
      'AI को दिए गए उत्तर के सही होने पर संदेह था। स्वीकृत करने से पहले उत्तर जाँचें।';

  @override
  String get aiApprove => 'स्वीकृत करें';

  @override
  String get aiEditApprove => 'संपादित करके स्वीकृत करें';

  @override
  String get aiDraftExplanation => 'AI से व्याख्या का मसौदा बनाएँ';

  @override
  String get aiSuggestTopic => 'AI से टॉपिक सुझाएँ';

  @override
  String get aiNoTopic => 'AI को कोई मेल खाता टॉपिक नहीं मिला। खुद चुनें।';

  @override
  String get aiGenerateSimilar => 'मिलते-जुलते अभ्यास प्रश्न बनाएँ';

  @override
  String get aiApproveFirst =>
      'पहले इस प्रश्न को स्वीकृत करें; AI केवल जाँचे गए, उत्तर वाले प्रश्नों से काम करता है।';

  @override
  String get aiGenerateTitle => 'अभ्यास प्रश्न बनाएँ';

  @override
  String get aiGenerate => 'बनाएँ';

  @override
  String get aiGenerateFromQuestionNotice =>
      'उसी टॉपिक पर AI नए प्रश्न लिखता है। ये AI द्वारा बनाए गए और बिना जाँचे प्रश्न के रूप में सहेजे जाते हैं, और कभी पिछले वर्ष के प्रश्न नहीं माने जाते।';

  @override
  String get aiGenerateFromConcept => 'मेरे नोट्स से अभ्यास प्रश्न (AI)';

  @override
  String get aiConceptNotice =>
      'प्रश्न लिखने के लिए कॉन्सेप्ट का शीर्षक और आपके नोट्स AI सेवा को भेजे जाते हैं। प्रश्न AI द्वारा बनाए गए के रूप में सहेजे जाते हैं और अभ्यास से पहले प्रश्न बैंक में जाँच ज़रूरी है।';

  @override
  String aiGenerated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count AI प्रश्न जाँच के लिए प्रश्न बैंक में जोड़े गए।',
      one: '1 AI प्रश्न जाँच के लिए प्रश्न बैंक में जोड़ा गया।',
      zero: 'कोई उपयोगी प्रश्न नहीं बना।',
    );
    return '$_temp0';
  }

  @override
  String aiGeneratedRejected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जाँच में अस्वीकार हुए।',
      one: '1 जाँच में अस्वीकार हुआ।',
    );
    return '$_temp0';
  }

  @override
  String get aiErrorOffline => 'आप ऑफ़लाइन हैं। AI सहायता के लिए इंटरनेट चाहिए।';

  @override
  String get aiErrorDisabled => 'सर्वर पर AI सहायता सेट नहीं है।';

  @override
  String get aiErrorUnavailable =>
      'AI सेवा अभी उपलब्ध नहीं है। कृपया थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get aiErrorRateLimited => 'बहुत अधिक AI अनुरोध। कृपया बाद में फिर कोशिश करें।';

  @override
  String get aiErrorNotEligible =>
      'AI केवल जाँचे गए, उत्तर वाले और बिना चित्र वाले प्रश्नों से काम करता है।';

  @override
  String get aiErrorExplanationExists => 'इस प्रश्न की पहले से व्याख्या है।';

  @override
  String get aiErrorTopicSet => 'इस प्रश्न का पहले से टॉपिक है।';

  @override
  String get aiErrorGeneric => 'कुछ गलत हो गया। कृपया फिर से कोशिश करें।';

  @override
  String get reportTitle => 'समस्या बताएँ';

  @override
  String get reportNote => 'क्या गलत है? (वैकल्पिक)';

  @override
  String get reportSend => 'रिपोर्ट भेजें';

  @override
  String get reportSent => 'धन्यवाद। प्रश्न फिर से जाँच के लिए भेजा गया।';

  @override
  String get reportWrongAnswer => 'उत्तर गलत है';

  @override
  String get reportUnclear => 'प्रश्न स्पष्ट नहीं है';

  @override
  String get reportIncorrectContent => 'सामग्री गलत है';

  @override
  String get reportOther => 'कुछ और';

  @override
  String get practiceIncludeAi => 'AI द्वारा बनाए गए प्रश्न शामिल करें';

  @override
  String get practiceIncludeAiHint =>
      'इन पर \"AI द्वारा बनाया गया\" लिखा होता है और ये पिछले वर्ष के प्रश्न नहीं हैं। मॉक टेस्ट में इनका उपयोग कभी नहीं होता।';

  @override
  String get topicSuggestedByAi => 'AI द्वारा सुझाया गया। पुष्टि करें या बदलें।';

  @override
  String get issueLearnerReport => 'शिक्षार्थी द्वारा रिपोर्ट किया गया';

  @override
  String get issueAiLanguageReview => 'AI द्वारा लिखी हिंदी: भाषा जाँचें';

  @override
  String get authSignInTitle => 'अपने अध्ययन खाते में साइन इन करें।';

  @override
  String get authCreateTitle => 'अपना अध्ययन खाता बनाएँ।';

  @override
  String get authSessionExpired => 'आप साइन आउट हो गए थे। कृपया फिर से साइन इन करें।';

  @override
  String get authName => 'नाम (वैकल्पिक)';

  @override
  String get authEmail => 'ईमेल';

  @override
  String get authEmailInvalid => 'मान्य ईमेल पता लिखें।';

  @override
  String get authPassword => 'पासवर्ड';

  @override
  String authPasswordHint(int min) {
    return 'कम से कम $min अक्षर';
  }

  @override
  String get authPasswordRequired => 'अपना पासवर्ड लिखें।';

  @override
  String get authShowPassword => 'पासवर्ड दिखाएँ';

  @override
  String get authHidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get authSignIn => 'साइन इन करें';

  @override
  String get authCreate => 'खाता बनाएँ';

  @override
  String get authNoAccount => 'नए हैं? खाता बनाएँ';

  @override
  String authAgeConfirm(int age) {
    return 'मेरी उम्र $age वर्ष या उससे अधिक है';
  }

  @override
  String authAgeRequired(int age) {
    return 'खाता बनाने के लिए आपकी उम्र कम से कम $age वर्ष होनी चाहिए।';
  }

  @override
  String get authHaveAccount => 'पहले से खाता है? साइन इन करें';

  @override
  String get authSyncNote =>
      'आपके कॉन्सेप्ट, फ्लैशकार्ड और अध्ययन योजना आपके खाते में सहेजे जाते हैं, ताकि आप दूसरे डिवाइस पर जारी रख सकें। आयात किए गए प्रश्न-पत्र और अभ्यास परिणाम केवल आपके खाते के लिए सर्वर पर रखे जाते हैं।';

  @override
  String get authErrorCredentials => 'ईमेल या पासवर्ड सही नहीं है।';

  @override
  String get authErrorEmailTaken => 'इस ईमेल से पहले से एक खाता है। इसके बजाय साइन इन करें।';

  @override
  String get authErrorRateLimited => 'बहुत अधिक प्रयास। कृपया कुछ मिनट रुककर फिर कोशिश करें।';

  @override
  String get authErrorInvalid => 'ईमेल और पासवर्ड जाँचकर फिर कोशिश करें।';

  @override
  String get authErrorOffline => 'आप ऑफ़लाइन हैं। जारी रखने के लिए इंटरनेट से जुड़ें।';

  @override
  String get authErrorGeneric => 'कुछ गलत हो गया। कृपया फिर से कोशिश करें।';

  @override
  String get accountTitle => 'खाता';

  @override
  String get syncNow => 'अभी सिंक करें';

  @override
  String get syncInProgress => 'सिंक हो रहा है…';

  @override
  String get syncNever => 'अभी तक सिंक नहीं हुआ';

  @override
  String syncDone(String when) {
    return '$when को सिंक हुआ';
  }

  @override
  String syncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बदलाव सिंक होना बाकी',
      one: '1 बदलाव सिंक होना बाकी',
    );
    return '$_temp0';
  }

  @override
  String syncOffline(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ऑफ़लाइन। ऑनलाइन होने पर $count बदलाव सिंक होंगे।',
      zero: 'ऑफ़लाइन। ऑनलाइन होने पर बदलाव सिंक होंगे।',
    );
    return '$_temp0';
  }

  @override
  String get syncFailed => 'सिंक नहीं हो सका। फिर से कोशिश की जाएगी।';

  @override
  String get accountDevices => 'साइन-इन किए गए डिवाइस';

  @override
  String get devicesTitle => 'साइन-इन किए गए डिवाइस';

  @override
  String get devicesIntro =>
      'आपका खाता इन डिवाइस पर साइन-इन है। जिसे आप नहीं पहचानते, उसे साइन आउट करें; दोबारा साइन-इन के लिए आपका पासवर्ड चाहिए होगा। केवल डिवाइस का प्रकार दर्ज होता है, उसका नाम नहीं।';

  @override
  String get devicesThisDevice => 'यह डिवाइस';

  @override
  String devicesLastActive(String date) {
    return 'आख़िरी बार सक्रिय $date';
  }

  @override
  String devicesSignedInAt(String date) {
    return 'साइन-इन $date';
  }

  @override
  String get devicePlatformAndroid => 'Android फ़ोन या टैबलेट';

  @override
  String get devicePlatformIos => 'iPhone या iPad';

  @override
  String get devicePlatformWeb => 'वेब ब्राउज़र';

  @override
  String get devicePlatformWindows => 'Windows कंप्यूटर';

  @override
  String get devicePlatformMacos => 'Mac';

  @override
  String get devicePlatformLinux => 'Linux कंप्यूटर';

  @override
  String get devicePlatformUnknown => 'यह सूची बनने से पहले साइन-इन किया गया डिवाइस';

  @override
  String get devicesSignOut => 'साइन आउट';

  @override
  String devicesSignOutTitle(String device) {
    return '$device से साइन आउट करें?';
  }

  @override
  String get devicesSignOutMessage =>
      'वह तुरंत साइन आउट हो जाएगा। उस डिवाइस का अध्ययन डेटा तब तक वहीं रहेगा जब तक कोई दोबारा साइन-इन नहीं करता।';

  @override
  String get devicesSignOutOthers => 'बाकी सभी डिवाइस से साइन आउट करें';

  @override
  String get devicesSignOutOthersTitle => 'बाकी डिवाइस से साइन आउट करें?';

  @override
  String devicesSignOutOthersMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और डिवाइस तुरंत साइन आउट हो जाएँगे।',
      one: '1 और डिवाइस तुरंत साइन आउट हो जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String devicesSignedOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डिवाइस साइन आउट हुए।',
      one: '1 डिवाइस साइन आउट हुआ।',
      zero: 'कोई और डिवाइस साइन-इन नहीं था।',
    );
    return '$_temp0';
  }

  @override
  String get devicesLoadFailed => 'आपके डिवाइस लोड नहीं हो सके';

  @override
  String get answerOriginPaperKey => 'उत्तर पेपर की उत्तर कुंजी से, जैसा PrepLoop ने पढ़ा।';

  @override
  String get answerOriginPaperInline =>
      'उत्तर पेपर में प्रश्न के साथ छपा था, जैसा PrepLoop ने पढ़ा।';

  @override
  String get answerOriginAi => 'यह उत्तर AI ने प्रश्न के साथ लिखा है। स्वीकृत करने से पहले जाँचें।';

  @override
  String answerOriginReviewerPaperSaid(String answer) {
    return 'यह उत्तर आपने चुना है। पेपर में $answer था।';
  }

  @override
  String get answerOriginReviewerPaperNone => 'यह उत्तर आपने चुना है। पेपर में कोई उत्तर नहीं था।';

  @override
  String get answerOriginReviewerUnknown =>
      'यह उत्तर आपने चुना या बदला है। पेपर में क्या था, यह दर्ज नहीं है (इतिहास रखने से पहले पढ़ा गया)।';

  @override
  String get approveIsNotOfficial =>
      'स्वीकृत करने का अर्थ है कि आपने यह प्रश्न जाँचा है। यह आधिकारिक उत्तर कुंजी नहीं है।';

  @override
  String get questionHistoryTitle => 'बदलावों का इतिहास';

  @override
  String get questionHistoryFailed => 'इतिहास लोड नहीं हो सका';

  @override
  String get questionHistoryNone => 'इस प्रश्न का कोई इतिहास दर्ज नहीं है।';

  @override
  String get historyReadByRules => 'PrepLoop ने पेपर से पढ़ा';

  @override
  String get historyReadByAi => 'AI ने पेपर से पढ़ा';

  @override
  String get historyGenerated => 'AI ने लिखा';

  @override
  String get historyBaseline => 'इतिहास यहाँ से शुरू (इतिहास रखने से पहले पढ़ा गया)';

  @override
  String historyEdited(String fields) {
    return 'समीक्षा में बदला गया: $fields';
  }

  @override
  String get historyFieldWording => 'शब्द';

  @override
  String get historyFieldOptions => 'विकल्प';

  @override
  String get historyFieldAnswer => 'उत्तर';

  @override
  String get historyFieldExplanation => 'व्याख्या';

  @override
  String historyAnswer(String answer) {
    return 'उत्तर: $answer';
  }

  @override
  String get historyNoAnswer => 'कोई उत्तर नहीं';

  @override
  String syncConflictsKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नोट दो डिवाइस पर बदले गए; दोनों संस्करण रखे गए।',
      one: '1 नोट दो डिवाइस पर बदला गया; दोनों संस्करण रखे गए।',
    );
    return '$_temp0';
  }

  @override
  String get conceptSyncConflictTitle => 'दो डिवाइस पर बदला गया';

  @override
  String get conceptSyncConflictMessage =>
      'सिंक होने से पहले दो डिवाइस ने यह नोट बदला। इस कॉपी में एक डिवाइस का संस्करण है; उसी शीर्षक वाले नोट में दूसरा। जो चाहिए वह रखें, दूसरा नोट हटाएँ, फिर यहाँ से sync-conflict टैग हटा दें।';

  @override
  String get plusPlayLabel => 'Google Play से खरीदा गया।';

  @override
  String get plusManageInPlay => 'Google Play में बदलें या रद्द करें';

  @override
  String get plusSubscribe => 'सदस्यता लें';

  @override
  String get plusRestore => 'खरीदारी वापस लाएँ';

  @override
  String get plusPlayTerms =>
      'भुगतान Google Play लेता है और जब तक आप Google Play में रद्द न करें, सदस्यता अपने-आप नवीनीकृत होती है। PrepLoop द्वारा Google से खरीदारी जाँचने के बाद Plus शुरू होता है।';

  @override
  String get plusPlayOnly => 'Plus को Android ऐप में Google Play से खरीदा जा सकता है।';

  @override
  String get plusPlayUnavailable => 'Google Play से संपर्क नहीं हो सका। बाद में फिर कोशिश करें।';

  @override
  String get plusPurchasePending =>
      'Google Play आपके भुगतान की प्रतीक्षा कर रहा है। भुगतान पूरा होने पर Plus शुरू होगा।';

  @override
  String get plusPurchaseAdded => 'धन्यवाद! PrepLoop Plus चालू है।';

  @override
  String get plusPurchaseRefused =>
      'Google Play ने इस खाते के लिए यह खरीदारी पक्की नहीं की। अगर आपने किसी दूसरे PrepLoop खाते से Plus खरीदा है, तो उससे साइन इन करें।';

  @override
  String get plusPurchaseFailed =>
      'अभी खरीदारी जाँची नहीं जा सकी। इसे फिर से जाँचा जाएगा; आपसे दो बार शुल्क नहीं लिया जाएगा।';

  @override
  String sessionSectionOf(int index, int count, String name) {
    return 'खंड $index / $count: $name';
  }

  @override
  String sessionSectionHint(int minutes) {
    return 'इस खंड का अपना $minutes मिनट का टाइमर है। समय खत्म होने पर, या आपके खंड पूरा करने पर, अगला खंड खुलता है; आप इस खंड में वापस नहीं आ सकते।';
  }

  @override
  String get sessionFinishSection => 'खंड पूरा करें';

  @override
  String get sessionFinishSectionTitle => 'यह खंड पूरा करें?';

  @override
  String sessionFinishSectionMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इस खंड के $count प्रश्न बिना उत्तर हैं।',
      one: 'इस खंड का 1 प्रश्न बिना उत्तर है।',
      zero: 'इस खंड के सभी प्रश्नों के उत्तर दिए गए हैं।',
    );
    return '$_temp0 आप इस खंड में वापस नहीं आ सकते।';
  }

  @override
  String get sessionSectionTimeUp => 'उस खंड का समय पूरा हुआ। अगला खंड खुल गया है।';

  @override
  String topicCanonicalSuggested(String topic, String subject) {
    return 'क्या यह साझा विषय \"$topic\" ($subject) ही है?';
  }

  @override
  String topicCanonicalLinked(String topic, String subject) {
    return 'साझा विषय \"$topic\" ($subject) के रूप में गिना जाता है';
  }

  @override
  String get topicCanonicalYes => 'हाँ, वही है';

  @override
  String get topicCanonicalNo => 'नहीं';

  @override
  String get starterCheckTitle => 'शुरुआती जाँच';

  @override
  String get starterCheckHint =>
      'हर विषय से कुछ प्रश्न, बिना टाइमर के, यह देखने के लिए कि कहाँ से शुरू करें। उत्तर और व्याख्या सबमिट करने के बाद दिखेंगे।';

  @override
  String starterCheckStart(int count) {
    return 'शुरुआती जाँच दें ($count प्रश्न)';
  }

  @override
  String get starterCheckDoneTitle => 'कहाँ से शुरू करें';

  @override
  String get starterCheckDoneMessage =>
      'नीचे विषय और टॉपिक के परिणाम बताते हैं कि कहाँ से शुरू करें। होम पर आपकी अध्ययन योजना अब इन उत्तरों का उपयोग करती है। यह शुरुआत का संकेत है, परीक्षा का अंक नहीं।';

  @override
  String get sharedReportTitle => 'इस साझा पेपर की शिकायत करें';

  @override
  String get sharedReportIntro =>
      'यह प्रश्न ऐसे पेपर से है जिसे PrepLoop सभी शिक्षार्थियों के साथ साझा करता है। PrepLoop टीम को बताएँ कि क्या गलत है; वे हर शिकायत की समीक्षा करते हैं।';

  @override
  String get sharedReportRights => 'इसे साझा नहीं किया जाना चाहिए (कॉपीराइट या अनुमति)';

  @override
  String get sharedReportError => 'इसमें कुछ गलत है';

  @override
  String get sharedReportOther => 'कुछ और';

  @override
  String get sharedReportText => 'क्या समस्या है?';

  @override
  String get sharedReportTextHelp => 'कम से कम 10 अक्षर। निजी जानकारी न लिखें।';

  @override
  String get sharedReportSent => 'धन्यवाद। PrepLoop टीम इसकी समीक्षा करेगी।';

  @override
  String get sharedReportTooMany => 'आज आप 10 शिकायतें भेज चुके हैं। कृपया कल फिर कोशिश करें।';

  @override
  String get sharedReportFailed => 'शिकायत नहीं भेजी जा सकी। कृपया फिर कोशिश करें।';

  @override
  String get markFigureAction => 'पेज पर चित्र चिह्नित करें';

  @override
  String get markFigureTitle => 'चित्र चिह्नित करें';

  @override
  String get markFigureHint =>
      'पेपर के पेज पर चित्र के चारों ओर बॉक्स खींचें। PrepLoop पेज का वह हिस्सा प्रश्न के साथ वैसा ही रखेगा जैसा छपा है।';

  @override
  String get markFigureKeep => 'रखें';

  @override
  String markFigurePage(int page) {
    return 'पेज $page';
  }

  @override
  String get markFigurePreviousPage => 'पिछला पेज';

  @override
  String get markFigureNextPage => 'अगला पेज';

  @override
  String get markFigurePageFailed => 'पेज लोड नहीं हो सका।';

  @override
  String figureMarkedByYou(int page) {
    return 'आपके द्वारा चिह्नित चित्र (पेज $page)';
  }

  @override
  String get figureRemove => 'यह चित्र हटाएँ';

  @override
  String get accountExport => 'मेरा डेटा कॉपी करें';

  @override
  String get accountExported =>
      'आपका डेटा JSON के रूप में कॉपी हो गया। सुरक्षित रखने के लिए इसे किसी फ़ाइल में पेस्ट करें।';

  @override
  String get accountSignOut => 'साइन आउट करें';

  @override
  String get accountSignOutTitle => 'साइन आउट करें?';

  @override
  String get accountSignOutMessage =>
      'आपका अध्ययन डेटा इस डिवाइस से हटा दिया जाएगा। यह आपके खाते में रहेगा।';

  @override
  String accountSignOutUnsynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बदलाव अभी सिंक नहीं हुए हैं और अभी साइन आउट करने पर खो जाएँगे।',
      one: '1 बदलाव अभी सिंक नहीं हुआ है और अभी साइन आउट करने पर खो जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String get accountDelete => 'खाता हटाएँ';

  @override
  String get accountDeleteTitle => 'अपना खाता हटाएँ?';

  @override
  String get accountDeleteMessage =>
      'इससे आपका खाता और उसमें सब कुछ स्थायी रूप से हट जाएगा: कॉन्सेप्ट, फ्लैशकार्ड, आयात किए गए प्रश्न-पत्र, प्रश्न और अभ्यास इतिहास। इसे वापस नहीं किया जा सकता। पुष्टि के लिए अपना पासवर्ड लिखें।';

  @override
  String get accountDeleteConfirm => 'स्थायी रूप से हटाएँ';

  @override
  String get authForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get authErrorCode => 'यह कोड मान्य नहीं है या समाप्त हो चुका है। नया कोड मँगाएँ।';

  @override
  String get resetTitle => 'पासवर्ड रीसेट करें';

  @override
  String get resetIntro => 'अपने खाते का ईमेल लिखें। हम आपको 6 अंकों का कोड भेजेंगे।';

  @override
  String get resetCodeSent =>
      'अगर इस ईमेल से कोई खाता है, तो हमने 6 अंकों का कोड भेजा है। यह 15 मिनट में समाप्त हो जाएगा।';

  @override
  String get resetCode => '6 अंकों का कोड';

  @override
  String get resetCodeInvalid => 'ईमेल में आया 6 अंकों का कोड लिखें।';

  @override
  String get resetNewPassword => 'नया पासवर्ड';

  @override
  String get resetSend => 'कोड भेजें';

  @override
  String get resetSave => 'नया पासवर्ड सेट करें';

  @override
  String get resetResend => 'नया कोड भेजें';

  @override
  String get resetDone => 'पासवर्ड बदल गया। नए पासवर्ड से साइन इन करें।';

  @override
  String get legalPrivacy => 'गोपनीयता नीति';

  @override
  String get legalTerms => 'उपयोग की शर्तें';

  @override
  String get legalLoadError => 'दस्तावेज़ नहीं खुल सका।';

  @override
  String get verifyTitle => 'अपना ईमेल पुष्टि करें';

  @override
  String get verifyMessage => 'ईमेल की पुष्टि करने से पासवर्ड भूलने पर आप उसे रीसेट कर सकते हैं।';

  @override
  String get verifyAction => 'पुष्टि करें';

  @override
  String get verifyCodeSent => 'हमने आपके ईमेल पर 6 अंकों का कोड भेजा है।';

  @override
  String get verifyConfirm => 'पुष्टि करें';

  @override
  String get verifyDone => 'ईमेल की पुष्टि हो गई।';

  @override
  String get close => 'बंद करें';

  @override
  String figureLabel(int page) {
    return 'पेपर से चित्र (पृष्ठ $page)';
  }

  @override
  String figureOptionLabel(int page) {
    return 'पेपर से विकल्प का चित्र (पृष्ठ $page)';
  }

  @override
  String figureOriginalLabel(int page) {
    return 'पेपर में छपा प्रश्न (पृष्ठ $page)';
  }

  @override
  String get figureLoadError => 'चित्र लोड नहीं हो सका।';

  @override
  String get figuresFromPaper => 'पेपर से चित्र (जैसे छपे हैं)';

  @override
  String get issueUnreadableText => 'कुछ अक्षर पढ़े नहीं जा सके';

  @override
  String get issueFiguresNotExtracted => 'कुछ चित्र निकाले नहीं जा सके';

  @override
  String reviewSummaryFigures(int count) {
    return '$count चित्र वाले';
  }

  @override
  String reviewSummaryUnreadable(int count) {
    return '$count में अपठनीय अक्षर';
  }

  @override
  String get topicsCardTitle => 'विषय और टॉपिक';

  @override
  String topicsSummary(int suggested, int unassigned) {
    return '$suggested सुझाए गए · $unassigned बिना टॉपिक';
  }

  @override
  String topicsAcceptAll(int count) {
    return 'सभी सुझाव स्वीकारें ($count)';
  }

  @override
  String get topicsAcceptConfirmTitle => 'सभी सुझाव स्वीकारें?';

  @override
  String get topicsAcceptConfirmBody =>
      'इस पेपर के सभी सुझाए गए टॉपिक और प्रश्न-प्रकार पक्के हो जाएँगे। अस्वीकृत प्रश्न छोड़ दिए जाते हैं, और बाद में भी आप इनमें से कोई भी बदल सकते हैं।';

  @override
  String get topicsAcceptAction => 'सभी स्वीकारें';

  @override
  String topicsAccepted(int count) {
    return '$count टॉपिक स्वीकार किए गए।';
  }

  @override
  String topicsAiSuggest(int count) {
    return 'AI से टॉपिक सुझाएँ ($count प्रश्न)';
  }

  @override
  String get topicsAiNotice =>
      'इन प्रश्नों का पाठ AI सेवा को भेजा जाता है। इसके सुझावों पर AI लिखा होता है और आपकी पुष्टि ज़रूरी है।';

  @override
  String get topicsAiConfirm => 'AI को भेजें';

  @override
  String topicsAiRunning(int remaining) {
    return 'AI से पूछ रहे हैं… $remaining बाकी';
  }

  @override
  String topicsAiDone(int suggested, int noMatch) {
    return 'AI ने $suggested टॉपिक सुझाए। $noMatch प्रश्नों का कोई मेल नहीं मिला।';
  }

  @override
  String patternsAiSuggest(int count) {
    return 'AI से प्रश्न-प्रकार सुझाएँ ($count प्रश्न)';
  }

  @override
  String patternsAiDone(int suggested, int noMatch) {
    return 'AI ने $suggested प्रकार सुझाए। $noMatch प्रश्नों का कोई मेल नहीं मिला।';
  }

  @override
  String get topicsRulesNote =>
      'सुझाव कीवर्ड नियमों से आते हैं (और आपके कहने पर AI से)। हर सुझाव के साथ उसका कारण दिखता है।';

  @override
  String topicSuggestionReason(String reason) {
    return 'कारण: $reason';
  }

  @override
  String get repeatsTitle => 'बार-बार आने वाले प्रश्न';

  @override
  String get repeatsHubMessage =>
      'देखें कि आपके जोड़े गए पेपरों में कौन-से टॉपिक और प्रश्न-प्रकार सबसे ज़्यादा आए, ताकि आप उन्हें न छोड़ें।';

  @override
  String get repeatsOpen => 'बार-बार आने वाले प्रश्न देखें';

  @override
  String get repeatsEmptyTitle => 'अभी कोई पेपर नहीं';

  @override
  String get repeatsEmptyMessage =>
      'पिछले पेपर जोड़ें। PrepLoop गिनता है कि हर टॉपिक और प्रश्न-प्रकार उनमें कितनी बार आया।';

  @override
  String get repeatsImportPapers => 'पेपर जोड़ें';

  @override
  String get repeatsNeedsReviewTitle => 'गिनती के लिए टॉपिक जाँचें';

  @override
  String get repeatsNeedsReviewMessage =>
      'टॉपिक अभी सिर्फ़ सुझाव हैं। किसी पेपर को खोलकर उसके सुझाव स्वीकारें (या प्रश्न स्वीकृत करें), तब वे यहाँ गिने जाएँगे।';

  @override
  String get repeatsSimilarTitle => 'अलग-अलग पेपरों में मिलते-जुलते प्रश्न';

  @override
  String get repeatsSimilarNote =>
      'उदाहरणों और उनके स्रोतों की तुलना करें। विषय और प्रकार की गिनती में केवल जाँचे हुए वर्गीकरण शामिल हैं।';

  @override
  String get repeatSameStem => 'प्रश्न का मुद्रित पाठ एक जैसा है।';

  @override
  String get repeatPercent =>
      'संभावित साझा विधि · दोनों प्रतिशत परिवर्तनों के गुणकों को गुणा करें।';

  @override
  String get repeatStance => 'संभावित साझा विधि · गद्यांश के आधार पर लेखक का दृष्टिकोण पहचानें।';

  @override
  String get repeatWording => 'नाम, संख्याएँ और OCR की त्रुटियाँ हटाने पर शब्द मिलते हैं।';

  @override
  String get tryFreshVariant => 'अनदेखे उदाहरण का अभ्यास करें';

  @override
  String get compareMethods => 'क्या इनकी विधि एक जैसी है?';

  @override
  String get methodConfirmed => 'एक ही विधि';

  @override
  String get differentMethod => 'अलग विधियाँ';

  @override
  String get regionOcr => 'OCR से एक हिस्सा पढ़ें';

  @override
  String get regionHint => 'पढ़ने के लिए पाठ के चारों ओर खींचें।';

  @override
  String get ocrUnavailable =>
      'OCR या भाषा पैक उपलब्ध नहीं है। मूल पृष्ठ पढ़ें या चयन करने योग्य पाठ वाला PDF प्रयोग करें।';

  @override
  String repeatsBasis(int count) {
    return 'आपके $count पेपरों के आधार पर';
  }

  @override
  String repeatsBasisYears(int count, int first, int last) {
    return 'आपके $count पेपरों के आधार पर ($first–$last)';
  }

  @override
  String repeatsUndated(int count) {
    return '$count पेपरों की तारीख़ पक्की नहीं है, इसलिए वे साल-वार गिनती में नहीं हैं। हर पेपर की जाँच स्क्रीन पर तारीख़ पक्की करें।';
  }

  @override
  String get repeatsReviewedNote =>
      'गिनती में वही प्रश्न हैं जिनका टॉपिक या प्रकार आपने पक्का किया है। बिना पुष्टि वाले सुझाव अलग दिखाए जाते हैं।';

  @override
  String repeatsMostPapersRule(int percent, int min) {
    return '“ज़्यादातर पेपरों में” का मतलब है आपके कम से कम $percent% पेपरों में, जब आपके पास $min या ज़्यादा पेपर हों।';
  }

  @override
  String repeatsInPapers(int papers, int total, int questions) {
    return '$total में से $papers पेपरों में · $questions प्रश्न';
  }

  @override
  String repeatsUnreviewed(int count) {
    return '+$count अभी जाँचे नहीं गए';
  }

  @override
  String get repeatsSeenInMost => 'ज़्यादातर पेपरों में';

  @override
  String repeatsByYear(String years) {
    return 'साल-वार: $years';
  }

  @override
  String repeatsLastSeen(int year) {
    return 'आखिरी बार: $year';
  }

  @override
  String repeatsInRecent(int count) {
    return 'पिछले 3 पेपरों में से $count में आया';
  }

  @override
  String get repeatsPractise => 'अभ्यास';

  @override
  String get repeatsPractiseTopic => 'इस टॉपिक का अभ्यास';

  @override
  String repeatsWithoutPattern(int count) {
    return 'इस टॉपिक के $count अन्य प्रश्न (कोई तय प्रकार नहीं)';
  }

  @override
  String get repeatsSimilarUnclassified => 'अभी कोई टॉपिक नहीं';

  @override
  String repeatsSimilarPapers(int papers, int total) {
    return '$total में से $papers पेपरों में';
  }

  @override
  String get fieldPattern => 'प्रश्न-प्रकार';

  @override
  String get patternNone => 'कोई प्रकार नहीं';

  @override
  String get patternSuggested =>
      'सुझाया गया प्रकार। प्रश्न स्वीकृत करने पर इसकी पुष्टि हो जाती है।';

  @override
  String patternsSuggestedCount(int count) {
    return '$count प्रश्न-प्रकार सुझाए गए';
  }

  @override
  String topicsAcceptedWithPatterns(int topics, int patterns) {
    return '$topics टॉपिक और $patterns प्रश्न-प्रकार स्वीकार किए गए।';
  }

  @override
  String get paperDateTitle => 'यह पेपर कब हुआ था?';

  @override
  String get paperDateMissing => 'अभी पता नहीं';

  @override
  String get paperDateUnknownConfirmed => 'तारीख़ पता नहीं';

  @override
  String get paperDateConfirmed => 'पक्का। साल-वार गिनती में शामिल।';

  @override
  String get paperDateSuggested => 'सुझाव: साल-वार गिनती में शामिल करने के लिए पुष्टि करें';

  @override
  String get paperDateWhy => 'तारीख़ डालें ताकि दिखे कि कोई टॉपिक किन सालों में आया।';

  @override
  String get paperDateConfirm => 'पुष्टि करें';

  @override
  String get paperDateEdit => 'बदलें';

  @override
  String get paperDateSet => 'तारीख़ डालें';

  @override
  String get paperDateSaved => 'पेपर की तारीख़ सहेजी गई।';

  @override
  String paperShift(int shift) {
    return 'पाली $shift';
  }

  @override
  String get paperYear => 'साल';

  @override
  String get paperShiftLabel => 'पाली';

  @override
  String get paperDateNotKnown => 'पता नहीं';

  @override
  String get paperDatePickDay => 'दिन चुनें (वैकल्पिक)';

  @override
  String get repeatsYourPapers => 'आपके पेपर';

  @override
  String get repeatsAllLearners => 'सभी शिक्षार्थी';

  @override
  String get radarShareTitle => 'रिपीट रडार';

  @override
  String get radarShareSwitch => 'मेरी गिनती रिपीट रडार के साथ साझा करें';

  @override
  String get radarShareWhat =>
      'सिर्फ़ यह कि आपके जाँचे गए पेपरों में हर टॉपिक और प्रश्न-प्रकार के कितने प्रश्न थे, पेपर की परीक्षा-तिथि और पाली के साथ। प्रश्नों का पाठ, आपके पेपर या खाते की जानकारी कभी नहीं। इसे बंद करते ही आपकी गिनती तुरंत हट जाती है।';

  @override
  String radarShareEligible(int count) {
    return 'आपके $count पेपर जुड़ सकते हैं (उनकी तिथि और पाली पक्की होनी चाहिए)।';
  }

  @override
  String get radarEmptyTitle => 'अभी पर्याप्त साझा डेटा नहीं है';

  @override
  String radarEmptyMessage(int min) {
    return 'कोई पेपर-पाली यहाँ तब दिखती है जब कम से कम $min शिक्षार्थी उसे जाँच लें और उनकी गिनती मेल खाए। मदद के लिए नीचे साझा करना चालू करें और अपने पेपरों की तिथि व पाली पक्की करें।';
  }

  @override
  String radarBasis(int shifts) {
    return 'शिक्षार्थियों द्वारा जाँची गई $shifts परीक्षा-पालियों के आधार पर';
  }

  @override
  String radarBasisYears(int shifts, int first, int last) {
    return 'शिक्षार्थियों द्वारा जाँची गई $shifts परीक्षा-पालियों के आधार पर ($first–$last)';
  }

  @override
  String radarHowCounted(int min) {
    return 'हर पाली तभी गिनी जाती है जब कम से कम $min शिक्षार्थियों ने उसे जाँचा हो, और कोई संख्या तभी दिखती है जब उनकी गिनती मेल खाए। कोई एक व्यक्ति इन संख्याओं को नहीं बदल सकता।';
  }

  @override
  String radarWithheld(int count) {
    return '$count गिनतियाँ छिपाई गई हैं क्योंकि शिक्षार्थियों की संख्याएँ मेल नहीं खाईं।';
  }

  @override
  String radarMostRule(int percent, int min) {
    return '“ज़्यादातर पालियों में” का मतलब है कम से कम $percent% पालियों में, जब $min या ज़्यादा पालियाँ हों।';
  }

  @override
  String radarInShifts(int shifts, int total, int questions) {
    return '$total में से $shifts पालियों में · $questions प्रश्न';
  }

  @override
  String get radarSeenInMost => 'ज़्यादातर पालियों में';

  @override
  String radarShiftsByYear(String years) {
    return 'साल-वार पालियाँ: $years';
  }

  @override
  String get delete => 'हटाएँ';

  @override
  String get examsMore => 'और परीक्षाएँ';

  @override
  String get examsOwnGroup => 'मेरी अपनी परीक्षाएँ';

  @override
  String get examsSearch => 'परीक्षा खोजें';

  @override
  String get examsNoMatch => 'कोई परीक्षा नहीं मिली। नीचे अपनी परीक्षा बनाएँ।';

  @override
  String get examsCreateOwn => 'अपनी परीक्षा बनाएँ';

  @override
  String get examsCreateOwnHint =>
      'सूची में न होने वाली किसी भी परीक्षा के लिए। इसे सिर्फ़ आप देखते हैं।';

  @override
  String examsDone(int count) {
    return 'हो गया ($count चुनी गईं)';
  }

  @override
  String get examsRename => 'परीक्षा का नाम बदलें';

  @override
  String get examsNameLabel => 'परीक्षा का नाम';

  @override
  String get examsNameHint => 'जैसे राजस्थान पटवारी 2026';

  @override
  String get examsInUse =>
      'पेपर, प्रश्न या नोट्स अभी भी इस परीक्षा का उपयोग करते हैं। पहले उन्हें हटाएँ।';

  @override
  String examsDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get examsDeleteBody =>
      'इसके टॉपिक भी हट जाएँगे। जिन परीक्षाओं का उपयोग पेपर या नोट्स करते हैं, वे हटाई नहीं जा सकतीं।';

  @override
  String get examsDeleted => 'परीक्षा हटा दी गई।';

  @override
  String get examsTitle => 'परीक्षाएँ और टॉपिक';

  @override
  String get examsEmptyTitle => 'कोई परीक्षा नहीं चुनी गई';

  @override
  String get examsEmptyMessage => 'नीचे अपनी परीक्षाएँ चुनें, या अपनी परीक्षा बनाएँ।';

  @override
  String get examsIntro =>
      'हर परीक्षा के अपने विषय और टॉपिक होते हैं। PrepLoop इनसे आपके पेपरों के प्रश्नों को छाँटता है और दिखाता है कि क्या दोहराया जाता है।';

  @override
  String get examsOwnLabel => 'मेरी अपनी परीक्षा (सिर्फ़ आप देखते हैं)';

  @override
  String get examsActions => 'और विकल्प';

  @override
  String get examsManageTile => 'परीक्षाएँ और टॉपिक';

  @override
  String get examsManageTileHint => 'अपनी परीक्षाएँ, विषय और टॉपिक जोड़ें';

  @override
  String get topicsExists => 'इस परीक्षा में यह टॉपिक पहले से है।';

  @override
  String get topicsDraftNeedsPapers => 'पहले इस परीक्षा का कम से कम एक पेपर जोड़ें।';

  @override
  String topicsDeleteTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String get topicsDeleteBody => 'इस टॉपिक वाले प्रश्न “कोई टॉपिक नहीं” पर लौट जाएँगे।';

  @override
  String get topicsDraftTitle => 'AI से टॉपिक का मसौदा बनाएँ?';

  @override
  String get topicsDraftNotice =>
      'इस परीक्षा के आपके पेपरों से अधिकतम 60 प्रश्न AI सेवा को भेजे जाते हैं ताकि वह विषय और टॉपिक सुझा सके। जब तक आप न चुनें कि क्या रखना है, कुछ भी सहेजा नहीं जाता।';

  @override
  String get topicsDraftEmpty => 'AI ने कोई नया टॉपिक नहीं सुझाया।';

  @override
  String topicsDraftSaved(int count) {
    return '$count टॉपिक जोड़े गए।';
  }

  @override
  String topicsScreenTitle(String exam) {
    return '$exam: टॉपिक';
  }

  @override
  String get topicsAdd => 'टॉपिक जोड़ें';

  @override
  String get topicsScreenIntro =>
      'आपके पेपरों के प्रश्न कीवर्ड से इन टॉपिक से मिलाए जाते हैं; हर सुझाव की पुष्टि आप करते हैं। साझा टॉपिक PrepLoop के साथ आते हैं; अपने टॉपिक आप बदल सकते हैं।';

  @override
  String get topicsDraftAction => 'मेरे पेपरों से टॉपिक का मसौदा (AI)';

  @override
  String get topicsEmptyTitle => 'अभी कोई टॉपिक नहीं';

  @override
  String get topicsEmptyMessage =>
      'इस परीक्षा के पाठ्यक्रम के विषय और टॉपिक जोड़ें, जैसे जीव विज्ञान › कोशिका।';

  @override
  String get topicsOwnLabel => 'आपका टॉपिक';

  @override
  String get topicsSharedLabel => 'साझा टॉपिक';

  @override
  String get topicsEdit => 'टॉपिक बदलें';

  @override
  String topicsAddTo(String subject) {
    return '$subject में टॉपिक जोड़ें';
  }

  @override
  String get topicsSubjectHint => 'जैसे जीव विज्ञान';

  @override
  String get topicsNameHint => 'जैसे कोशिका';

  @override
  String get topicsKeywords => 'कीवर्ड (वैकल्पिक)';

  @override
  String get topicsKeywordsHelp =>
      'इस टॉपिक के प्रश्नों में आने वाले शब्द, कॉमा से अलग। न दें तो टॉपिक का नाम इस्तेमाल होगा।';

  @override
  String topicsDraftLabel(int count, String model) {
    return 'आपके $count प्रश्नों से AI सुझाव ($model)। सिर्फ़ वही रखें जो सही हो।';
  }

  @override
  String topicsDraftKeep(int count) {
    return '$count टॉपिक जोड़ें';
  }

  @override
  String get issueUnrecognisedAnswer => 'उत्तर कोई विकल्प नहीं है (जैसे टाइप किया जाने वाला उत्तर)';

  @override
  String sessionCorrectTypedAnswer(String answer) {
    return 'सही उत्तर: $answer';
  }

  @override
  String get sessionTypedAnswerLabel => 'आपका उत्तर';

  @override
  String get sessionTypedAnswerHelp => 'उत्तर टाइप करें, जैसे 12, 2.5 या 3142।';

  @override
  String get sessionTypedAnswerSave => 'उत्तर सहेजें';

  @override
  String resultYourTypedAnswer(String answer) {
    return 'आपका उत्तर: $answer';
  }

  @override
  String get fieldAnswerType => 'उत्तर का प्रकार';

  @override
  String get answerTypeChoice => 'विकल्प';

  @override
  String get answerTypeTyped => 'टाइप किया उत्तर';

  @override
  String get fieldTypedAnswer => 'सही टाइप किया जाने वाला उत्तर';

  @override
  String get fieldTypedAnswerHelp =>
      'संख्याएँ मान से मिलाई जाती हैं (2.5 = 2.50, कभी पूर्णांकित नहीं); बाकी उत्तर बिल्कुल वैसे ही होने चाहिए, स्पेस और बड़े-छोटे अक्षर छोड़कर।';

  @override
  String sharedBankSource(String source) {
    return 'साझा बैंक · $source';
  }

  @override
  String get sharedBankReadOnly =>
      'साझा बैंक से (केवल पढ़ने के लिए), PrepLoop टीम ने अनुमति के साथ साझा किया';

  @override
  String get questionExplanationTitle => 'व्याख्या';

  @override
  String get practiceIncludeShared => 'साझा बैंक शामिल करें';

  @override
  String get practiceIncludeSharedHint =>
      'PrepLoop टीम द्वारा साझा किए गए प्रश्न-पत्रों के सत्यापित प्रश्न (लेबल के साथ)';

  @override
  String get repeatsSharedBank => 'साझा बैंक';

  @override
  String get repeatsSharedEmptyTitle => 'अभी कोई साझा प्रश्न-पत्र नहीं';

  @override
  String get repeatsSharedEmptyMessage =>
      'PrepLoop टीम जिन प्रश्न-पत्रों को साझा करने की अनुमति के साथ साझा करेगी, वे यहाँ दिखेंगे।';

  @override
  String repeatsSmallSample(int papers, int min) {
    return 'छोटा नमूना: $papers प्रश्न-पत्र। $min से कम प्रश्न-पत्रों में, 2 या 3 बार दिखा विषय संयोग हो सकता है।';
  }

  @override
  String get reviewVerifyClean => 'सभी साफ़ प्रश्न सत्यापित करें';

  @override
  String get reviewVerifyCleanTitle => 'साफ़ प्रश्न सत्यापित करें?';

  @override
  String get reviewVerifyCleanBody =>
      'जिन प्रश्नों का उत्तर है और कोई खुली समस्या नहीं है, वे सत्यापित हो जाएँगे। जिन्हें देखना ज़रूरी है, वे समीक्षा के लिए रहेंगे। आप बाद में भी कोई भी प्रश्न बदल सकते हैं।';

  @override
  String reviewVerifyCleanDone(int verified, int left) {
    return '$verified सत्यापित · $left की समीक्षा बाकी';
  }

  @override
  String repeatsBasisShared(int count) {
    return '$count साझा पेपरों के आधार पर';
  }

  @override
  String repeatsBasisSharedYears(int count, int first, int last) {
    return '$count साझा पेपरों के आधार पर ($first–$last)';
  }

  @override
  String get offlineSessionNote =>
      'ऑफ़लाइन अभ्यास: उत्तर इसी डिवाइस पर जाँचे जाते हैं और ऑनलाइन होने पर अपलोड होते हैं।';

  @override
  String get offlineMarkingNote =>
      'इस डिवाइस पर जाँचा गया: हर सही उत्तर पर 1 अंक। अपलोड होने पर सर्वर इसे दोबारा जाँचता है।';

  @override
  String offlineReady(int count) {
    return 'ऑफ़लाइन अभ्यास के लिए $count प्रश्न सहेजे गए';
  }

  @override
  String offlineToUpload(int count) {
    return '$count ऑफ़लाइन सत्र अपलोड होने का इंतज़ार कर रहे हैं';
  }

  @override
  String get issueOptionLabelUnclear => 'स्कैन में विकल्प संख्या साफ़ नहीं है (क्रम जाँचें)';

  @override
  String get examSwitcherChoose => 'परीक्षा चुनें';

  @override
  String get examSwitcherTooltip => 'परीक्षा बदलें';

  @override
  String examSwitcherCurrent(String exam) {
    return 'वर्तमान परीक्षा: $exam';
  }

  @override
  String get examSwitcherTitle => 'कौन-सी परीक्षा?';

  @override
  String get examSwitcherHint =>
      'प्रश्न-पत्र, प्रश्न, अभ्यास और बार-बार आने वाले मॉडल केवल चुनी गई परीक्षा के दिखते हैं।';

  @override
  String get examSwitcherManage => 'परीक्षा जोड़ें या बदलें';

  @override
  String examSwitcherShowing(String exam) {
    return '$exam दिखाया जा रहा है';
  }

  @override
  String get suggestionsTitle => 'सुविधा सुझाएँ';

  @override
  String get suggestionsIntro =>
      'बताएँ कि PrepLoop को और उपयोगी क्या बनाएगा, या आप क्या हटाना चाहेंगे। PrepLoop टीम हर सुझाव पढ़ती है।';

  @override
  String get suggestionsCardMessage => 'कुछ कमी है, या कोई सुविधा परेशान करती है? हमें बताएँ।';

  @override
  String get suggestionsOpen => 'सुझाव लिखें';

  @override
  String get suggestionKindAdd => 'जोड़ें';

  @override
  String get suggestionKindRemove => 'हटाएँ';

  @override
  String get suggestionKindChange => 'बदलें';

  @override
  String get suggestionKindOther => 'अन्य';

  @override
  String get suggestionField => 'आपका सुझाव';

  @override
  String get suggestionHintAdd =>
      'PrepLoop में कौन-सी सुविधा जुड़नी चाहिए, और वह आपकी कैसे मदद करेगी?';

  @override
  String get suggestionHintRemove => 'कौन-सी सुविधा हटनी चाहिए, और क्यों?';

  @override
  String get suggestionHintChange => 'क्या अलग तरह से काम करना चाहिए?';

  @override
  String get suggestionHintOther => 'और कुछ जो आप बताना चाहें';

  @override
  String suggestionTooShort(int count) {
    return 'कम से कम $count अक्षर लिखें।';
  }

  @override
  String get suggestionSend => 'सुझाव भेजें';

  @override
  String get suggestionPrivacy =>
      'आपका सुझाव आपके खाते के साथ सहेजा जाता है, ताकि आप यहाँ उसकी स्थिति देख सकें।';

  @override
  String get suggestionSent => 'धन्यवाद! आपका सुझाव भेज दिया गया।';

  @override
  String get suggestionTooMany => 'आज आपने कई सुझाव भेजे हैं। कृपया कल फिर कोशिश करें।';

  @override
  String get suggestionOffline =>
      'PrepLoop सर्वर तक नहीं पहुँच पा रहे। ऑनलाइन होने पर फिर कोशिश करें।';

  @override
  String get suggestionFailed => 'सुझाव नहीं भेजा जा सका। कृपया फिर कोशिश करें।';

  @override
  String get suggestionsMine => 'आपके सुझाव';

  @override
  String get suggestionsNone => 'आपने अभी तक कोई सुझाव नहीं भेजा है।';

  @override
  String get suggestionStatusNew => 'भेजा गया';

  @override
  String get suggestionStatusRead => 'टीम ने पढ़ा';

  @override
  String get suggestionStatusPlanned => 'योजना में';

  @override
  String get suggestionStatusDone => 'हो गया';

  @override
  String get suggestionStatusDeclined => 'योजना में नहीं';

  @override
  String get syllabusTitle => 'पाठ्यक्रम';

  @override
  String get syllabusMessage => 'यहाँ छूटे विषय जोड़ने के लिए पाठ्यक्रम PDF फिर से आयात करें।';

  @override
  String get syllabusMissingTitle => 'अपना पाठ्यक्रम जोड़ें';

  @override
  String get syllabusMissingMessage =>
      'परीक्षा का पाठ्यक्रम PDF आयात करें: उसके विषय और टॉपिक यहाँ जुड़ जाएँगे, हर एक के साथ दोहराने के बाद टिक करने का बॉक्स।';

  @override
  String get syllabusImport => 'पाठ्यक्रम PDF आयात करें';

  @override
  String get syllabusNothingFound =>
      'इस PDF से कोई टॉपिक नहीं पढ़ा जा सका। उन्हें खुद जोड़ें, या साफ़ प्रति आज़माएँ।';

  @override
  String syllabusDraftLabel(int count, int pages) {
    return 'पाठ्यक्रम से $count टॉपिक पढ़े गए ($pages पृष्ठ)। जो टॉपिक नहीं है, उसका टिक हटाएँ।';
  }

  @override
  String syllabusUnreadable(int count) {
    return '$count पृष्ठ पढ़ने में कठिन थे, इसलिए कुछ टॉपिक छूट सकते हैं।';
  }

  @override
  String get syllabusTruncated =>
      'पाठ्यक्रम में एक बार में जितने आ सकते हैं उससे ज़्यादा टॉपिक हैं; बाकी अलग से आयात करें।';

  @override
  String syllabusPromptTitle(String exam) {
    return 'पहले $exam का पाठ्यक्रम जोड़ें?';
  }

  @override
  String get syllabusPromptMessage =>
      'पाठ्यक्रम आयात करने पर PrepLoop परीक्षा के सभी टॉपिक दिखाता है, आपके प्रश्न उनमें बाँटता है और हर टॉपिक दोहराने के बाद टिक करने देता है। आप इसे बाद में \'परीक्षा और टॉपिक\' में भी जोड़ सकते हैं।';

  @override
  String get syllabusPromptSkip => 'अभी छोड़ें';

  @override
  String topicsRevisedCount(int done, int total) {
    return '$total में से $done टॉपिक दोहराए गए';
  }

  @override
  String get topicRevised => 'दोहराया गया';

  @override
  String topicRevisedCheckbox(String topic) {
    return '$topic दोहराया गया';
  }

  @override
  String get syllabusType => 'पाठ्यक्रम टाइप या पेस्ट करें';

  @override
  String get syllabusTypeHelp =>
      'PDF नहीं है? पाठ्यक्रम यहाँ लिखें: विषय शीर्षक के रूप में, टॉपिक हर पंक्ति में एक या कॉमा से अलग। PrepLoop टॉपिक अलग करके आपको जाँचने के लिए दिखाता है।';

  @override
  String get syllabusTypeField => 'पाठ्यक्रम';

  @override
  String get syllabusTypeExample =>
      'मात्रात्मक योग्यता:\nप्रतिशत, अनुपात, समय और कार्य\nतर्कशक्ति:\n- सादृश्यता\n- कोडिंग-डिकोडिंग';

  @override
  String get syllabusTypeRead => 'टॉपिक खोजें';

  @override
  String get syllabusTypedNothingFound =>
      'कोई टॉपिक नहीं मिला। हर टॉपिक अलग पंक्ति में लिखें, या \"विषय: टॉपिक, टॉपिक\" लिखें।';

  @override
  String syllabusTypedDraftLabel(int count) {
    return 'आपके लिखे में $count टॉपिक मिले। जो टॉपिक नहीं है, उसका टिक हटाएँ।';
  }

  @override
  String get topicsSelect => 'चुनें';

  @override
  String get topicsSelectAll => 'सभी';

  @override
  String topicsSelected(int count) {
    return '$count चुने गए';
  }

  @override
  String topicSelectCheckbox(String topic) {
    return '$topic चुनें';
  }

  @override
  String topicsRemoveSelected(int count) {
    return '$count हटाएँ';
  }

  @override
  String topicsRemoveTitle(int count) {
    return '$count टॉपिक हटाएँ?';
  }

  @override
  String get topicsRemoveBody =>
      'इन टॉपिक के प्रश्न आपके बैंक में बिना टॉपिक के रहेंगे। इनके दोहराने के टिक हट जाएँगे।';

  @override
  String topicsRemoved(int count) {
    return '$count टॉपिक हटाए गए।';
  }

  @override
  String get syllabusTypedName => 'टाइप किया पाठ्यक्रम';

  @override
  String syllabusSectionInfo(int count, String date) {
    return '$count टॉपिक · $date को आयात';
  }

  @override
  String get syllabusRemove => 'यह पाठ्यक्रम और इसके टॉपिक हटाएँ';

  @override
  String syllabusRemoveTitle(String name) {
    return '\"$name\" हटाएँ?';
  }

  @override
  String syllabusRemoveBody(int count) {
    return 'इसके $count टॉपिक भी हट जाएँगे। उनके प्रश्न आपके बैंक में बिना टॉपिक के रहेंगे।';
  }

  @override
  String get paperQuestionsTitle => 'आपके प्रश्न-पत्रों से प्रश्न';

  @override
  String paperQuestionsTitleExam(String exam) {
    return 'आपके $exam प्रश्न-पत्रों से प्रश्न';
  }

  @override
  String paperQuestionsCount(int count) {
    return '$count प्रश्न मिलते हैं';
  }

  @override
  String paperQuestionsNone(String text) {
    return 'आपके आयात किए प्रश्न-पत्रों में \"$text\" से कोई प्रश्न नहीं मिला।';
  }

  @override
  String paperQuestionsSeeAll(int count) {
    return 'सभी $count देखें';
  }

  @override
  String get paperQuestionsOffline => 'PrepLoop सर्वर से जुड़े बिना प्रश्न नहीं खोजे जा सकते।';

  @override
  String get webSearchGoogle => 'Google पर खोजें';

  @override
  String get webSearchLearnMore => 'Google पर और जानें';

  @override
  String get webSearchOpenFailed => 'ब्राउज़र नहीं खुल सका।';

  @override
  String get quickAnswerTitle => 'झटपट AI उत्तर';

  @override
  String get quickAnswerOffer =>
      'अपने पेपरों और नोट्स से AI उत्तर पाएँ, जैसे \"इतिहास के 10 महत्वपूर्ण टॉपिक\" या \"इस पेपर का सारांश\"। आपकी खोज और आपकी सामग्री के मिलते हुए हिस्से AI सेवा को भेजे जाते हैं; सारांश में पूरा पेपर भेजा जाता है।';

  @override
  String get quickAnswerAsk => 'AI से पूछें';

  @override
  String get quickAnswerLoading => 'AI से पूछा जा रहा है…';

  @override
  String quickAnswerCaution(String model) {
    return 'AI ($model) द्वारा लिखा। यह गलत हो सकता है: भरोसा करने से पहले जाँचें, और गहराई से पढ़ने के लिए Google देखें।';
  }

  @override
  String get quickAnswerTurnOff => 'अपने-आप AI उत्तर बंद करें';

  @override
  String get plusTitle => 'PrepLoop Plus';

  @override
  String get plusCardMessage =>
      'मुफ़्त पढ़ाई के साथ AI की मदद: झटपट उत्तर, व्याख्याएँ और अभ्यास प्रश्न।';

  @override
  String get plusOpen => 'PrepLoop Plus देखें';

  @override
  String get plusStatusTitle => 'आपका प्लान';

  @override
  String plusActiveUntil(String date) {
    return 'Plus $date तक सक्रिय है';
  }

  @override
  String get plusInactive => 'मुफ़्त प्लान';

  @override
  String get plusTestLabel => 'टेस्ट सदस्यता: कोई भुगतान नहीं हुआ।';

  @override
  String get plusOperatorLabel => 'PrepLoop टीम ने आपको दिया है।';

  @override
  String plusStartTest(int days) {
    return '$days दिन का टेस्ट शुरू करें';
  }

  @override
  String get plusTestExplained =>
      'यह सर्वर टेस्टिंग के लिए है, इसलिए आप Plus मुफ़्त में आज़मा सकते हैं। कोई शुल्क नहीं लगता।';

  @override
  String get plusEndTest => 'टेस्ट सदस्यता खत्म करें';

  @override
  String get plusNotForSaleYet => 'Plus अभी खरीदा नहीं जा सकता। यह जल्द ही यहाँ मिलेगा।';

  @override
  String get plusIncludesTitle => 'Plus में क्या शामिल है';

  @override
  String get plusFeatureQuickAnswers => 'जब आपके पेपरों में खोज से कुछ न मिले तो झटपट AI उत्तर';

  @override
  String get plusFeatureExplanations => 'आपके पेपरों के प्रश्नों की AI व्याख्याएँ';

  @override
  String get plusFeatureQuestions => 'किसी प्रश्न या कॉन्सेप्ट पर AI अभ्यास प्रश्न';

  @override
  String get plusFeaturePaperTopics => 'पूरे पेपर के लिए AI विषय सुझाव';

  @override
  String get plusFeatureTopicDraft => 'आपके पेपरों से परीक्षा की AI विषय सूची';

  @override
  String plusAllowance(int count) {
    return 'हर महीने $count तक AI अनुरोध।';
  }

  @override
  String plusPurchaseAllowance(int count) {
    return 'खरीदी गई प्रत्येक अवधि में $count AI क्रियाएँ।';
  }

  @override
  String get plusPurchaseUsageTitle => 'इस अवधि में AI का उपयोग';

  @override
  String plusPurchaseEnds(String date) {
    return 'पहुँच की अवधि $date को समाप्त होगी';
  }

  @override
  String get plusAiLabelled => 'AI जो भी लिखता है उस पर AI का लेबल होता है और वह गलत हो सकता है।';

  @override
  String get plusAiOffOnServer => 'इस सर्वर पर AI अभी चालू नहीं है।';

  @override
  String get plusUsageTitle => 'इस महीने AI का उपयोग';

  @override
  String plusUsage(int used, int allowance) {
    return '$allowance में से $used AI अनुरोध उपयोग हुए';
  }

  @override
  String plusResets(String date) {
    return '$date को फिर से शुरू होगा';
  }

  @override
  String get plusFreeTitle => 'सभी के लिए मुफ़्त';

  @override
  String get plusFreeMessage =>
      'पेपर इम्पोर्ट करना, प्रश्न बैंक, अभ्यास, मॉक टेस्ट, रिवीज़न, रिमाइंडर और प्रगति मुफ़्त रहेंगे।';

  @override
  String get plusLoadFailed => 'Plus की जानकारी लोड नहीं हो सकी। अपना कनेक्शन जाँचें।';

  @override
  String get plusChangeFailed => 'यह नहीं हो सका। कृपया फिर से कोशिश करें।';

  @override
  String get searchAnswerTitle => 'आपकी सामग्री से AI उत्तर';

  @override
  String get searchAnswerLoading => 'आपकी सामग्री में खोजा जा रहा है…';

  @override
  String get searchAnswerSources => 'स्रोत';

  @override
  String get searchAnswerUnchecked => 'समीक्षक द्वारा जाँचा नहीं गया';

  @override
  String get searchAnswerNotCovered =>
      'आपकी सामग्री में यह नहीं है। इसके बजाय एक सामान्य AI उत्तर:';

  @override
  String searchAnswerCaution(String model) {
    return 'AI ($model) द्वारा केवल ऊपर के स्रोतों से लिखा। फिर भी यह गलत हो सकता है: जाँचने के लिए स्रोत खोलें।';
  }

  @override
  String get aiReadTitle => 'AI से पढ़ें';

  @override
  String get aiReadNothingFound =>
      'PrepLoop को इस पेपर में प्रश्न नहीं मिले। हो सकता है इसका लेआउट PrepLoop के लिए नया हो। AI पन्नों को किसी व्यक्ति की तरह पढ़ सकता है।';

  @override
  String get aiReadOffer =>
      'प्रश्न छूट गए या गलत बँट गए? AI पन्नों को किसी व्यक्ति की तरह पढ़ सकता है।';

  @override
  String get aiReadButton => 'AI से पढ़ें';

  @override
  String get aiReadAgain => 'AI से फिर पढ़ें';

  @override
  String get aiReadPrivacy =>
      'इस पेपर के पन्ने AI सेवा को भेजे जाते हैं। समीक्षा किए गए प्रश्न बने रहते हैं।';

  @override
  String get aiReadConfirmTitle => 'यह पेपर AI से पढ़ें?';

  @override
  String aiReadConfirmBody(int pages) {
    return 'AI इस पेपर के $pages पन्ने पढ़ेगा (चित्र और पाठ AI सेवा को भेजे जाते हैं)। PrepLoop को मिले जिन प्रश्नों की आपने समीक्षा नहीं की है वे बदल दिए जाएँगे; आपके सत्यापित या अस्वीकृत प्रश्न बने रहेंगे। सत्यापित करने से पहले हर प्रश्न को स्रोत पन्ने से मिलाएँ।';
  }

  @override
  String get aiReadStart => 'AI से पढ़ें';

  @override
  String get aiReadQueued => 'शुरू होने की प्रतीक्षा…';

  @override
  String aiReadProgress(int done, int total) {
    return 'AI पेपर पढ़ रहा है: $total में से पन्ना $done';
  }

  @override
  String get aiReadFailed => 'AI यह पेपर नहीं पढ़ सका। कृपया बाद में फिर कोशिश करें।';

  @override
  String aiReadDoneLabel(int count) {
    return 'AI द्वारा पढ़े गए $count प्रश्न';
  }

  @override
  String get aiReadDoneMessage =>
      'AI गलत पढ़ सकता है। जिन प्रश्नों के शब्द पन्ने पर नहीं हैं, और स्कैन किए पन्नों के प्रश्न, चिह्नित हैं: सत्यापित करने से पहले उन्हें स्रोत पन्ने से मिलाएँ।';

  @override
  String get aiReadSuggestedHint =>
      'PrepLoop इस पेपर का लेआउट ठीक से नहीं पढ़ पाया। AI से पन्ने पढ़वाएँ ताकि आप प्रश्न जाँच सकें।';

  @override
  String get solutionButton => 'हल';

  @override
  String get solutionStandard => 'चरण दर चरण';

  @override
  String get solutionSimple => 'सरल शब्दों में';

  @override
  String get solutionAiLabel => 'AI से बना हल · जाँचा नहीं गया';

  @override
  String get solutionNotConfident => 'AI को पूरा भरोसा नहीं है कि यह हल सही है।';

  @override
  String get solutionFailed => 'हल नहीं मिल सका। फिर कोशिश करें।';

  @override
  String get questionReadByAi => 'AI द्वारा पढ़ा गया';

  @override
  String get issueAiTextMismatch => 'शब्द पन्ने से अलग हैं';

  @override
  String get issueAiReadUnchecked => 'स्कैन से AI द्वारा पढ़ा गया';

  @override
  String get searchAnswerFromPapers => 'आपके पेपरों से';

  @override
  String get searchAnswerSimple => 'आसान शब्दों में (AI)';

  @override
  String conceptsNoResultsPapersAbove(String text) {
    return 'आपके अपने कॉन्सेप्ट में \"$text\" से कुछ नहीं मिला। आपके पेपरों से मिले नतीजे ऊपर दिखाए गए हैं।';
  }

  @override
  String get answerTypeWritten => 'लिखित उत्तर';

  @override
  String get fieldModelAnswer => 'उत्तर (जैसा नोट्स में लिखा है)';

  @override
  String get fieldModelAnswerHelp =>
      'प्रश्न-उत्तर नोट्स और इंटरव्यू प्रश्नों के लिए। इन्हें फ़्लैशकार्ड की तरह दोहराया जाता है, बहुविकल्पी अभ्यास में नहीं।';

  @override
  String get writtenFlashcardsTitle => 'इन नोट्स से फ़्लैशकार्ड';

  @override
  String writtenFlashcardsMessage(int count) {
    return '$count सत्यापित प्रश्नों के लिखित उत्तर हैं। इन्हें फ़्लैशकार्ड की तरह दोहराएँ: आगे प्रश्न, पीछे उत्तर।';
  }

  @override
  String get writtenFlashcardsButton => 'फ़्लैशकार्ड बनाएँ';

  @override
  String get writtenFlashcardsNeedVerify =>
      'इस पेपर में लिखित उत्तर वाले प्रश्न हैं। उन्हें फ़्लैशकार्ड की तरह दोहराने के लिए सत्यापित करें।';

  @override
  String get questionWrittenAnswer => 'लिखित उत्तर';

  @override
  String get focusStartTitle => 'फ़ोकस सत्र शुरू करें';

  @override
  String get focusMinutesLabel => 'कितनी देर?';

  @override
  String focusMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get focusWhatLabel => 'आप किस पर काम करेंगे?';

  @override
  String get focusDoRevision => 'फ़्लैशकार्ड दोहराएँ';

  @override
  String get focusDoPractice => 'प्रश्नों का अभ्यास करें';

  @override
  String get focusDoStudy => 'अपने नोट्स और पेपर पढ़ें';

  @override
  String get focusTip =>
      'सिर्फ़ एक काम। सूचनाएँ बंद करें और फ़ोन दूर रखें। सत्र के बाद 5 मिनट का ब्रेक लें: छोटे ब्रेक याद रखने में मदद करते हैं।';

  @override
  String focusBarLeft(String time) {
    return 'फ़ोकस · $time बाकी';
  }

  @override
  String get focusEnd => 'समाप्त करें';

  @override
  String get focusEndTitle => 'यह फ़ोकस सत्र समाप्त करें?';

  @override
  String focusEndBody(int minutes) {
    return 'आपने $minutes मिनट फ़ोकस किया। वह समय फिर भी गिना जाता है।';
  }

  @override
  String get focusKeepGoing => 'जारी रखें';

  @override
  String get focusDoneTitle => 'फ़ोकस सत्र पूरा हुआ';

  @override
  String focusDoneBody(int minutes) {
    return 'आपने $minutes मिनट फ़ोकस किया। छोटा ब्रेक लें, फिर लौटें।';
  }

  @override
  String focusDoneGoal(int done, int goal) {
    return 'आज का लक्ष्य पूरा: $goal में से $done मिनट।';
  }

  @override
  String focusDoneToday(int done, int goal) {
    return 'आज: $goal में से $done मिनट।';
  }

  @override
  String focusDoneTodayNoGoal(int done) {
    return 'आज: $done मिनट फ़ोकस।';
  }

  @override
  String get focusDoneOk => 'पढ़ाई पर लौटें';

  @override
  String momentumStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लगातार $count दिन',
      one: 'लगातार 1 दिन',
      zero: 'आज अपनी लय शुरू करें',
    );
    return '$_temp0';
  }

  @override
  String get momentumStreakRule =>
      'कोई भी अभ्यास, रिवीज़न या फ़ोकस समय गिना जाता है। हफ़्ते में एक आराम का दिन लय नहीं तोड़ता।';

  @override
  String momentumGoal(int done, int goal) {
    return 'आज $goal में से $done मिनट फ़ोकस';
  }

  @override
  String momentumNoGoal(int done) {
    return 'आज $done मिनट फ़ोकस';
  }

  @override
  String get momentumSetGoal => 'रोज़ का लक्ष्य तय करें';

  @override
  String momentumAnswered(int count) {
    return '$count प्रश्नों के उत्तर दिए';
  }

  @override
  String momentumReviewed(int count) {
    return '$count कार्ड दोहराए';
  }

  @override
  String get momentumStart => 'फ़ोकस सत्र शुरू करें';

  @override
  String momentumRunning(String time) {
    return 'फ़ोकस जारी · $time बाकी';
  }

  @override
  String get quoteAnother => 'और एक';

  @override
  String conceptExamNote(String exam) {
    return '$exam में सहेजा जाएगा। परीक्षा होम से बदलें।';
  }

  @override
  String importExamNote(String exam) {
    return '$exam में जुड़ेगा। किसी दूसरी परीक्षा में जोड़ने के लिए होम से परीक्षा बदलें।';
  }

  @override
  String get examsPreparingFor => 'जिन परीक्षाओं की आप तैयारी कर रहे हैं';

  @override
  String get conceptsNoneInTopic => 'यहाँ अभी कोई कॉन्सेप्ट नहीं। ऊपर के बटन से जोड़ें।';

  @override
  String get masteryNotStarted => 'शुरू नहीं';

  @override
  String get masteryLearning => 'सीख रहे हैं';

  @override
  String get masteryPractising => 'अभ्यास में';

  @override
  String get masteryStrong => 'मज़बूत';

  @override
  String get masteryMastered => 'महारत';

  @override
  String masteryLevelLabel(String level) {
    return 'स्तर: $level';
  }

  @override
  String get masterySyllabusTitle => 'आपका सिलेबस';

  @override
  String get masteryEditSyllabus => 'सिलेबस बदलें';

  @override
  String get masteryAddSyllabus => 'सिलेबस जोड़ें';

  @override
  String get masteryNoSyllabus =>
      'अपना सिलेबस जोड़ें, ताकि उसके विषय और टॉपिक आपके स्तर के साथ यहाँ दिखें।';

  @override
  String masterySubjectProgress(int strong, int total) {
    return '$total में से $strong मज़बूत';
  }

  @override
  String masteryRules(int days, int answers, String strong, int mastered, String masteredPercent) {
    return 'स्तर पिछले $days दिनों से तय होते हैं। सीख रहे हैं: $answers से कम उत्तर। मज़बूत: $strong या अधिक सही। महारत: $mastered+ उत्तर, $masteredPercent या अधिक सही, और दोहराया गया चिह्नित।';
  }

  @override
  String get masteryOffline =>
      'अभ्यास के नतीजों के लिए इंटरनेट चाहिए, इसलिए स्तर सिर्फ़ आपके फ़्लैशकार्ड और दोहराए गए चिह्नों से तय हैं।';

  @override
  String masteryNoAnswers(int days) {
    return 'पिछले $days दिनों में अभ्यास का कोई उत्तर नहीं';
  }

  @override
  String get masteryNextNotStarted => 'कुछ अभ्यास प्रश्नों या एक कॉन्सेप्ट से शुरू करें।';

  @override
  String masteryNextLearning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अपना स्तर देखने के लिए $count और प्रश्नों के उत्तर दें।',
      one: 'अपना स्तर देखने के लिए 1 और प्रश्न का उत्तर दें।',
    );
    return '$_temp0';
  }

  @override
  String masteryNextPractising(String percent) {
    return '$percent सही का लक्ष्य रखें, और इसके फ़्लैशकार्ड याद रखें।';
  }

  @override
  String masteryNextStrong(int answers, String percent) {
    return 'महारत के लिए: $answers+ उत्तर, $percent सही, फिर इसे दोहराया गया चिह्नित करें।';
  }

  @override
  String get masteryNextMastered => 'महारत हासिल। इसे बनाए रखने के लिए बीच-बीच में दोहराएँ।';

  @override
  String get masteryPractise => 'अभ्यास करें';

  @override
  String get masteryAddConcept => 'कॉन्सेप्ट जोड़ें';

  @override
  String get masteryUpdateFailed => 'यह सहेजा नहीं जा सका। कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get recallOffer => 'ब्रेक से पहले: 2 मिनट की याद-जाँच इसे पक्का करने में मदद करती है।';

  @override
  String get recallStart => 'याद-जाँच';

  @override
  String get recallTitle => 'याद-जाँच';

  @override
  String get recallWritePrompt => 'अपने नोट्स देखे बिना, अभी पढ़े गए मुख्य बिंदु लिखें।';

  @override
  String get recallWriteHint => 'तथ्य, सूत्र, चरण, उदाहरण…';

  @override
  String get recallWhy => 'याद से निकालना, दोबारा पढ़ने से ज़्यादा पक्का करता है।';

  @override
  String get recallInMyHead => 'मैंने मन में याद किया';

  @override
  String get recallCheckNow => 'अपने नोट्स से मिलाएँ';

  @override
  String get recallComparePrompt => 'अब अपने नोट्स या पेपर खोलकर मिलाएँ। आपको कितना याद था?';

  @override
  String get recallBack => 'पीछे';

  @override
  String get recallAlmostAll => 'लगभग सब';

  @override
  String get recallMost => 'ज़्यादातर';

  @override
  String get recallHalf => 'लगभग आधा';

  @override
  String get recallLittle => 'थोड़ा ही';

  @override
  String get recallAdviceAlmostAll => 'बहुत अच्छी याद। कुछ दिनों में फिर दोहराने से यह बनी रहेगी।';

  @override
  String get recallAdviceMost => 'अच्छा। जो छूट गया उसे नोट्स में जोड़ें; पहले उन्हीं को दोहराएँ।';

  @override
  String get recallAdviceHalf =>
      'पहली बार के बाद यह सामान्य है। सिर्फ़ छूटे हिस्से फिर पढ़ें, और कल फिर याद करके देखें।';

  @override
  String get recallAdviceLittle =>
      'यह जानना उपयोगी है, असफलता नहीं: याद करने की कोशिश ही इसे पक्का करती है। सामग्री फिर पढ़ें, फिर छोटी याद-जाँच करें।';

  @override
  String get recallSaveHint =>
      'अपने नोट्स को कॉन्सेप्ट के रूप में सहेजें, ताकि वे रिवीज़न में फिर आएँ।';

  @override
  String get recallSaveConcept => 'कॉन्सेप्ट के रूप में सहेजें';

  @override
  String get recallDone => 'हो गया';

  @override
  String momentumRecallChecks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count याद-जाँच',
      one: '1 याद-जाँच',
    );
    return '$_temp0';
  }

  @override
  String get weeklyTitle => 'साप्ताहिक समीक्षा';

  @override
  String weeklyRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get weeklyLastPlan => 'पिछली बार आपकी योजना थी';

  @override
  String get weeklyNumbersTitle => 'आपके पिछले 7 दिन';

  @override
  String get weeklyActiveDays => 'जिन दिनों आपने पढ़ाई की';

  @override
  String weeklyOfDays(int count, int total) {
    return '$total में से $count';
  }

  @override
  String get weeklyFocus => 'फ़ोकस समय';

  @override
  String get weeklyAnswered => 'उत्तर दिए गए प्रश्न';

  @override
  String weeklyAnsweredAccuracy(int answered, String percent) {
    return '$answered · $percent सही';
  }

  @override
  String get weeklyReviews => 'फ़्लैशकार्ड रिवीज़न';

  @override
  String get weeklyRecall => 'याद-जाँच';

  @override
  String weeklyBefore(String value) {
    return 'पिछला हफ़्ता: $value';
  }

  @override
  String get weeklyNoData => 'उपलब्ध नहीं';

  @override
  String get weeklyRules =>
      'पिछले 7 दिन (आज सहित) की तुलना उससे पहले के 7 दिनों से। सिर्फ़ वही गिना जाता है जो आपने सच में किया।';

  @override
  String get weeklyOffline => 'अभ्यास के उत्तरों के लिए इंटरनेट चाहिए, इसलिए वे अभी नहीं दिख रहे।';

  @override
  String get weeklyNextTitle => 'अगला हफ़्ता';

  @override
  String get weeklyWeakIntro => 'अपने सबसे कमज़ोर टॉपिक से शुरू करें:';

  @override
  String get weeklyNoWeak =>
      'अभी कोई कमज़ोर टॉपिक नहीं। अभ्यास जारी रखें: 10 उत्तरों के बाद टॉपिक आँके जाते हैं।';

  @override
  String weeklyDueCards(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अगले 7 दिनों में $count फ़्लैशकार्ड बाकी।',
      one: 'अगले 7 दिनों में 1 फ़्लैशकार्ड बाकी।',
      zero: 'अगले 7 दिनों में कोई फ़्लैशकार्ड बाकी नहीं।',
    );
    return '$_temp0';
  }

  @override
  String get weeklyReflectTitle => 'सोचें';

  @override
  String get weeklyWentWell => 'इस हफ़्ते क्या अच्छा रहा?';

  @override
  String get weeklyNextWeek => 'अगले हफ़्ते आप क्या अलग करेंगे?';

  @override
  String get weeklyPrivate =>
      'सिर्फ़ इसी डिवाइस पर सहेजा गया। अगले हफ़्ते की समीक्षा में आपकी योजना दिखेगी।';

  @override
  String get weeklySave => 'सहेजें';

  @override
  String get weeklySaved => 'सहेजा गया। अगले हफ़्ते मिलते हैं।';

  @override
  String get weeklyHomeTitle => 'आपकी साप्ताहिक समीक्षा तैयार है';

  @override
  String get weeklyHomeMessage => 'दो मिनट: अपना हफ़्ता देखें, आगे क्या करना है चुनें।';

  @override
  String get weeklyHomeOpen => 'खोलें';

  @override
  String get aiErrorPlusRequired => 'AI सुविधाएँ PrepLoop Plus का हिस्सा हैं।';

  @override
  String get aiErrorAllowanceUsed => 'आपने अपनी वर्तमान अवधि के AI अनुरोध इस्तेमाल कर लिए हैं।';

  @override
  String get plusSee => 'Plus देखें';

  @override
  String get plusPromptSearch =>
      'आपके पेपरों से AI उत्तर, आसान शब्दों में, PrepLoop Plus का हिस्सा हैं।';

  @override
  String get plusPromptRead => 'AI से पेपर पढ़वाना PrepLoop Plus का हिस्सा है।';

  @override
  String get plusPromptSolution => 'AI से चरण-दर-चरण हल PrepLoop Plus का हिस्सा है।';

  @override
  String get todayTitle => 'आज';

  @override
  String todayTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'करने के लिए $count काम',
      one: 'करने के लिए 1 काम',
    );
    return '$_temp0';
  }

  @override
  String get todayNothingPlanned =>
      'अभी कुछ तय नहीं है। कुछ अभ्यास प्रश्नों से शुरू करें, या अभ्यास के लिए एक पेपर जोड़ें।';

  @override
  String get todayImportPaper => 'पेपर जोड़ें';

  @override
  String get importFindingQuestions => 'पेज पढ़ लिए · प्रश्न खोजे जा रहे हैं…';

  @override
  String importNeedALook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count को देखना है',
      one: '1 को देखना है',
      zero: 'सब ठीक लगते हैं',
    );
    return '$_temp0';
  }

  @override
  String importReadyNotice(String file, String result) {
    return '$file तैयार है: $result';
  }

  @override
  String importFailedNotice(String file) {
    return '$file पढ़ा नहीं जा सका। कारण देखने के लिए अपने पेपर खोलें।';
  }

  @override
  String get importReview => 'देखें';

  @override
  String get importOpenPapers => 'खोलें';

  @override
  String importOnHome(String file, String status) {
    return '$file जोड़ा जा रहा है: $status';
  }

  @override
  String get repeatsKindRepeated => 'दोहराए गए';

  @override
  String get repeatsKindNotRepeated => 'न दोहराए गए';

  @override
  String get notRepeatedWhatTitle => 'इन पेपरों में क्या नहीं पूछा गया';

  @override
  String get notRepeatedNotAPrediction =>
      'यह सिर्फ़ ऊपर गिने गए पेपरों के बारे में है। यह कोई भविष्यवाणी नहीं: जो टॉपिक इन पेपरों में नहीं आया, वह फिर भी पूछा जा सकता है। कम पेपरों पर यहाँ कई टॉपिक दिखेंगे।';

  @override
  String notRepeatedWithoutTopic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count प्रश्नों का अभी कोई टॉपिक नहीं, इसलिए कुछ नीचे के टॉपिक के हो सकते हैं। हर पेपर की समीक्षा स्क्रीन पर टॉपिक दें।',
      one: '1 प्रश्न का अभी कोई टॉपिक नहीं, इसलिए वह नीचे के किसी टॉपिक का हो सकता है। उसके पेपर की समीक्षा स्क्रीन पर टॉपिक दें।',
    );
    return '$_temp0';
  }

  @override
  String notRepeatedNotSeenTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सिलेबस के $count टॉपिक नहीं आए',
      one: 'सिलेबस का 1 टॉपिक नहीं आया',
      zero: 'सिलेबस के टॉपिक जो नहीं आए',
    );
    return '$_temp0';
  }

  @override
  String get notRepeatedNoSyllabus =>
      'अपना सिलेबस जोड़ें, ताकि दिखे कि उसके कौन से टॉपिक आपके पेपरों में नहीं आए।';

  @override
  String get notRepeatedAllSeen => 'सिलेबस का हर टॉपिक इन पेपरों में कम से कम एक बार आया है।';

  @override
  String get notRepeatedStudy => 'पढ़ें';

  @override
  String notRepeatedOnceTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count टॉपिक सिर्फ़ एक पेपर में आए',
      one: '1 टॉपिक सिर्फ़ एक पेपर में आया',
    );
    return '$_temp0';
  }

  @override
  String get notRepeatedOnceNote =>
      'एक बार पूछा गया, बाकी पेपरों में नहीं दोहराया गया (सिर्फ़ समीक्षा किए गए प्रश्न)।';

  @override
  String notRepeatedTypesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रश्न-प्रकार अभी नहीं आए',
      one: '1 प्रश्न-प्रकार अभी नहीं आया',
    );
    return '$_temp0';
  }

  @override
  String get notRepeatedTypesNote =>
      'जो टॉपिक आए, उनके ज्ञात प्रश्न-प्रकार जिनका इन पेपरों में इस्तेमाल नहीं हुआ।';

  @override
  String get starterTitle => 'शुरुआती पेपर';

  @override
  String starterReady(int papers, String exam, int questions) {
    String _temp0 = intl.Intl.pluralLogic(
      papers,
      locale: localeName,
      other: '$exam के $papers पिछले पेपर अभ्यास के लिए तैयार हैं: $questions जाँचे गए प्रश्न।',
      one: '$exam का 1 पिछला पेपर अभ्यास के लिए तैयार है: $questions जाँचे गए प्रश्न।',
    );
    return '$_temp0';
  }

  @override
  String get starterPractise => 'अभ्यास करें';

  @override
  String get starterRepeats => 'दोहराए जाने वाले टॉपिक';

  @override
  String starterSeeShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count शुरुआती पेपर देखें',
      one: '1 शुरुआती पेपर देखें',
    );
    return '$_temp0';
  }

  @override
  String starterPapersShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पेपर',
      one: '1 पेपर',
    );
    return '$_temp0';
  }

  @override
  String get learnStartTitle => 'आप कैसे शुरू करना चाहते हैं?';

  @override
  String get learnOptionLearn => 'यह टॉपिक मेरे लिए नया है: पहले सिखाइए';

  @override
  String get learnOptionLearnHint =>
      'मुख्य बिंदु, एक हल किया हुआ उदाहरण और आम गलतियों के साथ एक छोटा पाठ।';

  @override
  String get learnOptionTest => 'मुझे यह टॉपिक आता है: मेरी जाँच कीजिए';

  @override
  String get learnOptionTestHint => 'आपकी समझ जाँचने वाले प्रश्न, व्याख्या के साथ।';

  @override
  String get learnOptionPaper => 'पिछले वर्ष का पेपर इम्पोर्ट करें';

  @override
  String get learnOptionPaperHint =>
      'PDF अपलोड करें: PrepLoop उसके प्रश्न, उत्तर और टॉपिक ढूँढता है।';

  @override
  String get learnNeedsAi => 'इसके लिए AI सहायता चाहिए, जो अभी उपलब्ध नहीं है।';

  @override
  String get learnPlusMessage => 'पाठ और जाँच AI से बनते हैं, जो PrepLoop Plus का हिस्सा है।';

  @override
  String get learnPickTitle => 'टॉपिक चुनें';

  @override
  String get learnPickSyllabus => 'आपके सिलेबस से';

  @override
  String get learnPickNoSyllabus =>
      'सिलेबस के टॉपिक से चुनने के लिए सिलेबस जोड़ें, या नीचे टॉपिक लिखें।';

  @override
  String get learnPickTyped => 'या टॉपिक लिखें';

  @override
  String get learnPickTypedHint => 'जैसे प्रतिशत, साधारण ब्याज';

  @override
  String get learnPickGo => 'आगे बढ़ें';

  @override
  String get learnPickSends => 'टॉपिक का नाम AI सेवा को भेजा जाता है। और कुछ साझा नहीं होता।';

  @override
  String learnLessonTitle(String topic) {
    return 'सीखें: $topic';
  }

  @override
  String get learnLessonLoading => 'आपका पाठ लिखा जा रहा है…';

  @override
  String get learnOverview => 'यह क्या है';

  @override
  String get learnKeyPoints => 'मुख्य बिंदु';

  @override
  String get learnExample => 'हल किया हुआ उदाहरण';

  @override
  String get learnShowAnswer => 'उत्तर दिखाएँ';

  @override
  String get learnMistakes => 'आम गलतियाँ';

  @override
  String get learnNotConfident =>
      'AI को इस पाठ पर पूरा भरोसा नहीं था। इसे अपनी किताब या नोट्स से मिलाएँ।';

  @override
  String learnCaution(String model) {
    return 'AI ($model) द्वारा लिखा गया, किसी ने जाँचा नहीं है। यह गलत हो सकता है: भरोसा करने से पहले जाँच लें।';
  }

  @override
  String get learnAiLabel => 'AI द्वारा बनाया गया · जाँचा नहीं गया';

  @override
  String get learnTestMe => 'मेरी जाँच करें';

  @override
  String get learnSaveConcept => 'कॉन्सेप्ट के रूप में सहेजें';

  @override
  String learnQuizTitle(String topic) {
    return 'जाँच: $topic';
  }

  @override
  String get learnQuizLoading => 'आपके प्रश्न लिखे जा रहे हैं…';

  @override
  String get learnQuizNote =>
      'AI प्रश्न, किसी पेपर से नहीं और जाँचे नहीं गए। ये आपकी प्रगति में नहीं गिने जाते।';

  @override
  String learnQuizProgress(int current, int total) {
    return 'प्रश्न $current / $total';
  }

  @override
  String get learnQuizCorrect => 'सही।';

  @override
  String learnQuizWrong(String option) {
    return 'सही नहीं। उत्तर है $option।';
  }

  @override
  String get learnQuizNext => 'अगला';

  @override
  String get learnQuizFinish => 'मेरा परिणाम देखें';

  @override
  String learnQuizScore(int correct, int total) {
    return '$total में से $correct सही';
  }

  @override
  String get learnQuizKnowsIt =>
      'आपको यह टॉपिक अच्छी तरह आता है। इसे मज़बूत रखने के लिए पेपर के प्रश्नों का अभ्यास करें।';

  @override
  String get learnQuizPartly =>
      'आपको इसके कुछ हिस्से आते हैं। छूटे बिंदुओं के लिए पाठ पढ़ें, फिर नए प्रश्न आज़माएँ।';

  @override
  String get learnQuizLearnFirst => 'इस टॉपिक को पहले सीखना होगा। पाठ से शुरू करें।';

  @override
  String learnQuizRules(String knowIt, String partly, int min) {
    return 'आता है: $knowIt या अधिक सही। आंशिक: $partly या अधिक। कम से कम $min प्रश्नों पर ही आँका जाता है।';
  }

  @override
  String get learnQuizAgain => 'नए प्रश्न';

  @override
  String get learnQuizLearn => 'यह टॉपिक सीखें';

  @override
  String get learnQuizDone => 'हो गया';

  @override
  String get learnTopicLearn => 'सीखें';

  @override
  String get learnTopicTest => 'जाँचें';

  @override
  String get plusFeatureLessons => 'किसी भी टॉपिक पर AI पाठ और जाँच';

  @override
  String learnConceptSource(String model) {
    return 'AI पाठ ($model), जाँचा नहीं गया';
  }

  @override
  String get learnQuizQuestionLabel => 'AI प्रश्न · किसी पेपर से नहीं';

  @override
  String get learnQuizKeyCaveat =>
      'यह उत्तर AI ने चुना है और किसी ने जाँचा नहीं है। गलत लगे तो अपनी किताब पर भरोसा करें।';

  @override
  String get learnQuizTooFew => 'इस टॉपिक को आँकने के लिए प्रश्न बहुत कम हैं। नए प्रश्न आज़माएँ।';

  @override
  String paperActionsTitle(String name) {
    return '$name';
  }

  @override
  String get paperSolve => 'यह पेपर हल करें';

  @override
  String paperSolveHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रश्न, एक-एक करके: विकल्प चुनें या अपना उत्तर लिखें।',
      one: '1 प्रश्न, एक-एक करके: विकल्प चुनें या अपना उत्तर लिखें।',
    );
    return '$_temp0';
  }

  @override
  String get paperSolveNotReady => 'PrepLoop को इस पेपर के प्रश्न मिलने के बाद उपलब्ध।';

  @override
  String get paperRead => 'यह पेपर पढ़ें';

  @override
  String get paperReadHint => 'PDF को ठीक वैसे ही देखें जैसे आपने अपलोड किया था।';

  @override
  String get paperReview => 'प्रश्नों की समीक्षा करें और सुधारें';

  @override
  String get paperReviewHint => 'PrepLoop ने PDF से जो पढ़ा, उसे जाँचें और ठीक करें।';

  @override
  String paperReadTitle(String name) {
    return 'पढ़ें: $name';
  }

  @override
  String paperPageOf(int page, int total) {
    return 'पृष्ठ $page / $total';
  }

  @override
  String get paperPageFailed => 'यह पृष्ठ लोड नहीं हो सका।';

  @override
  String paperSolveTitle(String name) {
    return 'हल करें: $name';
  }

  @override
  String get paperSolveEmpty => 'इस पेपर में अभी कोई प्रश्न नहीं मिला।';

  @override
  String paperSolveProgress(int current, int total) {
    return 'प्रश्न $current / $total';
  }

  @override
  String paperSolveNumber(int number) {
    return 'पेपर में प्र. $number';
  }

  @override
  String paperSolveScore(int correct, int answered) {
    return '$answered में से $correct सही';
  }

  @override
  String get paperSolveUnreviewed =>
      'आपकी PDF से अपने-आप पढ़ा गया और अभी समीक्षा नहीं हुई, इसलिए इसमें पढ़ने की गलतियाँ हो सकती हैं।';

  @override
  String get paperSolveCorrect => 'सही।';

  @override
  String paperSolveWrong(String label) {
    return 'सही नहीं। उत्तर है ($label)।';
  }

  @override
  String get paperSolveNoKey => 'आपका पेपर इस प्रश्न का उत्तर नहीं देता।';

  @override
  String get paperSolveTypeAnswer => 'आपका उत्तर';

  @override
  String get paperSolveCheck => 'जाँचें';

  @override
  String paperSolveTypedWrong(String answer) {
    return 'सही नहीं। पेपर का उत्तर है $answer।';
  }

  @override
  String get paperSolveCheckAi => 'AI से जाँचें';

  @override
  String get paperSolveCheckingAi => 'AI आपका उत्तर जाँच रहा है…';

  @override
  String get paperSolveShowPaperAnswer => 'पेपर का उत्तर दिखाएँ';

  @override
  String get paperSolvePaperAnswer => 'आपके पेपर में उत्तर';

  @override
  String get paperSolveVerdictCorrect => 'आपका उत्तर सही है।';

  @override
  String get paperSolveVerdictPartly => 'आपका उत्तर आंशिक रूप से सही है।';

  @override
  String get paperSolveVerdictIncorrect => 'आपका उत्तर सही नहीं है।';

  @override
  String get paperSolveIdeal => 'एक अच्छा उत्तर';

  @override
  String get paperSolvePaperAgrees => 'AI का उत्तर आपके पेपर के उत्तर से मेल खाता है।';

  @override
  String get paperSolvePaperDiffers =>
      'AI का उत्तर आपके पेपर के उत्तर से अलग है। अपनी किताब या नोट्स देखें।';

  @override
  String get paperSolveNotConfident => 'AI को इस पर पूरा भरोसा नहीं था।';

  @override
  String paperSolveAiCaution(String model) {
    return 'AI ($model) द्वारा जाँचा गया, किसी व्यक्ति द्वारा नहीं। यह गलत हो सकता है।';
  }

  @override
  String get paperSolveExplanation => 'व्याख्या';

  @override
  String paperSolveUnmarked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जाँचे नहीं गए (उत्तर कुंजी नहीं)',
      one: '1 जाँचा नहीं गया (उत्तर कुंजी नहीं)',
    );
    return '$_temp0';
  }

  @override
  String get paperSolveNoOptions =>
      'इस प्रश्न के विकल्प आपकी PDF से पढ़े नहीं जा सके, इसलिए यहाँ उत्तर नहीं दिया जा सकता। पेपर की समीक्षा स्क्रीन पर इसे ठीक करें।';

  @override
  String get paperSolveAiNoFigures =>
      'यह प्रश्न एक चित्र पर निर्भर है, इसलिए AI उत्तर नहीं जाँच सकता।';

  @override
  String get conceptAiLabelKept => 'AI पाठ से बनाया गया: इस पर हमेशा AI-निर्मित का लेबल रहेगा।';

  @override
  String topicSecondsPerAnswer(String seconds) {
    return 'प्रति उत्तर $seconds सेकंड';
  }

  @override
  String topicRepeatedMistakes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रश्न एक से अधिक बार गलत',
      one: '1 प्रश्न एक से अधिक बार गलत',
    );
    return '$_temp0';
  }

  @override
  String get reasonOftenForgotten => 'अक्सर भूले गए';

  @override
  String get reasonRepeatedMistakes => 'वही गलतियाँ दोबारा';

  @override
  String get reasonSlower => 'आपकी सामान्य गति से धीमा';

  @override
  String planRefreshTitle(String topic) {
    return '$topic दोहराएँ';
  }

  @override
  String reasonNotPractisedFor(int days) {
    return '$days दिनों से अभ्यास नहीं किया';
  }

  @override
  String progressRulesMore(int mistakes, String factor, int timed, int days) {
    return 'कोई टॉपिक तब भी कमज़ोर है जब उसके $mistakes या अधिक प्रश्न दो सत्रों में गलत हुए हों, या उसके उत्तरों में आपके सामान्य समय का $factor गुना समय लगे ($timed समय दर्ज उत्तरों के बाद)। $days दिनों से अभ्यास न किया गया टॉपिक दोहराने के लिए सुझाया जाता है।';
  }

  @override
  String get readinessTitle => 'तैयारी';

  @override
  String readinessCoverage(int practised, int topics) {
    return 'सिलेबस के $topics में से $practised टॉपिक का अभ्यास किया';
  }

  @override
  String readinessStrong(int strong) {
    return '$strong मज़बूत या पूर्ण';
  }

  @override
  String readinessSubject(int practised, int topics, int strong) {
    return '$practised/$topics अभ्यास किया · $strong मज़बूत';
  }

  @override
  String get readinessNoSyllabus =>
      'सिलेबस का कितना हिस्सा पूरा हुआ, यह देखने के लिए अपने सिलेबस के टॉपिक जोड़ें।';

  @override
  String get readinessEvidenceTitle => 'अब तक के प्रमाण';

  @override
  String readinessRecent(int answers, int days, String percent) {
    return 'पिछले $days दिनों में $answers उत्तर, $percent सही';
  }

  @override
  String readinessNoRecent(int days) {
    return 'पिछले $days दिनों में कोई अभ्यास उत्तर नहीं।';
  }

  @override
  String get readinessOffline => 'अभ्यास के प्रमाण के लिए इंटरनेट चाहिए।';

  @override
  String readinessMocks(int count, int days, String score, String max, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मॉक टेस्ट',
      one: '1 मॉक टेस्ट',
    );
    return 'पिछले $days दिनों में $_temp0; पिछला: $date को $max में से $score';
  }

  @override
  String get readinessNoMock => 'अभी तक कोई मॉक टेस्ट जमा नहीं किया।';

  @override
  String get readinessNotPrediction =>
      'यह दिखाता है कि आपने क्या पूरा किया है और अब तक आपके उत्तर क्या बताते हैं। यह आपके परिणाम का अनुमान नहीं है।';

  @override
  String get settingsAppLanguage => 'ऐप';

  @override
  String get settingsContentLanguage => 'पेपर, सिलेबस और नोट्स';

  @override
  String get settingsContentLanguageHint =>
      'पेपर, सिलेबस या नोट जोड़ते समय यही पहले चुनी रहती है; हर बार दूसरी भाषा भी चुन सकते हैं।';

  @override
  String get settingsAiLanguage => 'AI पाठ और जाँच';

  @override
  String get settingsAiLanguageHint => 'AI व्याख्याएँ उसी भाषा में लिखी जाती हैं जिसमें प्रश्न है।';

  @override
  String get languageSameAsApp => 'ऐप जैसी';

  @override
  String get mockSectionsIndicative =>
      'सूचना में यह खंड-विभाजन केवल सांकेतिक है; असली पेपर अलग हो सकते हैं';

  @override
  String studyTopicsHeading(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपके पेपरों से $count टॉपिक',
      one: 'आपके पेपरों से 1 टॉपिक',
    );
    return '$_temp0';
  }

  @override
  String studyTopicsFewer(int found, int requested) {
    return 'आपके पेपर आपके पूछे $requested में से $found टॉपिक ही बताते हैं।';
  }

  @override
  String get studyTopicsNote =>
      'क्रम इस पर है कि आपके पेपर हर टॉपिक को कितना बताते हैं। यह परीक्षा का अनुमान नहीं है।';

  @override
  String get studyNotConfident =>
      'AI को इसके कुछ हिस्सों पर भरोसा नहीं था: पाठ अस्पष्ट हो सकता है या पेपर अलग बात कह सकते हैं।';

  @override
  String studyCaution(String model) {
    return 'AI ($model) ने आपके पेपरों से लिखा। यह फिर भी गलत हो सकता है: जाँचने के लिए स्रोत खोलें।';
  }

  @override
  String studySourcePage(int page) {
    return 'पेज $page';
  }

  @override
  String get studyChoosePaper => 'किस पेपर का सारांश चाहिए?';

  @override
  String get studyNoPapers => 'पहले कोई पेपर जोड़ें, फिर उसका सारांश माँगें।';

  @override
  String paperSummaryHeading(String name) {
    return '$name का सारांश';
  }

  @override
  String paperSummaryTitle(String name) {
    return 'सारांश: $name';
  }

  @override
  String paperSummaryPartial(int read, int total) {
    return 'यह पेपर पूरा पढ़ने के लिए बहुत लंबा है: यह पाठ वाले $total में से पहले $read पेज बताता है।';
  }

  @override
  String get paperSummaryLoading => 'पूरा पेपर पढ़ा जा रहा है। इसमें एक मिनट लग सकता है…';

  @override
  String get paperSummaryNoText =>
      'इस पेपर में पढ़ने योग्य पाठ नहीं मिला, इसलिए सारांश नहीं बन सकता।';

  @override
  String get paperSummarize => 'इस पेपर का सारांश';

  @override
  String get paperSummarizeHint =>
      'पूरा पेपर 10-15 सरल बिंदुओं में। इसका पाठ AI सेवा को भेजा जाता है।';

  @override
  String get ladderTitle => 'चैलेंज लैडर';

  @override
  String get ladderTagline => '5 प्रश्न। हर अगला और कठिन। आप कितना ऊपर चढ़ सकते हैं?';

  @override
  String ladderBest(int step, String topic) {
    return 'आपका सर्वश्रेष्ठ: $topic में चरण $step';
  }

  @override
  String get ladderAnyTopic => 'कोई भी टॉपिक';

  @override
  String get ladderPickTopic => 'टॉपिक चुनें';

  @override
  String get ladderSearchTopics => 'टॉपिक खोजें';

  @override
  String ladderTopicPapers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपके $count पेपरों में',
      one: 'आपके 1 पेपर में',
    );
    return '$_temp0';
  }

  @override
  String get ladderHonestNote =>
      'आपके पेपरों के पैटर्न से AI द्वारा लिखे अभ्यास प्रश्न। ये पिछले पेपरों के प्रश्न नहीं हैं, और न ही परीक्षा का अनुमान।';

  @override
  String get ladderWebOnly =>
      'इस टॉपिक पर आपके पास अभी जाँचे हुए प्रश्न नहीं हैं, इसलिए ये प्रश्न केवल वेब संदर्भों से बनेंगे।';

  @override
  String get ladderStart => 'चढ़ना शुरू करें';

  @override
  String get ladderConsentTitle => 'शुरू करने से पहले';

  @override
  String get ladderConsentBody =>
      'अभ्यास प्रश्न बनाने के लिए आपके जोड़े गए पेपरों के प्रश्न AI सेवा को भेजे जाते हैं। टॉपिक का नाम वेब खोज में भी उपयोग होता है।';

  @override
  String get ladderConsentYes => 'आगे बढ़ें';

  @override
  String get ladderConsentNo => 'अभी नहीं';

  @override
  String get ladderWriting => 'आपकी लैडर बन रही है…';

  @override
  String get ladderWritingHint =>
      'हर प्रश्न लिखा जाता है, फिर उसके उत्तर की जाँच के लिए अलग से हल किया जाता है।';

  @override
  String ladderStepLabel(int step, String difficulty) {
    return 'चरण $step · $difficulty';
  }

  @override
  String ladderStepOf(int step, int total, String difficulty) {
    return 'चरण $step/$total · $difficulty';
  }

  @override
  String get ladderEasy => 'आसान';

  @override
  String get ladderMedium => 'मध्यम';

  @override
  String get ladderMediumHard => 'मध्यम-कठिन';

  @override
  String get ladderHard => 'कठिन';

  @override
  String get ladderExtremeHard => 'अत्यंत कठिन';

  @override
  String ladderBasisPapers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पैटर्न आपके $count पेपरों में मिला',
      one: 'पैटर्न आपके 1 पेपर में मिला',
    );
    return '$_temp0';
  }

  @override
  String get ladderBasisWeb => 'पैटर्न वेब संदर्भों से';

  @override
  String ladderBasisBoth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पैटर्न आपके $count पेपरों और वेब संदर्भों में मिला',
      one: 'पैटर्न आपके 1 पेपर और वेब संदर्भों में मिला',
    );
    return '$_temp0';
  }

  @override
  String ladderFromPapers(String paper) {
    return 'आपके पेपरों से · $paper';
  }

  @override
  String ladderTimer(int seconds) {
    return 'टाइमर (लक्ष्य $seconds सेकंड)';
  }

  @override
  String ladderTimerRunning(int elapsed, int seconds) {
    return '$seconds में से $elapsed सेकंड';
  }

  @override
  String get ladderRight => 'सही';

  @override
  String get ladderWrong => 'गलत';

  @override
  String get ladderSolution => 'हल';

  @override
  String get ladderShortcut => 'शॉर्टकट';

  @override
  String get ladderNext => 'अगला चरण';

  @override
  String get ladderSeeResults => 'परिणाम देखें';

  @override
  String get ladderResultsTitle => 'आपकी चढ़ाई';

  @override
  String ladderScore(int correct, int total) {
    return '$total में से $correct सही';
  }

  @override
  String ladderTime(int minutes, int seconds) {
    return 'समय: $minutes मिनट $seconds सेकंड';
  }

  @override
  String get ladderPartlyRight => 'आंशिक रूप से सही';

  @override
  String ladderMarks(String marks, String possible) {
    return 'अंक: $possible में से $marks';
  }

  @override
  String get ladderCorrectAnswer => 'सही उत्तर';

  @override
  String get descriptiveTitle => 'लिखित उत्तर';

  @override
  String get descriptiveTagline =>
      'एक विषय पर पाँच प्रश्न, हर अगला अधिक माँगता है, अनुमानित अंकों के साथ।';

  @override
  String get descriptiveNoTopics => 'पहले इस परीक्षा में विषय जोड़ें।';

  @override
  String get descriptiveIntro =>
      'आप पाँच अभ्यास प्रश्नों के उत्तर देंगे, छोटी परिभाषा से लेकर केस या आलोचनात्मक मूल्यांकन तक। हर प्रश्न AI लिखता है और उसके अंक-बिंदुओं से जाँचता है।';

  @override
  String get descriptivePrivacy =>
      'आपके उत्तर, आपकी जोड़ी गई फ़ोटो और आपके पेपरों के उदाहरण प्रश्न AI सेवा को भेजे जाते हैं। फ़ोटो सहेजी नहीं जातीं।';

  @override
  String get descriptiveEstimateLabel => 'AI प्रतिक्रिया से अनुमानित अंक, आधिकारिक ग्रेड नहीं।';

  @override
  String get descriptiveStart => 'लिखना शुरू करें';

  @override
  String get descriptiveWriting => 'प्रश्न लिखा जा रहा है और अंक-बिंदु जाँचे जा रहे हैं…';

  @override
  String get descriptiveMarking =>
      'आपका उत्तर जाँचा जा रहा है। इसे एक से अधिक बार जाँचा जाता है, इसलिए एक मिनट लग सकता है।';

  @override
  String descriptiveStepOf(int step, int total, String level) {
    return 'प्रश्न $total में से $step: $level';
  }

  @override
  String descriptiveMarksAndLength(String marks, int words) {
    return '$marks अंक · लगभग $words शब्द (PrepLoop का सुझाव, परीक्षा का नियम नहीं)';
  }

  @override
  String get descriptiveAiQuestion => 'AI से बना अभ्यास प्रश्न, किसी आधिकारिक पेपर से नहीं।';

  @override
  String get descriptiveYourAnswer => 'आपका उत्तर';

  @override
  String get descriptiveFromPhoto => 'फ़ोटो से पढ़ें';

  @override
  String get descriptiveReadingPhoto => 'फ़ोटो पढ़ी जा रही है…';

  @override
  String get descriptiveCheckPhoto =>
      'इसे अपने पन्ने से मिलाएँ और भेजने से पहले सुधारें। सुधारा हुआ पाठ ही जाँचा जाएगा।';

  @override
  String get descriptivePhotoUnclear =>
      'कुछ लिखावट पढ़ना कठिन था। [?] वह जगह दिखाता है जो पढ़ी नहीं जा सकी।';

  @override
  String get descriptiveSubmit => 'मेरा उत्तर जाँचें';

  @override
  String descriptiveMarks(String marks, String possible) {
    return '$possible में से $marks अंक';
  }

  @override
  String descriptiveRange(String low, String high) {
    return 'जाँच में अंतर रहा, $low से $high तक। यह बीच वाली है।';
  }

  @override
  String descriptiveWordCount(int words) {
    return 'आपका उत्तर: $words शब्द';
  }

  @override
  String get descriptiveByPoint => 'बिंदु के अनुसार अंक';

  @override
  String get descriptiveMissing => 'क्या छूट गया';

  @override
  String descriptiveStructure(String text) {
    return 'संरचना: $text';
  }

  @override
  String descriptiveRelevance(String text) {
    return 'प्रासंगिकता: $text';
  }

  @override
  String descriptiveLength(String text) {
    return 'लंबाई: $text';
  }

  @override
  String get descriptiveModelAnswer => 'आदर्श उत्तर (AI से बना)';

  @override
  String get descriptiveTryAgain => 'फिर कोशिश करें';

  @override
  String get descriptivePlusMessage => 'लिखित उत्तर PrepLoop Plus का हिस्सा हैं।';

  @override
  String get descriptiveLevelDefine => 'परिभाषा या सूची';

  @override
  String get descriptiveLevelShort => 'संक्षिप्त व्याख्या';

  @override
  String get descriptiveLevelFull => 'पूर्ण व्याख्या';

  @override
  String get descriptiveLevelAnalyse => 'विश्लेषण या तुलना';

  @override
  String get descriptiveLevelCase => 'केस स्टडी या आलोचनात्मक मूल्यांकन';

  @override
  String descriptiveUsePapers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'मेरे पेपरों के प्रश्न लें ($count)',
      one: 'मेरे पेपरों का 1 प्रश्न लें',
    );
    return '$_temp0';
  }

  @override
  String descriptiveFromPaper(String paper) {
    return 'आपके पेपर से: $paper';
  }

  @override
  String get descriptiveLevelPaper => 'आपके पेपर से';

  @override
  String get descriptiveAnswerFromPaper => 'आपके पेपर में छपा उत्तर';

  @override
  String get descriptiveRubricNote =>
      'अंक-बिंदु AI ने बनाए हैं, यह परीक्षा की आधिकारिक योजना नहीं है।';

  @override
  String get progressCombinedTitle => 'आपकी सभी परीक्षाओं में';

  @override
  String progressCombinedExam(String exam, int correct, int answered) {
    return '$exam: $answered में से $correct';
  }

  @override
  String progressCombinedTotal(int correct, int answered) {
    return '$answered में से $correct';
  }

  @override
  String get formatInteger => 'पूर्ण संख्या';

  @override
  String get formatWholeNumber => 'पूर्ण संख्या';

  @override
  String get formatDecimals => 'दशमलव स्थान';

  @override
  String get formatDecimalsHint =>
      'केवल तभी जब पेपर में लिखा हो। उत्तर इतने स्थानों तक काटने या पूर्णांकित करने पर सही हो तो मान्य होगा।';

  @override
  String get answerKeyTitle => 'आधिकारिक उत्तर कुंजी';

  @override
  String get answerKeyNoStage => 'कोई आधिकारिक कुंजी नहीं';

  @override
  String get answerKeyProvisional => 'अनंतिम कुंजी';

  @override
  String get answerKeyFinal => 'अंतिम कुंजी';

  @override
  String get answerKeyOne => 'एक उत्तर';

  @override
  String get answerKeySeveral => 'कई उत्तर मान्य';

  @override
  String get answerKeyDropped => 'हटाया गया: सभी को अंक';

  @override
  String get answerKeyChooseOption => 'उत्तर चुनें';

  @override
  String get answerKeyPickTwo => 'कम से कम दो मान्य उत्तर चुनें।';

  @override
  String get answerKeyFinalNote => 'अंतिम कुंजी इस प्रश्न के हर प्रयास को फिर से जाँचती है।';

  @override
  String get answerKeySave => 'कुंजी सहेजें';

  @override
  String answerKeyRemarked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सहेजा गया। $count प्रयास फिर से जाँचे गए।',
      one: 'सहेजा गया। 1 प्रयास फिर से जाँचा गया।',
    );
    return '$_temp0';
  }

  @override
  String get sessionKeyDropped => 'आधिकारिक कुंजी में हटाया गया: सभी को अंक मिलते हैं।';

  @override
  String sessionKeySeveral(String answers) {
    return 'आधिकारिक कुंजी एक से अधिक उत्तर मानती है: $answers।';
  }

  @override
  String get sessionKeyChanged => 'अंतिम कुंजी में यह उत्तर बदल गया।';

  @override
  String get resultRemarked => 'अंतिम उत्तर कुंजी से फिर से जाँचा गया।';

  @override
  String get ladderCleared => 'पार किया';

  @override
  String get ladderMissed => 'छूटा';

  @override
  String get ladderByModel => 'प्रश्न-प्रकार के अनुसार';

  @override
  String ladderModelScore(String name, int right, int all) {
    return '$name: $all में से $right';
  }

  @override
  String get ladderMore => 'और परखें';

  @override
  String get ladderAnother => 'दूसरा टॉपिक लें';

  @override
  String get ladderPlusMessage => 'चैलेंज लैडर PrepLoop Plus का हिस्सा है।';

  @override
  String get ladderAiOff => 'अभी AI उपलब्ध नहीं है, इसलिए लैडर नहीं बन सकती।';

  @override
  String get ladderNoConnection => 'आप ऑफ़लाइन लगते हैं, या AI सेवा तक नहीं पहुँचा जा सका।';

  @override
  String get ladderPractiseReal => 'अपने पेपरों के असली प्रश्नों का अभ्यास करें';

  @override
  String get onboardingPreparingTitle => 'आप किसकी तैयारी कर रहे हैं?';

  @override
  String get onboardingPreparingHint => 'एक या अधिक चुनें, या अपनी परीक्षा बनाएँ।';

  @override
  String get onboardingCustomExam => 'अपनी परीक्षा';

  @override
  String get examBuilderTitle => 'अपनी परीक्षा';

  @override
  String get examBuilderIntro =>
      'केवल नाम ज़रूरी है। बाकी जानकारी अपनी परीक्षा की आधिकारिक सूचना से जोड़ें। आपकी भरी जानकारी आपकी ही रहती है और कभी आधिकारिक नहीं दिखाई जाती।';

  @override
  String get examBuilderBody => 'परीक्षा कराने वाली संस्था (वैकल्पिक)';

  @override
  String get examBuilderKind => 'प्रश्नों का प्रकार';

  @override
  String get examKindMcq => 'बहुविकल्पीय';

  @override
  String get examKindDescriptive => 'लिखित उत्तर';

  @override
  String get examKindMixed => 'दोनों';

  @override
  String get examBuilderOptions => 'प्रति प्रश्न विकल्प';

  @override
  String get examBuilderOptionsVary => 'अलग-अलग';

  @override
  String get examBuilderLanguages => 'पेपर की भाषाएँ';

  @override
  String get examBuilderDates => 'परीक्षा की तिथियाँ';

  @override
  String get examBuilderAddDate => 'तिथि जोड़ें';

  @override
  String get examBuilderStages => 'चरण';

  @override
  String get examBuilderStagesHint => 'जैसे, प्रारंभिक और मुख्य पेपर।';

  @override
  String get examBuilderAddStage => 'चरण जोड़ें';

  @override
  String get examBuilderStageName => 'चरण का नाम';

  @override
  String get examBuilderMinutes => 'मिनट';

  @override
  String get examBuilderMinutesOptional => 'मिनट (वैकल्पिक)';

  @override
  String get examBuilderMarksCorrect => 'सही उत्तर के अंक';

  @override
  String get examBuilderMarksWrong => 'गलत उत्तर पर कटने वाले अंक';

  @override
  String get examBuilderSections => 'खंड';

  @override
  String get examBuilderSectionName => 'खंड का नाम';

  @override
  String get examBuilderQuestions => 'प्रश्न';

  @override
  String get examBuilderCutoff => 'कटऑफ़ (वैकल्पिक)';

  @override
  String get examBuilderAddSection => 'खंड जोड़ें';

  @override
  String get examBuilderNeeded => 'ज़रूरी है';

  @override
  String get examBuilderNumber => 'संख्या लिखें';

  @override
  String get examBuilderSave => 'परीक्षा बनाएँ';

  @override
  String get notRepeatedDropped => 'मौजूदा पाठ्यक्रम से हटाया गया';

  @override
  String syllabusTreeTitle(String exam) {
    return '$exam पाठ्यक्रम';
  }

  @override
  String get syllabusTreeTooltip => 'पाठ्यक्रम की संरचना';

  @override
  String syllabusFromYear(String year) {
    return '$year से';
  }

  @override
  String get syllabusInForce => 'लागू';

  @override
  String get syllabusYours => 'आपका';

  @override
  String get syllabusBuiltIn => 'पहले से मौजूद';

  @override
  String get syllabusEmpty =>
      'इस परीक्षा का अभी कोई पाठ्यक्रम नहीं है। इसे खुद बनाएँ, या विषय स्क्रीन पर PDF से विषय जोड़ें।';

  @override
  String get syllabusNoConnection => 'अभी पाठ्यक्रम लोड नहीं हो पा रहा है।';

  @override
  String get syllabusBuild => 'पाठ्यक्रम बनाएँ';

  @override
  String get syllabusBuildName => 'नाम';

  @override
  String get syllabusBuildYear => 'लागू होने का वर्ष (वैकल्पिक)';

  @override
  String get syllabusBuildOutline => 'रूपरेखा';

  @override
  String get syllabusBuildHint =>
      'हर पंक्ति में एक विषय। किसी को ऊपर वाले के नीचे रखने के लिए पंक्ति दो और स्पेस से शुरू करें।';

  @override
  String get syllabusDelete => 'यह पाठ्यक्रम हटाएँ';

  @override
  String get syllabusAcrossExams => 'आपकी परीक्षाओं में समान विषय';

  @override
  String syllabusAcrossAll(int correct, int answered) {
    return 'सभी परीक्षाएँ: $answered में से $correct सही';
  }

  @override
  String syllabusAcrossCount(int correct, int answered) {
    return '$answered में से $correct सही';
  }

  @override
  String get sessionChooseAllThatApply => 'सभी सही विकल्प चुनें।';

  @override
  String get sessionMatchChoose => 'चुनें';

  @override
  String get sessionOrderHelp => 'इन्हें सही क्रम में रखें।';

  @override
  String get sessionOrderUp => 'ऊपर ले जाएँ';

  @override
  String get sessionOrderDown => 'नीचे ले जाएँ';

  @override
  String get resultYourFullAnswer => 'आपने उत्तर दिया';

  @override
  String get formatTitle => 'प्रश्न का प्रकार';

  @override
  String get formatSingleCorrect => 'एक सही विकल्प';

  @override
  String get formatAssertionReason => 'कथन और कारण';

  @override
  String get formatStatement => 'कथन आधारित';

  @override
  String get formatTrueFalse => 'सही या गलत';

  @override
  String get formatMultipleCorrect => 'कई सही विकल्प';

  @override
  String get formatNumeric => 'संख्यात्मक उत्तर';

  @override
  String get formatFillBlank => 'रिक्त स्थान भरें';

  @override
  String get formatMatch => 'सुमेलित करें';

  @override
  String get formatOrdering => 'क्रम में रखें';

  @override
  String get formatNumericHint => 'एक मान दें, पेपर अनुमति दे तो छूट के साथ, या एक सीमा दें।';

  @override
  String get formatValue => 'मान';

  @override
  String get formatTolerance => 'छूट';

  @override
  String get formatRangeFrom => 'से';

  @override
  String get formatRangeTo => 'तक';

  @override
  String get formatAccepted => 'स्वीकृत उत्तर';

  @override
  String get formatOnePerLine => 'हर पंक्ति में एक।';

  @override
  String get formatPairs => 'जोड़े';

  @override
  String get formatPairsHint => 'हर पंक्ति में एक जोड़ा, इस तरह: बायाँ = दायाँ';

  @override
  String get formatOrderItems => 'मदें';

  @override
  String get formatOrderHint => 'हर पंक्ति में एक, सही क्रम में।';

  @override
  String get formatMarks => 'अंक';

  @override
  String get formatWordLimit => 'शब्द सीमा';

  @override
  String get formatChoiceGroup => 'विकल्प समूह';

  @override
  String get formatIncomplete => 'पहले उत्तर भरें।';

  @override
  String get formatSave => 'प्रकार सहेजें';

  @override
  String get paperDetailsTitle => 'पेपर का विवरण और उत्तर कुंजी';

  @override
  String get paperDetailsHint => 'चरण, सत्र, सेट, या अलग कुंजी';

  @override
  String get paperStage => 'चरण';

  @override
  String get paperSession => 'सत्र';

  @override
  String get paperSetCode => 'सेट';

  @override
  String get paperOtherSetsTitle => 'यह वही पेपर हो सकता है';

  @override
  String get paperOtherSetsNote =>
      'इनमें वही प्रश्न हैं। अगर कोई इस पेपर का दूसरा सेट है, तो उसे चिह्नित करें ताकि वह एक बार गिना जाए। आपके करने तक कुछ नहीं बदलता।';

  @override
  String paperOtherSetsShare(int percent) {
    return '$percent% प्रश्न मेल खाते हैं';
  }

  @override
  String get paperMarkAsSet => 'वही पेपर';

  @override
  String get paperMarkedAsSet => 'वही पेपर चिह्नित किया गया';

  @override
  String get paperKeyTitle => 'अलग उत्तर कुंजी';

  @override
  String get paperKeyNote => 'यह केवल छूटे उत्तर भरती है। पहले से दिया उत्तर नहीं बदलता।';

  @override
  String get paperKeyPaste => 'कुंजी चिपकाएँ';

  @override
  String get paperKeyApply => 'कुंजी लागू करें';

  @override
  String get paperKeyPdf => 'PDF चुनें';

  @override
  String paperKeyApplied(int count) {
    return '$count उत्तर भरे गए';
  }

  @override
  String paperKeyAgreed(int count) {
    return '$count पहले से मेल खाते थे';
  }

  @override
  String paperKeyConflicts(int count) {
    return '$count पहले से दिए उत्तर से अलग हैं: चिह्नित किए, बदले नहीं';
  }

  @override
  String paperKeyUnmatched(String numbers) {
    return 'ऐसा कोई प्रश्न नहीं: $numbers';
  }

  @override
  String get paperKeyAmbiguous =>
      'इस पेपर में प्रश्न संख्याएँ दोहराई गई हैं, इसलिए कुंजी नहीं मिलाई जा सकती। ये उत्तर समीक्षा में दें।';

  @override
  String paperKeyWithoutAnswer(int count) {
    return '$count प्रश्नों का अभी उत्तर नहीं है';
  }

  @override
  String get paperSolvePracticeOnly =>
      'इस तरह के प्रश्न का उत्तर अभ्यास में दिया जाता है, यहाँ नहीं।';

  @override
  String get repeatsNameTitle => 'ये एक जैसे लगते हैं। इस प्रकार को नाम दें?';

  @override
  String repeatsNameNote(int papers, String topic) {
    return '$topic में $papers पेपरों में एक जैसे शब्द, अभी कोई मॉडल नहीं।';
  }

  @override
  String get repeatsNameAction => 'नाम दें';

  @override
  String get repeatsByMarks => 'अंकों से क्रम';

  @override
  String repeatsMarks(String marks) {
    return '$marks अंक';
  }

  @override
  String repeatsInSessions(int sessions, int total, int questions) {
    return '$total में से $sessions सत्रों में · $questions प्रश्न';
  }

  @override
  String get repeatsSessionsNote =>
      'यह परीक्षा सत्र से गिनी जाती है: एक ही बैठक के पेपर एक बार गिने जाते हैं।';

  @override
  String modelsTitle(String topic) {
    return '$topic के मॉडल';
  }

  @override
  String get modelsManage => 'मॉडल प्रबंधित करें';

  @override
  String get modelsAdd => 'मॉडल जोड़ें';

  @override
  String get modelsName => 'मॉडल का नाम';

  @override
  String get modelsRename => 'नाम बदलें';

  @override
  String get modelsMerge => 'मिलाएँ';

  @override
  String modelsMergeInto(String name) {
    return '$name को इसमें मिलाएँ';
  }

  @override
  String get modelsActions => 'मॉडल के विकल्प';

  @override
  String get modelsEmpty => 'इस विषय में अभी कोई मॉडल नहीं है।';

  @override
  String get modelsDefaultsNote =>
      'लिखित उत्तरों के लिए सामान्य उत्तर प्रारूप जोड़ें: परिभाषा, संक्षिप्त टिप्पणी, तुलना आदि।';

  @override
  String get modelsAddDefaults => 'उत्तर प्रारूप जोड़ें';

  @override
  String get sessionOriginalLanguage => 'जैसा छपा है';

  @override
  String resultCutoffCleared(String cutoff) {
    return 'कटऑफ़ $cutoff: पूरा';
  }

  @override
  String resultCutoffMissed(String cutoff) {
    return 'कटऑफ़ $cutoff: पूरा नहीं';
  }

  @override
  String get libraryTitle => 'प्रश्न लाइब्रेरी';

  @override
  String get libraryHubMessage =>
      'PrepLoop द्वारा जाँचे गए प्रश्न। इन्हें खोजें या ऑफ़लाइन अभ्यास के लिए कोई अध्याय सहेजें।';

  @override
  String get libraryOpen => 'लाइब्रेरी खोलें';

  @override
  String get librarySearchHint => 'लाइब्रेरी में खोजें';

  @override
  String get libraryFilterChapter => 'अध्याय';

  @override
  String get libraryFilterTopic => 'विषय';

  @override
  String get libraryFilterModel => 'मॉडल';

  @override
  String get libraryFilterFormat => 'प्रारूप';

  @override
  String get libraryFilterYear => 'वर्ष';

  @override
  String get libraryFilterLevel => 'कठिनाई';

  @override
  String get libraryLevelEasy => 'आसान';

  @override
  String get libraryLevelMedium => 'मध्यम';

  @override
  String get libraryLevelHard => 'कठिन';

  @override
  String get libraryEmpty => 'अभी लाइब्रेरी में ऐसा कोई प्रश्न नहीं है।';

  @override
  String get libraryFailed => 'लाइब्रेरी तक नहीं पहुँच सके। कनेक्शन जाँचकर फिर कोशिश करें।';

  @override
  String get libraryPictured => 'चित्र के रूप में छपा है। प्रश्न देखने के लिए इसे खोलें।';

  @override
  String get libraryOfflineTitle => 'ऑफ़लाइन अभ्यास के लिए अध्याय';

  @override
  String get libraryNoPacks => 'इस परीक्षा के लिए अभी सहेजने को कोई अध्याय नहीं है।';

  @override
  String libraryPackCount(int count) {
    return '$count प्रश्न';
  }

  @override
  String get librarySave => 'सहेजें';

  @override
  String get libraryUpdate => 'अपडेट करें';

  @override
  String get librarySaved => 'सहेजा गया';

  @override
  String get librarySourceOfficial => 'पिछले वर्ष का प्रश्नपत्र';

  @override
  String get librarySourceExpert => 'PrepLoop के लिए लिखा गया';

  @override
  String get librarySourceAi => 'AI द्वारा लिखा, समीक्षकों ने जाँचा';

  @override
  String sessionPercentRight(int percent) {
    return '$percent% ने इसे सही किया';
  }

  @override
  String get chaptersTitle => 'शिफ्ट के अनुसार अध्याय';

  @override
  String get chaptersOpen => 'शिफ्ट के अनुसार अध्याय देखें';

  @override
  String chaptersBasis(int shifts, int questions) {
    return '$shifts शिफ्ट गिनी गईं · $questions जाँचे गए प्रश्न';
  }

  @override
  String get chaptersNote =>
      'इन प्रश्नपत्रों के जाँचे गए प्रश्नों से गिना गया। यह कोई भविष्यवाणी नहीं है।';

  @override
  String chaptersSmallSample(int shifts) {
    return 'केवल $shifts शिफ्ट गिनी गईं: यह छोटा नमूना है।';
  }

  @override
  String chaptersUnreviewed(int count) {
    return '$count प्रश्न अभी जाँचे नहीं गए, इसलिए छोड़े गए हैं।';
  }

  @override
  String get chaptersEmpty => 'गिनने के लिए अभी कोई जाँचा गया प्रश्न नहीं है।';

  @override
  String get chaptersFailed => 'अध्याय लोड नहीं हो सके। कनेक्शन जाँचकर फिर कोशिश करें।';

  @override
  String chaptersAppeared(int shifts, int total) {
    return '$total में से $shifts शिफ्ट में आया';
  }

  @override
  String chaptersYear(String year, int percent, int shifts, int total) {
    return '$year: $percent% प्रश्न · $total में से $shifts शिफ्ट';
  }

  @override
  String chaptersSession(String session, int shifts, int total) {
    return '$session: $total में से $shifts शिफ्ट';
  }

  @override
  String get chaptersSharedTitle => 'आपकी परीक्षाओं के साझा अध्याय';

  @override
  String chaptersSharedExam(String exam, int shifts, int total) {
    return '$exam: $total में से $shifts शिफ्ट';
  }

  @override
  String get chaptersHintsTitle => 'शिफ्टों में एक जैसा विचार';

  @override
  String get chaptersHintsNote => 'AI संकेत: जाँचा नहीं गया और यहाँ की किसी गिनती में शामिल नहीं।';

  @override
  String chaptersHintShifts(String topic, int shifts) {
    return '$topic · $shifts शिफ्ट';
  }

  @override
  String chaptersHintQuestion(int number) {
    return 'प्रश्न $number';
  }

  @override
  String get ladderFromLibrary => 'PrepLoop की प्रश्न लाइब्रेरी से';

  @override
  String ladderChecked(int solves) {
    return 'जाँचा गया: $solves स्वतंत्र हल सहमत रहे';
  }

  @override
  String ladderCheckedRecalculated(int solves) {
    return 'जाँचा गया: $solves स्वतंत्र हल सहमत रहे और उत्तर दोबारा गणना किया गया';
  }

  @override
  String get cbtSaveAndNext => 'सेव करें और आगे बढ़ें';

  @override
  String get cbtMarkAndNext => 'समीक्षा हेतु चिह्नित करें और आगे बढ़ें';

  @override
  String get cbtClear => 'उत्तर हटाएँ';

  @override
  String get cbtNotVisited => 'नहीं देखा गया';

  @override
  String get cbtNotAnswered => 'उत्तर नहीं दिया';

  @override
  String get cbtAnswered => 'उत्तर दिया';

  @override
  String get cbtMarked => 'समीक्षा हेतु चिह्नित';

  @override
  String get cbtAnsweredMarked => 'उत्तर दिया और समीक्षा हेतु चिह्नित (मूल्यांकन होगा)';

  @override
  String get cbtNotSaved => 'यह उत्तर सेव नहीं हो सका। फिर कोशिश करें।';

  @override
  String cbtQuestionStatus(int number, String status) {
    return 'प्रश्न $number, $status';
  }

  @override
  String get mockSectional => 'एक खंड का अभ्यास करें';

  @override
  String mockSectionalMessage(String section) {
    return 'केवल $section, प्रश्नपत्र के समय के अपने हिस्से में। परीक्षा का समय ऐसे तय नहीं होता।';
  }

  @override
  String get analysisTitle => 'यह टेस्ट कैसा रहा';

  @override
  String get analysisHistory => 'इस प्रश्नपत्र पर आपके प्रयास';

  @override
  String get analysisThisTest => 'यह टेस्ट';

  @override
  String get analysisChapters => 'अध्याय के अनुसार';

  @override
  String analysisCounts(int correct, int wrong, int left) {
    return '$correct सही, $wrong गलत, $left छोड़े';
  }

  @override
  String analysisAccuracy(int percent) {
    return 'हल किए गए में $percent%';
  }

  @override
  String get analysisTimes => 'प्रति प्रश्न समय और अंक';

  @override
  String analysisQuestion(int number) {
    return 'प्रश्न $number';
  }

  @override
  String get analysisUnattempted => 'हल नहीं किया';

  @override
  String get analysisDropped => 'हटाया गया';

  @override
  String analysisPercentile(int percent, int accounts) {
    return 'इस प्रश्नपत्र को देने वाले $accounts PrepLoop शिक्षार्थियों में, आपके अंक उनके पहले प्रयासों के $percent% से अधिक हैं। यह परीक्षा की रैंक नहीं है।';
  }

  @override
  String get plusWebLabel => 'वेबसाइट पर भुगतान किया गया। यह अपने आप रिन्यू नहीं होता।';

  @override
  String plusWebPrice(String price, int days) {
    return '$days दिनों के लिए $price';
  }

  @override
  String plusWebPay(String provider) {
    return '$provider से भुगतान करें';
  }

  @override
  String plusWebPayMore(int days, String provider) {
    return '$provider से $days दिन और जोड़ें';
  }

  @override
  String plusWebTerms(int days, String provider) {
    return 'एक भुगतान से $days दिनों का Plus मिलता है। कुछ भी अपने आप रिन्यू या दोबारा चार्ज नहीं होता। अगर आपके पास पहले से Plus है, तो ये दिन उसके खत्म होने के बाद जुड़ते हैं। भुगतान $provider लेता है; PrepLoop आपके कार्ड या बैंक की जानकारी कभी नहीं देखता।';
  }

  @override
  String get plusWebTestPayments => 'टेस्ट भुगतान: इस सर्वर पर कोई असली पैसा नहीं लिया जाता।';

  @override
  String get plusWebPayFailed => 'भुगतान पेज नहीं खुल सका। फिर से कोशिश करें।';

  @override
  String get webPayChecking => 'आपके भुगतान की जाँच हो रही है…';

  @override
  String webPayPaid(String date) {
    return 'धन्यवाद! PrepLoop Plus $date तक चालू है।';
  }

  @override
  String get webPayPending =>
      'आपके भुगतान की पुष्टि अभी हो रही है। पुष्टि होते ही Plus शुरू हो जाएगा।';

  @override
  String get webPayFailed =>
      'भुगतान पूरा नहीं हुआ। अगर आपके खाते से पैसा कटा है, तो बैंक उसे लौटा देगा।';

  @override
  String get webPayRefunded => 'यह भुगतान लौटा दिया गया, इसलिए इससे Plus का समय नहीं मिलता।';

  @override
  String get webPayNotFoundYet =>
      'इस ऑर्डर के लिए अभी कोई पूरा भुगतान नहीं है। अगर आपने भुगतान किया है, तो कुछ मिनट बाद फिर जाँचें।';

  @override
  String get webPayNoOrder => 'जाँचने के लिए कोई भुगतान नहीं है। PrepLoop Plus से फिर शुरू करें।';

  @override
  String get webPayTestPayment => 'टेस्ट भुगतान: कोई असली पैसा नहीं लिया गया।';

  @override
  String get webPayCheckFailed => 'PrepLoop अभी सर्वर तक नहीं पहुँच सका; कोशिश जारी है।';

  @override
  String get webPayCheckAgain => 'फिर जाँचें';

  @override
  String get webPayBackToPlus => 'PrepLoop Plus पर वापस जाएँ';

  @override
  String ladderFreeToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज मुफ़्त: PrepLoop Plus के बिना $count लैडर (हर एक में 5 सवालों का एक राउंड)।',
      one: 'आज मुफ़्त: PrepLoop Plus के बिना 1 लैडर (5 सवालों का एक राउंड)।',
    );
    return '$_temp0';
  }

  @override
  String ladderFreeUsed(String time) {
    return 'आज का मुफ़्त लैडर आप इस्तेमाल कर चुके हैं। अगला $time से मुफ़्त मिलेगा। PrepLoop Plus के साथ आप कभी भी चढ़ सकते हैं।';
  }

  @override
  String get ladderMorePlus => 'और राउंड PrepLoop Plus का हिस्सा हैं।';

  @override
  String get samplePapersTry => 'सैंपल पेपर आज़माएँ';

  @override
  String get samplePapersExplained =>
      'PrepLoop के बनाए दो अभ्यास पेपर, ताकि अपने पेपर इम्पोर्ट करने से पहले आप हल करना, जाँचना और दोहराए गए मॉडल आज़मा सकें। ये असली परीक्षा के पेपर नहीं हैं।';

  @override
  String get samplePapersAdded => 'सैंपल पेपर जोड़ दिए गए। अभी उन्हें पढ़ा जा रहा है।';

  @override
  String get samplePapersFailed => 'सैंपल पेपर नहीं जोड़े जा सके। फिर से कोशिश करें।';

  @override
  String get samplePaperLabel => 'सैंपल · PrepLoop का बनाया, असली परीक्षा का पेपर नहीं';

  @override
  String get paperSourcesButton => 'पेपर पाएँ';

  @override
  String get paperSourcesTitle => 'पेपर पाने की आधिकारिक जगहें';

  @override
  String get paperSourcesHint =>
      'ये पेज आपके ब्राउज़र में खुलते हैं। वहाँ से पेपर डाउनलोड करें, फिर यहाँ \"PDF इम्पोर्ट करें\" से इम्पोर्ट करें।';

  @override
  String paperSourcesChecked(String publisher, String date) {
    return '$publisher · $date को जाँचा गया';
  }

  @override
  String get paperSourcesOpenFailed => 'पेज नहीं खुल सका।';

  @override
  String get revisionAddWrong => 'गलत हुए सवाल जोड़ें';

  @override
  String get revisionAddWrongHint =>
      'अभ्यास और मॉक टेस्ट के बाद, जिन जाँचे गए पेपर सवालों का आपका जवाब गलत था, वे रिवीज़न कार्ड बन जाते हैं (हर सवाल एक बार)।';

  @override
  String get solveAddWrong => 'गलत जवाब रिवीज़न में जोड़ें';

  @override
  String get mistakeAsk => 'गलती क्यों हुई? (वैकल्पिक)';

  @override
  String get mistakeDidntKnow => 'पता नहीं था';

  @override
  String get mistakeCalculation => 'गणना में चूक';

  @override
  String get mistakeMisread => 'गलत पढ़ा';

  @override
  String get mistakeTime => 'समय खत्म हो गया';

  @override
  String get mistakeGuessed => 'अंदाज़ा लगाया';

  @override
  String get mistakeTipDidntKnow =>
      'अभ्यास से पहले सीखें: इस टॉपिक पर अपने नोट्स या कॉन्सेप्ट कार्ड पढ़ें, फिर इस पर कुछ आसान सवाल हल करें।';

  @override
  String get mistakeTipCalculation =>
      'हर स्टेप लिखें, इकाई और चिह्न (+/−) पर नज़र रखें, और विकल्प चुनने से पहले आखिरी लाइन जाँच लें।';

  @override
  String get mistakeTipMisread =>
      'सवाल की आखिरी लाइन दो बार पढ़ें, और NOT, EXCEPT और \"निम्नलिखित में से कौन\" जैसे शब्दों पर ध्यान दें।';

  @override
  String get mistakeTipTime =>
      'समयबद्ध टेस्ट में, जो सवाल ज़्यादा समय ले, उसे छोड़कर बाद में लौटें। धीमे सवाल-प्रकारों का घड़ी के साथ अभ्यास करें।';

  @override
  String get mistakeTipGuessed =>
      'अंदाज़ा लगाने से पहले उन विकल्पों को हटाएँ जो आप जानते हैं कि गलत हैं, और इन सवालों को अपनी रिवीज़न सूची में डालें।';

  @override
  String mistakeTopReason(String reason, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जवाब',
      one: '1 जवाब',
    );
    return 'इस हफ़्ते सबसे आम कारण: $reason ($_temp0)';
  }

  @override
  String get mistakeTipTitle => 'सुझाव';

  @override
  String mistakeReasonsByTopic(String reasons) {
    return 'जवाब गलत होने के कारण: $reasons';
  }

  @override
  String get speedTitle => 'सवाल-प्रकार के अनुसार गति';

  @override
  String speedTargetFormat(String seconds, String format) {
    return 'लक्ष्य: हर सवाल $seconds सेकंड, जाँचे गए फ़ॉर्मेट ($format) से।';
  }

  @override
  String speedTargetOwn(String seconds) {
    return 'आपका अपना लक्ष्य: हर सवाल $seconds सेकंड (इस परीक्षा का कोई जाँचा गया फ़ॉर्मेट नहीं है)।';
  }

  @override
  String get speedNoTarget =>
      'इस परीक्षा का कोई जाँचा गया फ़ॉर्मेट नहीं है, इसलिए कोई लक्ष्य समय नहीं है। आप अपना लक्ष्य रख सकते हैं।';

  @override
  String get speedSetOwn => 'मेरा लक्ष्य रखें';

  @override
  String get speedChangeOwn => 'मेरा लक्ष्य बदलें';

  @override
  String get speedOwnField => 'हर सवाल के सेकंड';

  @override
  String get speedOwnInvalid => '5 से 600 तक की संख्या लिखें।';

  @override
  String speedTypeLine(String accuracy, int answered) {
    return '$answered में से $accuracy सही';
  }

  @override
  String speedSeconds(String seconds) {
    return 'हर सवाल $seconds सेकंड';
  }

  @override
  String speedSlow(int count) {
    return '$count सही पर धीमे';
  }

  @override
  String get speedDrill => 'समयबद्ध ड्रिल';

  @override
  String speedRules(String factor) {
    return 'सही पर धीमा = ऐसा सही जवाब जिसमें लक्ष्य के $factor गुना से ज़्यादा समय लगा। सिर्फ़ वही जवाब गिने जाते हैं जिनका समय दर्ज हुआ; बिना सवाल-प्रकार के सवाल शामिल नहीं हैं।';
  }

  @override
  String get speedEmpty =>
      'अपनी गति यहाँ देखने के लिए ऐसे सवालों का अभ्यास करें जिनका सवाल-प्रकार तय है।';

  @override
  String drillTimeLeft(int seconds, int target) {
    return '$target में से $seconds सेकंड बाकी';
  }

  @override
  String drillOverTime(int target) {
    return '$target सेकंड का लक्ष्य पार';
  }

  @override
  String get printedNote =>
      'पेपर में जैसा छपा है वैसा दिखाया गया है: PDF से इसका टेक्स्ट ठीक से नहीं पढ़ा जा सका।';

  @override
  String get printedShowText => 'पढ़ा गया टेक्स्ट दिखाएँ';

  @override
  String get printedHideText => 'टेक्स्ट छिपाएँ';

  @override
  String get reviewEditText => 'सवाल का टेक्स्ट बदलें';

  @override
  String resultWrongNotRevised(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count गलत जवाब रिवीज़न में नहीं जोड़े गए: इनके सवाल अभी जाँचे नहीं गए हैं, इसलिए इनकी उत्तर कुंजी गलत हो सकती है। इन्हें इम्पोर्ट किए गए पेपर में जाँचें (Approve), फिर अगली बार गलत होने पर ये जुड़ जाएँगे।',
      one: '1 गलत जवाब रिवीज़न में नहीं जोड़ा गया: इसका सवाल अभी जाँचा नहीं गया है, इसलिए इसकी उत्तर कुंजी गलत हो सकती है। इसे इम्पोर्ट किए गए पेपर में जाँचें (Approve), फिर अगली बार गलत होने पर यह जुड़ जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String get compTitle => 'प्रतिपूरक समय';

  @override
  String get compSwitch => 'प्रतिपूरक समय मुझ पर लागू होता है';

  @override
  String get compHint =>
      'दिव्यांग उम्मीदवारों के लिए, जो परीक्षा की अधिसूचना के तहत इसके हकदार हैं। यह आप खुद बताते हैं: यह सिर्फ़ इसी डिवाइस पर रहता है और PrepLoop को मॉक के अतिरिक्त मिनटों के अलावा कभी नहीं भेजा जाता। मॉक में यह तभी जुड़ता है जब पेपर की जाँची गई अधिसूचना में इसका नियम हो।';

  @override
  String compMock(int minutes, String reference) {
    return '+हर घंटे $minutes मिनट प्रतिपूरक समय ($reference)';
  }

  @override
  String get compMockNone =>
      'इस पेपर की अधिसूचना में प्रतिपूरक समय नहीं बताया गया है, इसलिए कोई समय नहीं जुड़ता।';

  @override
  String compSession(int minutes) {
    return 'इसमें $minutes मिनट प्रतिपूरक समय शामिल है';
  }

  @override
  String get issuePossiblyMultipleCorrect =>
      'इसमें एक से अधिक सही विकल्प हो सकते हैं: इसका फ़ॉर्मेट और उत्तर तय करें';

  @override
  String get ladderNoTopics =>
      'इस परीक्षा में अभी कोई विषय नहीं है। पहले इसके विषय (या सिलेबस) जोड़ें, फिर यहाँ एक चुनें।';

  @override
  String get ladderNoTopicMatch => 'आपकी खोज से कोई विषय नहीं मिला।';

  @override
  String get ladderAddTopics => 'विषय जोड़ें';

  @override
  String get ladderChoiceTopics => 'विषय';

  @override
  String get ladderChoicePapers => 'मेरे पेपर';

  @override
  String get ladderChoiceAi => 'केवल AI';

  @override
  String get ladderAllPapers => 'मेरे सभी पेपर';

  @override
  String get ladderAllPapersHint => 'इस परीक्षा के सभी पेपरों में से यूँ ही चुने गए 5 प्रश्न';

  @override
  String ladderPaperCounts(int questions, int reviewed) {
    String _temp0 = intl.Intl.pluralLogic(
      questions,
      locale: localeName,
      other: '$questions प्रश्न',
      one: '1 प्रश्न',
    );
    return '$_temp0 · $reviewed जाँचे गए';
  }

  @override
  String get ladderNoPapers =>
      'इस परीक्षा के किसी आयात किए गए पेपर में अभी ऐसे प्रश्न नहीं हैं जिन्हें लैडर टेक्स्ट के रूप में पढ़ सके। कोई पेपर आयात करें, या समीक्षा में उसके प्रश्न जाँचें।';

  @override
  String get ladderTypedLabel => 'विषय';

  @override
  String get ladderTypedHint => 'उदाहरण: मिश्रण और एलिगेशन';

  @override
  String get ladderTypedStart => 'लैडर शुरू करें';

  @override
  String get ladderTypedNote =>
      'विषय सूची या पेपर की ज़रूरत नहीं: AI आपके लिखे विषय पर वेब संदर्भों से प्रश्न बनाता है। ये AI से बने अभ्यास प्रश्न हैं, हर एक जाँचा गया, किसी आधिकारिक पेपर से नहीं।';

  @override
  String get ladderPaperNote =>
      'आपके पेपरों से 5 प्रश्न उदाहरण के रूप में यूँ ही चुने जाते हैं (पहले जाँचे गए)। AI उनके जैसे नए प्रश्न बनाता है, हर एक पहले से कठिन और जाँचा गया; आपके पेपर के प्रश्न जैसे के तैसे नहीं पूछे जाते।';

  @override
  String get ladderUnreviewedSeeds =>
      'आपके पेपरों के कुछ उदाहरण प्रश्न अभी जाँचे नहीं गए हैं, इसलिए उनमें पढ़ने की गलतियाँ हो सकती हैं।';

  @override
  String mockWeekly(String week) {
    return 'इस सप्ताह का तय प्रश्नपत्र · $week';
  }

  @override
  String get mockWeeklyMessage =>
      'इस सप्ताह का तय प्रश्नपत्र: इस सप्ताह इसे देने वाले सभी को शेयर्ड बैंक से वही प्रश्न मिलते हैं, इसलिए अंकों की तुलना हो सकती है। प्रतिशतक में केवल आपका पहला प्रयास गिना जाता है।';

  @override
  String analysisPercentileWaiting(int needed, int accounts) {
    return 'प्रतिशतक तब दिखेगा जब तुलना चुनने वाले $needed शिक्षार्थी यह प्रश्नपत्र दे चुके होंगे (अब तक $accounts)।';
  }

  @override
  String get analysisPercentileOptIn =>
      'इस प्रश्नपत्र को देने वाले PrepLoop शिक्षार्थियों में आपका प्रदर्शन देखने के लिए सेटिंग्स में \"तय प्रश्नपत्रों पर अंकों की तुलना\" चालू करें।';

  @override
  String get percentileTitle => 'तय प्रश्नपत्रों पर अंकों की तुलना';

  @override
  String get percentileSwitch => 'मेरे अंकों की तुलना करें';

  @override
  String percentileHint(int min) {
    return 'केवल साप्ताहिक तय प्रश्नपत्र के लिए, जिसे हर शिक्षार्थी एक जैसा देता है। आपके पहले प्रयास के अंक तुलना चुनने वाले शिक्षार्थियों में गिने जाते हैं, और किसी प्रश्नपत्र को उनमें से $min के देने के बाद प्रतिशतक दिखता है। यह कभी परीक्षा की रैंक नहीं है; कोई उत्तर या खाते का विवरण साझा नहीं होता।';
  }

  @override
  String get percentileOffline => 'यह विकल्प दिखाने के लिए PrepLoop सर्वर तक नहीं पहुँच पा रहे।';

  @override
  String get percentileSaveFailed => 'यह विकल्प सहेजा नहीं जा सका। फिर से कोशिश करें।';

  @override
  String get snapTitle => 'प्रश्न की फ़ोटो से खोजें';

  @override
  String get snapIntro =>
      'किसी छपे हुए प्रश्न की फ़ोटो चुनें। PrepLoop उसका टेक्स्ट पढ़कर उसे आपके पेपरों, प्रश्नों और कॉन्सेप्ट में खोजता है। फ़ोटो रखी नहीं जाती।';

  @override
  String get snapChoose => 'फ़ोटो चुनें';

  @override
  String get snapAnother => 'दूसरी फ़ोटो चुनें';

  @override
  String get snapUnsure =>
      'फ़ोटो पढ़ना कठिन था, इसलिए नीचे के टेक्स्ट में कुछ शब्द गलत पढ़े गए हो सकते हैं। उसे ठीक करके फिर से खोजें।';

  @override
  String get snapReadText => 'फ़ोटो से पढ़ा गया टेक्स्ट';

  @override
  String get snapSearchAgain => 'फिर से खोजें';

  @override
  String get snapMatches => 'आपकी सामग्री में मिला';

  @override
  String get snapNoMatches => 'अभी आपके पेपरों या कॉन्सेप्ट में इसके जैसा कुछ नहीं मिला।';

  @override
  String get snapPageAsRead => 'पेज से जैसा पढ़ा गया वैसा टेक्स्ट, जाँचा नहीं गया।';

  @override
  String get snapAsk => 'मेरी सामग्री से पूछें';

  @override
  String get snapOffline =>
      'PrepLoop सर्वर तक नहीं पहुँच पा रहे। ऑनलाइन होने पर फिर से कोशिश करें।';

  @override
  String get snapTooLarge => 'यह फ़ोटो बहुत बड़ी है। कोई छोटी फ़ोटो आज़माएँ।';

  @override
  String get snapNoOcr => 'इस सर्वर पर फ़ोटो पढ़ने की सुविधा उपलब्ध नहीं है।';

  @override
  String get snapUnreadable =>
      'इस फ़ोटो से कोई टेक्स्ट नहीं पढ़ा जा सका। प्रश्न की साफ़ और अच्छी रोशनी वाली फ़ोटो आज़माएँ।';

  @override
  String get caTitle => 'करंट अफेयर्स';

  @override
  String get caIntro =>
      'समाचार का टेक्स्ट पेस्ट करें या अपनी कोई PDF चुनें। AI उससे रिवीज़न कार्ड बनाता है, हर कार्ड के साथ वे शब्द जिनसे वह बना है। हर कार्ड सहेजने से पहले आप उसे स्वीकार करते हैं; स्वीकार किए गए कार्ड पर करंट अफेयर्स और महीना लिखा जाता है और वे आपकी रिवीज़न सूची में जाते हैं। PrepLoop कोई वेब पेज नहीं खोलता।';

  @override
  String get caPaste => 'टेक्स्ट पेस्ट करें';

  @override
  String get caPdf => 'एक PDF';

  @override
  String get caPasteLabel => 'समाचार या करंट अफेयर्स का टेक्स्ट';

  @override
  String get caDraft => 'कार्ड बनाएँ';

  @override
  String get caChoosePdf => 'PDF चुनें';

  @override
  String get caDraftsTitle => 'बनाए गए कार्ड';

  @override
  String get caAiLabel =>
      'आपकी सामग्री से AI द्वारा बनाए गए। स्वीकार करने से पहले हर कार्ड जाँचें।';

  @override
  String get caNoText => 'इस फ़ाइल से कोई टेक्स्ट नहीं पढ़ा जा सका।';

  @override
  String get caNoCards => 'कार्ड बनाने लायक कोई स्पष्ट तथ्य नहीं मिला।';

  @override
  String get caLeftOut => 'सामग्री लंबी थी, इसलिए केवल उसका शुरुआती भाग पढ़ा गया।';

  @override
  String caDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कार्ड छोड़ दिए गए: उनके उद्धरण आपकी सामग्री में नहीं हैं।',
      one: '1 कार्ड छोड़ दिया गया: उसका उद्धरण आपकी सामग्री में नहीं है।',
    );
    return '$_temp0';
  }

  @override
  String caSourceLine(String source, String quote) {
    return '$source से: \"$quote\"';
  }

  @override
  String get caApprove => 'स्वीकार करें';

  @override
  String get caSkip => 'छोड़ें';

  @override
  String get caSaved => 'आपके कॉन्सेप्ट और रिवीज़न सूची में सहेजा गया';

  @override
  String get caSkipped => 'छोड़ा गया';

  @override
  String get caSaveFailed => 'यह कार्ड सहेजा नहीं जा सका। फिर से कोशिश करें।';

  @override
  String get snapTake => 'फ़ोटो लें';

  @override
  String get issuePassageRangeUnclear =>
      'ऊपर के गद्यांश से जोड़ा गया: निर्देशों में गद्यांश में बताए गए प्रश्नों से कम प्रश्न दिए हैं। जाँचें कि यह उसी का है';
}
