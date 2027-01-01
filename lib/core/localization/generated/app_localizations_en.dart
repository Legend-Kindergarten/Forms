// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get kindergartenName => 'Legend American Kindergarten';

  @override
  String get logoSubtitle => 'Kafr El-Sheikh';

  @override
  String get kindergartenPlace => 'Kafr El-Sheikh, Egypt';

  @override
  String get openComplaintForm => 'Send a complaint';

  @override
  String get openBookingForm => 'Apply now';

  @override
  String parentLine(String phone) {
    return 'Parents\' line: +$phone';
  }

  @override
  String get footerAbout =>
      'An early learning school that nurtures curiosity and leadership in a safe, modern environment.';

  @override
  String get footerHoursTitle => 'Working hours and enquiries';

  @override
  String get footerHours => 'Sunday - Thursday: 8:00 AM - 4:00 PM';

  @override
  String get footerRights =>
      'All rights reserved © Legend American Kindergarten';

  @override
  String get requiredField => 'This field is required';

  @override
  String get requiredChoice => 'Please choose an option';

  @override
  String get invalidPhone => 'Please enter a valid Egyptian mobile number';

  @override
  String get optional => 'Optional';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get sending => 'Sending...';

  @override
  String get phoneLabel => 'Contact phone number';

  @override
  String get sendFailed =>
      'Sorry, we could not send your request. Please try again in a little while.';

  @override
  String get tooManyComplaints =>
      'We have received several complaints from this internet connection. Please try again later, or call us.';

  @override
  String get complaintPageTitle => 'Legend | Complaints Form';

  @override
  String get complaintTitle => 'Parent complaint or feedback form';

  @override
  String get complaintSubtitle =>
      'We welcome complaints to keep children safe and to protect the rights of families and staff';

  @override
  String get complaintNote =>
      'All feedback is handled by the academic administration with care and full confidentiality';

  @override
  String get complaintOffice =>
      'Parent complaints office — Legend American Kindergarten';

  @override
  String get familySectionNumber => '1';

  @override
  String get familySectionTitle => 'Parent and child details';

  @override
  String get familySectionSubtitle =>
      'Please enter the basic details so we can verify them and follow up with you directly';

  @override
  String get parentNameLabel => 'Parent\'s full name';

  @override
  String get parentNameHint => 'Enter the parent\'s full name';

  @override
  String get childNameLabel => 'Child\'s name';

  @override
  String get childNameHint => 'The child\'s name as registered with us';

  @override
  String get childNameHelper => 'As in school records';

  @override
  String get classroomLabel => 'Class or stage';

  @override
  String get classroomHint => 'Choose the child\'s class...';

  @override
  String get complaintSectionNumber => '2';

  @override
  String get complaintSectionTitle => 'Complaint or feedback details';

  @override
  String get complaintSectionSubtitle =>
      'Tell us what happened so we can deal with it and keep improving';

  @override
  String get complaintTypeLabel => 'What is the complaint about?';

  @override
  String get complaintTypeHint => 'Choose the complaint type...';

  @override
  String get incidentDateLabel => 'When did it happen?';

  @override
  String get incidentDateHint => 'Choose the date';

  @override
  String get detailsLabel => 'Complaint or feedback in detail';

  @override
  String get detailsHint =>
      'Please describe what happened clearly, including any names or times that can help us review it and take action...';

  @override
  String get contactLabel => 'Preferred way to contact you';

  @override
  String get contactHint => 'Choose a contact method';

  @override
  String get calledBeforeLabel =>
      'Have you contacted us about this problem before?';

  @override
  String get desiredActionLabel =>
      'What would you like the administration to do?';

  @override
  String get desiredActionHint =>
      'Tell us the solution or action you expect from the administration…';

  @override
  String get additionalNotesLabel => 'Additional information';

  @override
  String get additionalNotesHint =>
      'Any related past notes, or the times that suit you for a phone call...';

  @override
  String get agreement =>
      'I confirm that this information reflects the facts to the best of my knowledge. I agree to its use only as needed to review the complaint and contact me about it, with respect for confidentiality and the rights of everyone involved. This form does not affect my right to contact the relevant authorities.';

  @override
  String get privacyNotice =>
      'Protecting children, their emotional and physical safety, their care and their education is at the heart of Legend American Kindergarten\'s mission. We welcome complaints and review them fairly and confidentially, without affecting the child\'s rights. We ask for mutual respect between parents, the administration and all staff who protect, care for and teach the children, for offence and unsupported accusations to be avoided, and we uphold the right to complain and report.';

  @override
  String get requiredNoteStart => '* Fields marked with an asterisk (';

  @override
  String get requiredNoteEnd => ') must be completed to submit the complaint.';

  @override
  String get sendComplaint => 'Send complaint';

  @override
  String get replyTimeStart =>
      'The administration reviews the request and replies officially within ';

  @override
  String get replyTime => '24 to 48 working hours';

  @override
  String get chooseClassAndType =>
      'Please choose the class and the complaint type.';

  @override
  String get complaintSent => 'Your complaint was sent';

  @override
  String get complaintSentTitle => 'Your complaint has been registered';

  @override
  String get sendAnotherComplaint => 'Send another complaint';

  @override
  String get complaintSentMessage =>
      'Thank you for contacting us. We have received your feedback, and we will contact you in your preferred way after the administration has reviewed it.';

  @override
  String get typeSafety => 'Child safety or mistreatment';

  @override
  String get typeConduct => 'Staff or administrative conduct';

  @override
  String get typeEducation => 'Teaching or educational issue';

  @override
  String get typePrivacy => 'Photography or privacy';

  @override
  String get typeAttendance => 'Arrival and pick-up';

  @override
  String get typeFees => 'Fees or contract';

  @override
  String get typeBus => 'Bus';

  @override
  String get typeOther => 'Other';

  @override
  String get contactAny => 'No preference (up to the administration)';

  @override
  String get contactMeeting => 'Meeting with the administration';

  @override
  String get contactWhatsApp => 'Official WhatsApp message';

  @override
  String get contactCall => 'Direct phone call';

  @override
  String get bookingPageTitle => 'Legend | Booking Form';

  @override
  String get bookingTitle => 'Application and booking form';

  @override
  String get bookingSubtitle =>
      'We are happy to receive your application and look forward to your child joining the Legend family';

  @override
  String get bookingNote =>
      'We review every application and contact parents to complete the booking.';

  @override
  String get bookingOffice =>
      'Admissions office — Legend American Kindergarten';

  @override
  String get childFullNameLabel => 'Child\'s full name';

  @override
  String get childFullNameHint => 'Enter the child\'s full name';

  @override
  String get birthDateLabel => 'Child\'s date of birth';

  @override
  String get birthDateHint => 'Choose the date of birth';

  @override
  String get motherNameLabel => 'Mother\'s name';

  @override
  String get motherNameHint => 'Enter the mother\'s name';

  @override
  String get addressLabel => 'Child\'s current address';

  @override
  String get addressHint => 'Enter the address';
}
