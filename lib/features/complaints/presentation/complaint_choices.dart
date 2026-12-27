import '../../../core/manager/app_imports.dart';

/// Text shown for each saved choice. The saved values are always the ones in
/// [AppConstants], because the admin database matches on them.
extension ComplaintChoices on AppLocalizations {
  String complaintType(String value) => switch (value) {
    'سلامة الطفل او إساءة معاملة' => typeSafety,
    'معاملة او سلوك إداري' => typeConduct,
    'مشكلة تعليمية او تربوية' => typeEducation,
    'تصوير او خصوصية' => typePrivacy,
    'حضور وانصراف' => typeAttendance,
    'رسوم او موضوع تعاقدي' => typeFees,
    'باص' => typeBus,
    'اخرى' => typeOther,
    _ => value,
  };

  String contactPreference(String value) => switch (value) {
    'لا توجد أفضلية (وفق ما تراه الإدارة)' => contactAny,
    'طلب مقابلة شخصية بالإدارة' => contactMeeting,
    'رسالة واتساب رسمية' => contactWhatsApp,
    'اتصال هاتفي مباشر' => contactCall,
    _ => value,
  };
}
