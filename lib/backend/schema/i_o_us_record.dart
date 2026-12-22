import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IOUsRecord extends FirestoreRecord {
  IOUsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "date_created" field.
  DateTime? _dateCreated;
  DateTime? get dateCreated => _dateCreated;
  bool hasDateCreated() => _dateCreated != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "recipient" field.
  DocumentReference? _recipient;
  DocumentReference? get recipient => _recipient;
  bool hasRecipient() => _recipient != null;

  // "owner" field.
  DocumentReference? _owner;
  DocumentReference? get owner => _owner;
  bool hasOwner() => _owner != null;

  // "dueDate" field.
  DateTime? _dueDate;
  DateTime? get dueDate => _dueDate;
  bool hasDueDate() => _dueDate != null;

  // "isOpen" field.
  bool? _isOpen;
  bool get isOpen => _isOpen ?? false;
  bool hasIsOpen() => _isOpen != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "monetaryValue" field.
  double? _monetaryValue;
  double get monetaryValue => _monetaryValue ?? 0.0;
  bool hasMonetaryValue() => _monetaryValue != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "notes" field.
  String? _notes;
  String get notes => _notes ?? '';
  bool hasNotes() => _notes != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "settleOfferText" field.
  String? _settleOfferText;
  String get settleOfferText => _settleOfferText ?? '';
  bool hasSettleOfferText() => _settleOfferText != null;

  // "settleOfferSlips" field.
  List<DocumentReference>? _settleOfferSlips;
  List<DocumentReference> get settleOfferSlips => _settleOfferSlips ?? const [];
  bool hasSettleOfferSlips() => _settleOfferSlips != null;

  // "settleOfferSender" field.
  DocumentReference? _settleOfferSender;
  DocumentReference? get settleOfferSender => _settleOfferSender;
  bool hasSettleOfferSender() => _settleOfferSender != null;

  void _initializeFields() {
    _dateCreated = snapshotData['date_created'] as DateTime?;
    _type = snapshotData['type'] as String?;
    _recipient = snapshotData['recipient'] as DocumentReference?;
    _owner = snapshotData['owner'] as DocumentReference?;
    _dueDate = snapshotData['dueDate'] as DateTime?;
    _isOpen = snapshotData['isOpen'] as bool?;
    _description = snapshotData['description'] as String?;
    _monetaryValue = castToType<double>(snapshotData['monetaryValue']);
    _status = snapshotData['status'] as String?;
    _notes = snapshotData['notes'] as String?;
    _title = snapshotData['title'] as String?;
    _settleOfferText = snapshotData['settleOfferText'] as String?;
    _settleOfferSlips = getDataList(snapshotData['settleOfferSlips']);
    _settleOfferSender =
        snapshotData['settleOfferSender'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('IOUs');

  static Stream<IOUsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => IOUsRecord.fromSnapshot(s));

  static Future<IOUsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => IOUsRecord.fromSnapshot(s));

  static IOUsRecord fromSnapshot(DocumentSnapshot snapshot) => IOUsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static IOUsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      IOUsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'IOUsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is IOUsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createIOUsRecordData({
  DateTime? dateCreated,
  String? type,
  DocumentReference? recipient,
  DocumentReference? owner,
  DateTime? dueDate,
  bool? isOpen,
  String? description,
  double? monetaryValue,
  String? status,
  String? notes,
  String? title,
  String? settleOfferText,
  DocumentReference? settleOfferSender,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'date_created': dateCreated,
      'type': type,
      'recipient': recipient,
      'owner': owner,
      'dueDate': dueDate,
      'isOpen': isOpen,
      'description': description,
      'monetaryValue': monetaryValue,
      'status': status,
      'notes': notes,
      'title': title,
      'settleOfferText': settleOfferText,
      'settleOfferSender': settleOfferSender,
    }.withoutNulls,
  );

  return firestoreData;
}

class IOUsRecordDocumentEquality implements Equality<IOUsRecord> {
  const IOUsRecordDocumentEquality();

  @override
  bool equals(IOUsRecord? e1, IOUsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.dateCreated == e2?.dateCreated &&
        e1?.type == e2?.type &&
        e1?.recipient == e2?.recipient &&
        e1?.owner == e2?.owner &&
        e1?.dueDate == e2?.dueDate &&
        e1?.isOpen == e2?.isOpen &&
        e1?.description == e2?.description &&
        e1?.monetaryValue == e2?.monetaryValue &&
        e1?.status == e2?.status &&
        e1?.notes == e2?.notes &&
        e1?.title == e2?.title &&
        e1?.settleOfferText == e2?.settleOfferText &&
        listEquality.equals(e1?.settleOfferSlips, e2?.settleOfferSlips) &&
        e1?.settleOfferSender == e2?.settleOfferSender;
  }

  @override
  int hash(IOUsRecord? e) => const ListEquality().hash([
        e?.dateCreated,
        e?.type,
        e?.recipient,
        e?.owner,
        e?.dueDate,
        e?.isOpen,
        e?.description,
        e?.monetaryValue,
        e?.status,
        e?.notes,
        e?.title,
        e?.settleOfferText,
        const ListEquality().hash(e?.settleOfferSlips),
        e?.settleOfferSender
      ]);

  @override
  bool isValidKey(Object? o) => o is IOUsRecord;
}
