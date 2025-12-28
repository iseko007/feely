import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "parent_Children" field.
  List<DocumentReference>? _parentChildren;
  List<DocumentReference> get parentChildren => _parentChildren ?? const [];
  bool hasParentChildren() => _parentChildren != null;

  // "child_ParentNickname" field.
  String? _childParentNickname;
  String get childParentNickname => _childParentNickname ?? '';
  bool hasChildParentNickname() => _childParentNickname != null;

  // "child_Age" field.
  int? _childAge;
  int get childAge => _childAge ?? 0;
  bool hasChildAge() => _childAge != null;

  // "parentOnboardingStep" field.
  int? _parentOnboardingStep;
  int get parentOnboardingStep => _parentOnboardingStep ?? 0;
  bool hasParentOnboardingStep() => _parentOnboardingStep != null;

  // "parentOnboardingDone" field.
  bool? _parentOnboardingDone;
  bool get parentOnboardingDone => _parentOnboardingDone ?? false;
  bool hasParentOnboardingDone() => _parentOnboardingDone != null;

  // "child_ParentRefs" field.
  List<DocumentReference>? _childParentRefs;
  List<DocumentReference> get childParentRefs => _childParentRefs ?? const [];
  bool hasChildParentRefs() => _childParentRefs != null;

  // "child_accentColor" field.
  Color? _childAccentColor;
  Color? get childAccentColor => _childAccentColor;
  bool hasChildAccentColor() => _childAccentColor != null;

  // "child_backgroundColor" field.
  Color? _childBackgroundColor;
  Color? get childBackgroundColor => _childBackgroundColor;
  bool hasChildBackgroundColor() => _childBackgroundColor != null;

  // "child_OwnNickname" field.
  String? _childOwnNickname;
  String get childOwnNickname => _childOwnNickname ?? '';
  bool hasChildOwnNickname() => _childOwnNickname != null;

  // "child_avatarImage" field.
  String? _childAvatarImage;
  String get childAvatarImage => _childAvatarImage ?? '';
  bool hasChildAvatarImage() => _childAvatarImage != null;

  // "child_currentPoints" field.
  int? _childCurrentPoints;
  int get childCurrentPoints => _childCurrentPoints ?? 0;
  bool hasChildCurrentPoints() => _childCurrentPoints != null;

  // "parent_Age" field.
  int? _parentAge;
  int get parentAge => _parentAge ?? 0;
  bool hasParentAge() => _parentAge != null;

  // "parent_Sex" field.
  String? _parentSex;
  String get parentSex => _parentSex ?? '';
  bool hasParentSex() => _parentSex != null;

  // "parent_Location" field.
  String? _parentLocation;
  String get parentLocation => _parentLocation ?? '';
  bool hasParentLocation() => _parentLocation != null;

  // "parent_ChildrenNum" field.
  int? _parentChildrenNum;
  int get parentChildrenNum => _parentChildrenNum ?? 0;
  bool hasParentChildrenNum() => _parentChildrenNum != null;

  // "parent_MaritalStatus" field.
  String? _parentMaritalStatus;
  String get parentMaritalStatus => _parentMaritalStatus ?? '';
  bool hasParentMaritalStatus() => _parentMaritalStatus != null;

  // "parent_Childhood" field.
  String? _parentChildhood;
  String get parentChildhood => _parentChildhood ?? '';
  bool hasParentChildhood() => _parentChildhood != null;

  // "parent_TimeWithChildren" field.
  String? _parentTimeWithChildren;
  String get parentTimeWithChildren => _parentTimeWithChildren ?? '';
  bool hasParentTimeWithChildren() => _parentTimeWithChildren != null;

  // "parent_MutualHobby" field.
  bool? _parentMutualHobby;
  bool get parentMutualHobby => _parentMutualHobby ?? false;
  bool hasParentMutualHobby() => _parentMutualHobby != null;

  // "parent_TalkFeelings" field.
  String? _parentTalkFeelings;
  String get parentTalkFeelings => _parentTalkFeelings ?? '';
  bool hasParentTalkFeelings() => _parentTalkFeelings != null;

  // "parent_Reaction" field.
  String? _parentReaction;
  String get parentReaction => _parentReaction ?? '';
  bool hasParentReaction() => _parentReaction != null;

  // "parent_Goals" field.
  List<String>? _parentGoals;
  List<String> get parentGoals => _parentGoals ?? const [];
  bool hasParentGoals() => _parentGoals != null;

  // "parent_ChildrenRemindersBool" field.
  bool? _parentChildrenRemindersBool;
  bool get parentChildrenRemindersBool => _parentChildrenRemindersBool ?? false;
  bool hasParentChildrenRemindersBool() => _parentChildrenRemindersBool != null;

  // "parent_MorningCheckin" field.
  String? _parentMorningCheckin;
  String get parentMorningCheckin => _parentMorningCheckin ?? '';
  bool hasParentMorningCheckin() => _parentMorningCheckin != null;

  // "parent_AfternoonCheckin" field.
  String? _parentAfternoonCheckin;
  String get parentAfternoonCheckin => _parentAfternoonCheckin ?? '';
  bool hasParentAfternoonCheckin() => _parentAfternoonCheckin != null;

  // "parent_EveningCheckin" field.
  String? _parentEveningCheckin;
  String get parentEveningCheckin => _parentEveningCheckin ?? '';
  bool hasParentEveningCheckin() => _parentEveningCheckin != null;

  // "parent_ParentAlertsBool" field.
  bool? _parentParentAlertsBool;
  bool get parentParentAlertsBool => _parentParentAlertsBool ?? false;
  bool hasParentParentAlertsBool() => _parentParentAlertsBool != null;

  // "parent_LowMoodAlertsBool" field.
  bool? _parentLowMoodAlertsBool;
  bool get parentLowMoodAlertsBool => _parentLowMoodAlertsBool ?? false;
  bool hasParentLowMoodAlertsBool() => _parentLowMoodAlertsBool != null;

  // "parent_InactivityAlertsBool" field.
  bool? _parentInactivityAlertsBool;
  bool get parentInactivityAlertsBool => _parentInactivityAlertsBool ?? false;
  bool hasParentInactivityAlertsBool() => _parentInactivityAlertsBool != null;

  // "child_ParentAvatar" field.
  String? _childParentAvatar;
  String get childParentAvatar => _childParentAvatar ?? '';
  bool hasChildParentAvatar() => _childParentAvatar != null;

  // "child_moodStreakCount" field.
  int? _childMoodStreakCount;
  int get childMoodStreakCount => _childMoodStreakCount ?? 0;
  bool hasChildMoodStreakCount() => _childMoodStreakCount != null;

  // "child_lastMoodComplete" field.
  DateTime? _childLastMoodComplete;
  DateTime? get childLastMoodComplete => _childLastMoodComplete;
  bool hasChildLastMoodComplete() => _childLastMoodComplete != null;

  // "child_circleStreakCount" field.
  int? _childCircleStreakCount;
  int get childCircleStreakCount => _childCircleStreakCount ?? 0;
  bool hasChildCircleStreakCount() => _childCircleStreakCount != null;

  // "child_lastCircleComplete" field.
  DateTime? _childLastCircleComplete;
  DateTime? get childLastCircleComplete => _childLastCircleComplete;
  bool hasChildLastCircleComplete() => _childLastCircleComplete != null;

  // "child_dayStreakCount" field.
  int? _childDayStreakCount;
  int get childDayStreakCount => _childDayStreakCount ?? 0;
  bool hasChildDayStreakCount() => _childDayStreakCount != null;

  // "child_lastDayComplete" field.
  DateTime? _childLastDayComplete;
  DateTime? get childLastDayComplete => _childLastDayComplete;
  bool hasChildLastDayComplete() => _childLastDayComplete != null;

  // "child_circleTotalDays" field.
  int? _childCircleTotalDays;
  int get childCircleTotalDays => _childCircleTotalDays ?? 0;
  bool hasChildCircleTotalDays() => _childCircleTotalDays != null;

  // "child_dayTotalDays" field.
  int? _childDayTotalDays;
  int get childDayTotalDays => _childDayTotalDays ?? 0;
  bool hasChildDayTotalDays() => _childDayTotalDays != null;

  // "savedArticles" field.
  List<DocumentReference>? _savedArticles;
  List<DocumentReference> get savedArticles => _savedArticles ?? const [];
  bool hasSavedArticles() => _savedArticles != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  bool hasRole() => _role != null;

  // "child_lastArticleComplete" field.
  DateTime? _childLastArticleComplete;
  DateTime? get childLastArticleComplete => _childLastArticleComplete;
  bool hasChildLastArticleComplete() => _childLastArticleComplete != null;

  // "child_Sex" field.
  String? _childSex;
  String get childSex => _childSex ?? '';
  bool hasChildSex() => _childSex != null;

  // "child_onboardingDone" field.
  bool? _childOnboardingDone;
  bool get childOnboardingDone => _childOnboardingDone ?? false;
  bool hasChildOnboardingDone() => _childOnboardingDone != null;

  // "paidPlan" field.
  String? _paidPlan;
  String get paidPlan => _paidPlan ?? '';
  bool hasPaidPlan() => _paidPlan != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _type = snapshotData['type'] as String?;
    _parentChildren = getDataList(snapshotData['parent_Children']);
    _childParentNickname = snapshotData['child_ParentNickname'] as String?;
    _childAge = castToType<int>(snapshotData['child_Age']);
    _parentOnboardingStep =
        castToType<int>(snapshotData['parentOnboardingStep']);
    _parentOnboardingDone = snapshotData['parentOnboardingDone'] as bool?;
    _childParentRefs = getDataList(snapshotData['child_ParentRefs']);
    _childAccentColor = getSchemaColor(snapshotData['child_accentColor']);
    _childBackgroundColor =
        getSchemaColor(snapshotData['child_backgroundColor']);
    _childOwnNickname = snapshotData['child_OwnNickname'] as String?;
    _childAvatarImage = snapshotData['child_avatarImage'] as String?;
    _childCurrentPoints = castToType<int>(snapshotData['child_currentPoints']);
    _parentAge = castToType<int>(snapshotData['parent_Age']);
    _parentSex = snapshotData['parent_Sex'] as String?;
    _parentLocation = snapshotData['parent_Location'] as String?;
    _parentChildrenNum = castToType<int>(snapshotData['parent_ChildrenNum']);
    _parentMaritalStatus = snapshotData['parent_MaritalStatus'] as String?;
    _parentChildhood = snapshotData['parent_Childhood'] as String?;
    _parentTimeWithChildren =
        snapshotData['parent_TimeWithChildren'] as String?;
    _parentMutualHobby = snapshotData['parent_MutualHobby'] as bool?;
    _parentTalkFeelings = snapshotData['parent_TalkFeelings'] as String?;
    _parentReaction = snapshotData['parent_Reaction'] as String?;
    _parentGoals = getDataList(snapshotData['parent_Goals']);
    _parentChildrenRemindersBool =
        snapshotData['parent_ChildrenRemindersBool'] as bool?;
    _parentMorningCheckin = snapshotData['parent_MorningCheckin'] as String?;
    _parentAfternoonCheckin =
        snapshotData['parent_AfternoonCheckin'] as String?;
    _parentEveningCheckin = snapshotData['parent_EveningCheckin'] as String?;
    _parentParentAlertsBool = snapshotData['parent_ParentAlertsBool'] as bool?;
    _parentLowMoodAlertsBool =
        snapshotData['parent_LowMoodAlertsBool'] as bool?;
    _parentInactivityAlertsBool =
        snapshotData['parent_InactivityAlertsBool'] as bool?;
    _childParentAvatar = snapshotData['child_ParentAvatar'] as String?;
    _childMoodStreakCount =
        castToType<int>(snapshotData['child_moodStreakCount']);
    _childLastMoodComplete =
        snapshotData['child_lastMoodComplete'] as DateTime?;
    _childCircleStreakCount =
        castToType<int>(snapshotData['child_circleStreakCount']);
    _childLastCircleComplete =
        snapshotData['child_lastCircleComplete'] as DateTime?;
    _childDayStreakCount =
        castToType<int>(snapshotData['child_dayStreakCount']);
    _childLastDayComplete = snapshotData['child_lastDayComplete'] as DateTime?;
    _childCircleTotalDays =
        castToType<int>(snapshotData['child_circleTotalDays']);
    _childDayTotalDays = castToType<int>(snapshotData['child_dayTotalDays']);
    _savedArticles = getDataList(snapshotData['savedArticles']);
    _role = snapshotData['role'] as String?;
    _childLastArticleComplete =
        snapshotData['child_lastArticleComplete'] as DateTime?;
    _childSex = snapshotData['child_Sex'] as String?;
    _childOnboardingDone = snapshotData['child_onboardingDone'] as bool?;
    _paidPlan = snapshotData['paidPlan'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? type,
  String? childParentNickname,
  int? childAge,
  int? parentOnboardingStep,
  bool? parentOnboardingDone,
  Color? childAccentColor,
  Color? childBackgroundColor,
  String? childOwnNickname,
  String? childAvatarImage,
  int? childCurrentPoints,
  int? parentAge,
  String? parentSex,
  String? parentLocation,
  int? parentChildrenNum,
  String? parentMaritalStatus,
  String? parentChildhood,
  String? parentTimeWithChildren,
  bool? parentMutualHobby,
  String? parentTalkFeelings,
  String? parentReaction,
  bool? parentChildrenRemindersBool,
  String? parentMorningCheckin,
  String? parentAfternoonCheckin,
  String? parentEveningCheckin,
  bool? parentParentAlertsBool,
  bool? parentLowMoodAlertsBool,
  bool? parentInactivityAlertsBool,
  String? childParentAvatar,
  int? childMoodStreakCount,
  DateTime? childLastMoodComplete,
  int? childCircleStreakCount,
  DateTime? childLastCircleComplete,
  int? childDayStreakCount,
  DateTime? childLastDayComplete,
  int? childCircleTotalDays,
  int? childDayTotalDays,
  String? role,
  DateTime? childLastArticleComplete,
  String? childSex,
  bool? childOnboardingDone,
  String? paidPlan,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'type': type,
      'child_ParentNickname': childParentNickname,
      'child_Age': childAge,
      'parentOnboardingStep': parentOnboardingStep,
      'parentOnboardingDone': parentOnboardingDone,
      'child_accentColor': childAccentColor,
      'child_backgroundColor': childBackgroundColor,
      'child_OwnNickname': childOwnNickname,
      'child_avatarImage': childAvatarImage,
      'child_currentPoints': childCurrentPoints,
      'parent_Age': parentAge,
      'parent_Sex': parentSex,
      'parent_Location': parentLocation,
      'parent_ChildrenNum': parentChildrenNum,
      'parent_MaritalStatus': parentMaritalStatus,
      'parent_Childhood': parentChildhood,
      'parent_TimeWithChildren': parentTimeWithChildren,
      'parent_MutualHobby': parentMutualHobby,
      'parent_TalkFeelings': parentTalkFeelings,
      'parent_Reaction': parentReaction,
      'parent_ChildrenRemindersBool': parentChildrenRemindersBool,
      'parent_MorningCheckin': parentMorningCheckin,
      'parent_AfternoonCheckin': parentAfternoonCheckin,
      'parent_EveningCheckin': parentEveningCheckin,
      'parent_ParentAlertsBool': parentParentAlertsBool,
      'parent_LowMoodAlertsBool': parentLowMoodAlertsBool,
      'parent_InactivityAlertsBool': parentInactivityAlertsBool,
      'child_ParentAvatar': childParentAvatar,
      'child_moodStreakCount': childMoodStreakCount,
      'child_lastMoodComplete': childLastMoodComplete,
      'child_circleStreakCount': childCircleStreakCount,
      'child_lastCircleComplete': childLastCircleComplete,
      'child_dayStreakCount': childDayStreakCount,
      'child_lastDayComplete': childLastDayComplete,
      'child_circleTotalDays': childCircleTotalDays,
      'child_dayTotalDays': childDayTotalDays,
      'role': role,
      'child_lastArticleComplete': childLastArticleComplete,
      'child_Sex': childSex,
      'child_onboardingDone': childOnboardingDone,
      'paidPlan': paidPlan,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.type == e2?.type &&
        listEquality.equals(e1?.parentChildren, e2?.parentChildren) &&
        e1?.childParentNickname == e2?.childParentNickname &&
        e1?.childAge == e2?.childAge &&
        e1?.parentOnboardingStep == e2?.parentOnboardingStep &&
        e1?.parentOnboardingDone == e2?.parentOnboardingDone &&
        listEquality.equals(e1?.childParentRefs, e2?.childParentRefs) &&
        e1?.childAccentColor == e2?.childAccentColor &&
        e1?.childBackgroundColor == e2?.childBackgroundColor &&
        e1?.childOwnNickname == e2?.childOwnNickname &&
        e1?.childAvatarImage == e2?.childAvatarImage &&
        e1?.childCurrentPoints == e2?.childCurrentPoints &&
        e1?.parentAge == e2?.parentAge &&
        e1?.parentSex == e2?.parentSex &&
        e1?.parentLocation == e2?.parentLocation &&
        e1?.parentChildrenNum == e2?.parentChildrenNum &&
        e1?.parentMaritalStatus == e2?.parentMaritalStatus &&
        e1?.parentChildhood == e2?.parentChildhood &&
        e1?.parentTimeWithChildren == e2?.parentTimeWithChildren &&
        e1?.parentMutualHobby == e2?.parentMutualHobby &&
        e1?.parentTalkFeelings == e2?.parentTalkFeelings &&
        e1?.parentReaction == e2?.parentReaction &&
        listEquality.equals(e1?.parentGoals, e2?.parentGoals) &&
        e1?.parentChildrenRemindersBool == e2?.parentChildrenRemindersBool &&
        e1?.parentMorningCheckin == e2?.parentMorningCheckin &&
        e1?.parentAfternoonCheckin == e2?.parentAfternoonCheckin &&
        e1?.parentEveningCheckin == e2?.parentEveningCheckin &&
        e1?.parentParentAlertsBool == e2?.parentParentAlertsBool &&
        e1?.parentLowMoodAlertsBool == e2?.parentLowMoodAlertsBool &&
        e1?.parentInactivityAlertsBool == e2?.parentInactivityAlertsBool &&
        e1?.childParentAvatar == e2?.childParentAvatar &&
        e1?.childMoodStreakCount == e2?.childMoodStreakCount &&
        e1?.childLastMoodComplete == e2?.childLastMoodComplete &&
        e1?.childCircleStreakCount == e2?.childCircleStreakCount &&
        e1?.childLastCircleComplete == e2?.childLastCircleComplete &&
        e1?.childDayStreakCount == e2?.childDayStreakCount &&
        e1?.childLastDayComplete == e2?.childLastDayComplete &&
        e1?.childCircleTotalDays == e2?.childCircleTotalDays &&
        e1?.childDayTotalDays == e2?.childDayTotalDays &&
        listEquality.equals(e1?.savedArticles, e2?.savedArticles) &&
        e1?.role == e2?.role &&
        e1?.childLastArticleComplete == e2?.childLastArticleComplete &&
        e1?.childSex == e2?.childSex &&
        e1?.childOnboardingDone == e2?.childOnboardingDone &&
        e1?.paidPlan == e2?.paidPlan;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.type,
        e?.parentChildren,
        e?.childParentNickname,
        e?.childAge,
        e?.parentOnboardingStep,
        e?.parentOnboardingDone,
        e?.childParentRefs,
        e?.childAccentColor,
        e?.childBackgroundColor,
        e?.childOwnNickname,
        e?.childAvatarImage,
        e?.childCurrentPoints,
        e?.parentAge,
        e?.parentSex,
        e?.parentLocation,
        e?.parentChildrenNum,
        e?.parentMaritalStatus,
        e?.parentChildhood,
        e?.parentTimeWithChildren,
        e?.parentMutualHobby,
        e?.parentTalkFeelings,
        e?.parentReaction,
        e?.parentGoals,
        e?.parentChildrenRemindersBool,
        e?.parentMorningCheckin,
        e?.parentAfternoonCheckin,
        e?.parentEveningCheckin,
        e?.parentParentAlertsBool,
        e?.parentLowMoodAlertsBool,
        e?.parentInactivityAlertsBool,
        e?.childParentAvatar,
        e?.childMoodStreakCount,
        e?.childLastMoodComplete,
        e?.childCircleStreakCount,
        e?.childLastCircleComplete,
        e?.childDayStreakCount,
        e?.childLastDayComplete,
        e?.childCircleTotalDays,
        e?.childDayTotalDays,
        e?.savedArticles,
        e?.role,
        e?.childLastArticleComplete,
        e?.childSex,
        e?.childOnboardingDone,
        e?.paidPlan
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
