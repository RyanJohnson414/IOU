import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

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

  // "username" field.
  String? _username;
  String get username => _username ?? '';
  bool hasUsername() => _username != null;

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

  // "friends" field.
  List<DocumentReference>? _friends;
  List<DocumentReference> get friends => _friends ?? const [];
  bool hasFriends() => _friends != null;

  // "full_name" field.
  String? _fullName;
  String get fullName => _fullName ?? '';
  bool hasFullName() => _fullName != null;

  // "notifications" field.
  bool? _notifications;
  bool get notifications => _notifications ?? false;
  bool hasNotifications() => _notifications != null;

  // "slips" field.
  List<DocumentReference>? _slips;
  List<DocumentReference> get slips => _slips ?? const [];
  bool hasSlips() => _slips != null;

  // "friendRequests" field.
  List<String>? _friendRequests;
  List<String> get friendRequests => _friendRequests ?? const [];
  bool hasFriendRequests() => _friendRequests != null;

  // "NPSscore" field.
  int? _nPSscore;
  int get nPSscore => _nPSscore ?? 0;
  bool hasNPSscore() => _nPSscore != null;

  // "NPScomment" field.
  String? _nPScomment;
  String get nPScomment => _nPScomment ?? '';
  bool hasNPScomment() => _nPScomment != null;

  // "NPSprompted" field.
  bool? _nPSprompted;
  bool get nPSprompted => _nPSprompted ?? false;
  bool hasNPSprompted() => _nPSprompted != null;

  // "username_last_changed" field.
  DateTime? _usernameLastChanged;
  DateTime? get usernameLastChanged => _usernameLastChanged;
  bool hasUsernameLastChanged() => _usernameLastChanged != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _username = snapshotData['username'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _friends = getDataList(snapshotData['friends']);
    _fullName = snapshotData['full_name'] as String?;
    _notifications = snapshotData['notifications'] as bool?;
    _slips = getDataList(snapshotData['slips']);
    _friendRequests = getDataList(snapshotData['friendRequests']);
    _nPSscore = castToType<int>(snapshotData['NPSscore']);
    _nPScomment = snapshotData['NPScomment'] as String?;
    _nPSprompted = snapshotData['NPSprompted'] as bool?;
    _usernameLastChanged = snapshotData['username_last_changed'] as DateTime?;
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
      other is UsersRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? username,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? fullName,
  bool? notifications,
  int? nPSscore,
  String? nPScomment,
  bool? nPSprompted,
  DateTime? usernameLastChanged,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'username': username,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'full_name': fullName,
      'notifications': notifications,
      'NPSscore': nPSscore,
      'NPScomment': nPScomment,
      'NPSprompted': nPSprompted,
      'username_last_changed': usernameLastChanged,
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
        e1?.username == e2?.username &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        listEquality.equals(e1?.friends, e2?.friends) &&
        e1?.fullName == e2?.fullName &&
        e1?.notifications == e2?.notifications &&
        listEquality.equals(e1?.slips, e2?.slips) &&
        listEquality.equals(e1?.friendRequests, e2?.friendRequests) &&
        e1?.nPSscore == e2?.nPSscore &&
        e1?.nPScomment == e2?.nPScomment &&
        e1?.nPSprompted == e2?.nPSprompted &&
        e1?.usernameLastChanged == e2?.usernameLastChanged;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.username,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        const ListEquality().hash(e?.friends),
        e?.fullName,
        e?.notifications,
        const ListEquality().hash(e?.slips),
        const ListEquality().hash(e?.friendRequests),
        e?.nPSscore,
        e?.nPScomment,
        e?.nPSprompted,
        e?.usernameLastChanged
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
