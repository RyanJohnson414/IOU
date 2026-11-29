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

List<UsersRecord>? filterFriends(
  List<UsersRecord> friends,
  String search,
) {
// create a function that filters a list of friends based on a search term
  final query = search.trim().toLowerCase();
  if (query.isEmpty) return friends;

  return friends.where((f) {
    final username = f.username.toLowerCase();
    return username.contains(query);
  }).toList();
}
