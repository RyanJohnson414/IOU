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

List<UsersRecord> slipsToFriendDocs(
  List<IOUsRecord>? slips,
  DocumentReference? me,
  String? bucket,
  List<UsersRecord>? allFriends,
) {
  if (slips == null || me == null || allFriends == null || bucket == null) {
    return [];
  }

  // Collect the paths of every user that belongs in this bucket
  final matchPaths = <String>{};

  for (final s in slips) {
    final owner = s.owner; // assumed: the person who is owed
    final recipient = s.recipient; // assumed: the person who owes
    if (owner == null || recipient == null) continue;

    final iAmOwner = owner.path == me.path;
    final iAmRecipient = recipient.path == me.path;
    if (!iAmOwner && !iAmRecipient) continue;

    final other = iAmOwner ? recipient : owner;

    String slipBucket;
    if (s.status == 'settled') {
      slipBucket = 'settled';
    } else if (iAmOwner) {
      slipBucket = 'owesYou';
    } else {
      slipBucket = 'youOwe';
    }

    if (slipBucket == bucket) matchPaths.add(other.path);
  }

  // Return the matching docs from the friends list you already loaded
  return allFriends
      .where((f) => matchPaths.contains(f.reference.path))
      .toList();
}
