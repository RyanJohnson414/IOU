import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

List<UsersRecord> filterFriendsByButton(
  List<UsersRecord>? allFriends,
  String? selectedButton,
  List<DocumentReference>? owesYou,
  List<DocumentReference>? youOwe,
  List<DocumentReference>? settled,
) {
  final friends = allFriends ?? [];
  final choice = (selectedButton ?? 'All').trim().toLowerCase();

  // Choose which reference list to filter by
  List<DocumentReference>? refs;
  if (choice == 'owes you') {
    refs = owesYou;
  } else if (choice == 'you owe') {
    refs = youOwe;
  } else if (choice == 'settled') {
    refs = settled;
  } else {
    // "All", or anything unexpected: return everyone
    return List<UsersRecord>.from(friends);
  }

  if (refs == null || refs.isEmpty) return [];

  // Compare by path so matching works even when the refs are different instances
  final refPaths = refs.map((r) => r.path).toSet();
  return friends.where((f) => refPaths.contains(f.reference.path)).toList();
}
