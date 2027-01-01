import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('en'),
  ];

  /// No description provided for @kindergartenName.
  ///
  /// In ar, this message translates to:
  /// **'حضانة ليجند الأمريكية'**
  String get kindergartenName;

  /// No description provided for @logoSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'حضانة ليجند الأمريكية'**
  String get logoSubtitle;

  /// No description provided for @kindergartenPlace.
  ///
  /// In ar, this message translates to:
  /// **'حضانة ليجند الأمريكية - كفرالشيخ'**
  String get kindergartenPlace;

  /// No description provided for @openComplaintForm.
  ///
  /// In ar, this message translates to:
  /// **'تقديم شكوى'**
  String get openComplaintForm;

  /// No description provided for @openBookingForm.
  ///
  /// In ar, this message translates to:
  /// **'التقديم الآن'**
  String get openBookingForm;

  /// No description provided for @parentLine.
  ///
  /// In ar, this message translates to:
  /// **'خط أولياء الأمور: {phone}+'**
  String parentLine(String phone);

  /// No description provided for @footerAbout.
  ///
  /// In ar, this message translates to:
  /// **'صرح تعليمي تأسيسي يرعى ملكات الاستكشاف والقيادة في بيئة تربوية آمنة ومتطورة.'**
  String get footerAbout;

  /// No description provided for @footerHoursTitle.
  ///
  /// In ar, this message translates to:
  /// **'ساعات العمل والاستفسار'**
  String get footerHoursTitle;

  /// No description provided for @footerHours.
  ///
  /// In ar, this message translates to:
  /// **'الأحد - الخميس: 8:00 ص - 4:00 م'**
  String get footerHours;

  /// No description provided for @footerRights.
  ///
  /// In ar, this message translates to:
  /// **'جميع الحقوق محفوظة © حضانة ليجند الأمريكية Legend American Kindergarten'**
  String get footerRights;

  /// No description provided for @requiredField.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب'**
  String get requiredField;

  /// No description provided for @requiredChoice.
  ///
  /// In ar, this message translates to:
  /// **'يرجى الاختيار'**
  String get requiredChoice;

  /// No description provided for @invalidPhone.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال رقم هاتف مصري صحيح'**
  String get invalidPhone;

  /// No description provided for @optional.
  ///
  /// In ar, this message translates to:
  /// **'اختياري'**
  String get optional;

  /// No description provided for @yes.
  ///
  /// In ar, this message translates to:
  /// **'نعم'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In ar, this message translates to:
  /// **'لا'**
  String get no;

  /// No description provided for @sending.
  ///
  /// In ar, this message translates to:
  /// **'جاري الإرسال...'**
  String get sending;

  /// No description provided for @phoneLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف للتواصل'**
  String get phoneLabel;

  /// No description provided for @sendFailed.
  ///
  /// In ar, this message translates to:
  /// **'عذرًا، لم نتمكن من إرسال طلبك. يُرجى المحاولة مرة أخرى بعد قليل.'**
  String get sendFailed;

  /// No description provided for @tooManyComplaints.
  ///
  /// In ar, this message translates to:
  /// **'وصلتنا عدة شكاوى من نفس اتصال الإنترنت. يُرجى المحاولة لاحقًا أو الاتصال بنا.'**
  String get tooManyComplaints;

  /// No description provided for @complaintPageTitle.
  ///
  /// In ar, this message translates to:
  /// **'Legend | Complaints Form'**
  String get complaintPageTitle;

  /// No description provided for @complaintTitle.
  ///
  /// In ar, this message translates to:
  /// **'نموذج تقديم شكوى أو ملاحظة ولي أمر'**
  String get complaintTitle;

  /// No description provided for @complaintSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'نستقبل الشكاوى حرصاً على سلامة الاطفال وحماية حقوق الأسر العاملين'**
  String get complaintSubtitle;

  /// No description provided for @complaintNote.
  ///
  /// In ar, this message translates to:
  /// **'حرص وسرية تامة في التعامل مع كافة الملاحظات من قِبل الإدارة الأكاديمية'**
  String get complaintNote;

  /// No description provided for @complaintOffice.
  ///
  /// In ar, this message translates to:
  /// **'مكتب شكاوى أولياء الأمور — حضانة ليجند الأمريكية'**
  String get complaintOffice;

  /// No description provided for @familySectionNumber.
  ///
  /// In ar, this message translates to:
  /// **'١'**
  String get familySectionNumber;

  /// No description provided for @familySectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'بيانات ولي الأمر والطفل'**
  String get familySectionTitle;

  /// No description provided for @familySectionSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'يرجى تسجيل البيانات الأساسية للمتابعة المباشرة والتحقق الإداري'**
  String get familySectionSubtitle;

  /// No description provided for @parentNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم ولي الأمر بالكامل'**
  String get parentNameLabel;

  /// No description provided for @parentNameHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم ولي الأمر ثلاثياً أو رباعياً'**
  String get parentNameHint;

  /// No description provided for @childNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم الطفل'**
  String get childNameLabel;

  /// No description provided for @childNameHint.
  ///
  /// In ar, this message translates to:
  /// **'اسم الطفل المسجل بالحضانة'**
  String get childNameHint;

  /// No description provided for @childNameHelper.
  ///
  /// In ar, this message translates to:
  /// **'حسب السجل المدرسي'**
  String get childNameHelper;

  /// No description provided for @classroomLabel.
  ///
  /// In ar, this message translates to:
  /// **'الفصل أو المرحلة الدراسية'**
  String get classroomLabel;

  /// No description provided for @classroomHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر الفصل المسجل به الطفل...'**
  String get classroomHint;

  /// No description provided for @complaintSectionNumber.
  ///
  /// In ar, this message translates to:
  /// **'٢'**
  String get complaintSectionNumber;

  /// No description provided for @complaintSectionTitle.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الشكوى والملاحظة'**
  String get complaintSectionTitle;

  /// No description provided for @complaintSectionSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'توضيح ملابسات الموقف أو الملاحظة لمساعدتنا في المعالجة والتطوير المستمر'**
  String get complaintSectionSubtitle;

  /// No description provided for @complaintTypeLabel.
  ///
  /// In ar, this message translates to:
  /// **'ما نوع الشكوى؟'**
  String get complaintTypeLabel;

  /// No description provided for @complaintTypeHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع الشكوى...'**
  String get complaintTypeHint;

  /// No description provided for @incidentDateLabel.
  ///
  /// In ar, this message translates to:
  /// **'متى حدث الموقف موضوع الشكوى؟'**
  String get incidentDateLabel;

  /// No description provided for @incidentDateHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر تاريخ الموقف'**
  String get incidentDateHint;

  /// No description provided for @detailsLabel.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الشكوى أو الملاحظة بالتفصيل'**
  String get detailsLabel;

  /// No description provided for @detailsHint.
  ///
  /// In ar, this message translates to:
  /// **'يرجى كتابة تفاصيل الملاحظة أو الموقف بوضوح مع ذكر أي أسماء أو ظروف زمنية لمساعدتنا في المراجعة واتخاذ اللازم...'**
  String get detailsHint;

  /// No description provided for @contactLabel.
  ///
  /// In ar, this message translates to:
  /// **'وسيلة التواصل المفضلة للمتابعة'**
  String get contactLabel;

  /// No description provided for @contactHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر وسيلة التواصل'**
  String get contactHint;

  /// No description provided for @calledBeforeLabel.
  ///
  /// In ar, this message translates to:
  /// **'هل سبق التواصل مع الإدارة بخصوص هذه المشكلة؟'**
  String get calledBeforeLabel;

  /// No description provided for @desiredActionLabel.
  ///
  /// In ar, this message translates to:
  /// **'ما الإجراء الذي تتمنى أن تتخذه الإدارة؟'**
  String get desiredActionLabel;

  /// No description provided for @desiredActionHint.
  ///
  /// In ar, this message translates to:
  /// **'شاركنا الحل أو الإجراء الذي تتوقعه من الإدارة…'**
  String get desiredActionHint;

  /// No description provided for @additionalNotesLabel.
  ///
  /// In ar, this message translates to:
  /// **'معلومات أو تفاصيل إضافية'**
  String get additionalNotesLabel;

  /// No description provided for @additionalNotesHint.
  ///
  /// In ar, this message translates to:
  /// **'أي ملاحظات سابقة ذات صلة، أو أوقات محددة يناسبكم فيها تلقي الاتصال الهاتفي...'**
  String get additionalNotesHint;

  /// No description provided for @agreement.
  ///
  /// In ar, this message translates to:
  /// **'أقر بأن البيانات تعبر عن الوقائع بحسب علمي، وأوافق على استخدامها في الحدود اللازمة لمراجعة الشكوى والتواصل بشأنها، مع مراعاة السرية وحقوق الأطراف. ولا يحول هذا النموذج دون حقي في التواصل مع الجهات المختصة.'**
  String get agreement;

  /// No description provided for @privacyNotice.
  ///
  /// In ar, this message translates to:
  /// **'حماية الأطفال وسلامتهم النفسية والجسدية ورعايتهم وتعليمهم أساس رسالة Legend American kindergarten نرحب بالشكاوي ونفحصها بإنصاف وسرية دون تأثير على حقوق الطفل، ونؤكد الاحترام المتبادل بين أولياء الأمور وإدارة المؤسسة وجميع العاملين القائمين على حماية الأطفال ورعايتهم وتعليمهم، وتجنب الإساءة والاتهامات غير المسندة، وصون حق الشكوى والإبلاغ.'**
  String get privacyNotice;

  /// No description provided for @requiredNoteStart.
  ///
  /// In ar, this message translates to:
  /// **'* الحقول المشار إليها بعلامة النجمة ('**
  String get requiredNoteStart;

  /// No description provided for @requiredNoteEnd.
  ///
  /// In ar, this message translates to:
  /// **') هي حقول إلزامية لإتمام تسجيل الشكوى.'**
  String get requiredNoteEnd;

  /// No description provided for @sendComplaint.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الشكوى'**
  String get sendComplaint;

  /// No description provided for @replyTimeStart.
  ///
  /// In ar, this message translates to:
  /// **'يتم مراجعة الطلب والرد الرسمي من الإدارة خلال مدة أقصاها '**
  String get replyTimeStart;

  /// No description provided for @replyTime.
  ///
  /// In ar, this message translates to:
  /// **'٢٤ إلى ٤٨ ساعة عمل'**
  String get replyTime;

  /// No description provided for @chooseClassAndType.
  ///
  /// In ar, this message translates to:
  /// **'يرجى اختيار الفصل وتصنيف الشكوى.'**
  String get chooseClassAndType;

  /// No description provided for @complaintSent.
  ///
  /// In ar, this message translates to:
  /// **'تم ارسال الشكوى بنجاح'**
  String get complaintSent;

  /// No description provided for @complaintSentTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الشكوى بنجاح'**
  String get complaintSentTitle;

  /// No description provided for @sendAnotherComplaint.
  ///
  /// In ar, this message translates to:
  /// **'إرسال شكوى أخرى'**
  String get sendAnotherComplaint;

  /// No description provided for @complaintSentMessage.
  ///
  /// In ar, this message translates to:
  /// **'شكراً لتواصلكم معنا. تم استلام الملاحظة، وسيتم التواصل معكم عبر الوسيلة المفضلة بعد مراجعتها من الإدارة.'**
  String get complaintSentMessage;

  /// No description provided for @typeSafety.
  ///
  /// In ar, this message translates to:
  /// **'سلامة الطفل او إساءة معاملة'**
  String get typeSafety;

  /// No description provided for @typeConduct.
  ///
  /// In ar, this message translates to:
  /// **'معاملة او سلوك إداري'**
  String get typeConduct;

  /// No description provided for @typeEducation.
  ///
  /// In ar, this message translates to:
  /// **'مشكلة تعليمية او تربوية'**
  String get typeEducation;

  /// No description provided for @typePrivacy.
  ///
  /// In ar, this message translates to:
  /// **'تصوير او خصوصية'**
  String get typePrivacy;

  /// No description provided for @typeAttendance.
  ///
  /// In ar, this message translates to:
  /// **'حضور وانصراف'**
  String get typeAttendance;

  /// No description provided for @typeFees.
  ///
  /// In ar, this message translates to:
  /// **'رسوم او موضوع تعاقدي'**
  String get typeFees;

  /// No description provided for @typeBus.
  ///
  /// In ar, this message translates to:
  /// **'باص'**
  String get typeBus;

  /// No description provided for @typeOther.
  ///
  /// In ar, this message translates to:
  /// **'اخرى'**
  String get typeOther;

  /// No description provided for @contactAny.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أفضلية (وفق ما تراه الإدارة)'**
  String get contactAny;

  /// No description provided for @contactMeeting.
  ///
  /// In ar, this message translates to:
  /// **'طلب مقابلة شخصية بالإدارة'**
  String get contactMeeting;

  /// No description provided for @contactWhatsApp.
  ///
  /// In ar, this message translates to:
  /// **'رسالة واتساب رسمية'**
  String get contactWhatsApp;

  /// No description provided for @contactCall.
  ///
  /// In ar, this message translates to:
  /// **'اتصال هاتفي مباشر'**
  String get contactCall;

  /// No description provided for @bookingPageTitle.
  ///
  /// In ar, this message translates to:
  /// **'Legend | Booking Form'**
  String get bookingPageTitle;

  /// No description provided for @bookingTitle.
  ///
  /// In ar, this message translates to:
  /// **'نموذج التقديم والحجز'**
  String get bookingTitle;

  /// No description provided for @bookingSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'نسعد باستقبال طلبات التقديم والحجز، ونتطلع لانضمام طفلكم إلى عائلة Legend'**
  String get bookingSubtitle;

  /// No description provided for @bookingNote.
  ///
  /// In ar, this message translates to:
  /// **'نحرص على مراجعة جميع طلبات التقديم والتواصل مع أولياء الأمور لاستكمال إجراءات الحجز.'**
  String get bookingNote;

  /// No description provided for @bookingOffice.
  ///
  /// In ar, this message translates to:
  /// **'مكتب تقديمات أولياء الأمور — حضانة ليجند الأمريكية'**
  String get bookingOffice;

  /// No description provided for @childFullNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم الطفل بالكامل'**
  String get childFullNameLabel;

  /// No description provided for @childFullNameHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم الطفل ثلاثياً أو رباعياً'**
  String get childFullNameHint;

  /// No description provided for @birthDateLabel.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ ميلاد الطفل'**
  String get birthDateLabel;

  /// No description provided for @birthDateHint.
  ///
  /// In ar, this message translates to:
  /// **'اختر تاريخ ميلاد الطفل'**
  String get birthDateHint;

  /// No description provided for @motherNameLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم والدة الطفل'**
  String get motherNameLabel;

  /// No description provided for @motherNameHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم الأم'**
  String get motherNameHint;

  /// No description provided for @addressLabel.
  ///
  /// In ar, this message translates to:
  /// **'عنوان الطفل الحالي'**
  String get addressLabel;

  /// No description provided for @addressHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل العنوان'**
  String get addressHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
