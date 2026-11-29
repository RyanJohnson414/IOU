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

String? getAgentPrompt(
  List<IOUsRecord> slips,
  UsersRecord user1,
  UsersRecord user2,
) {
  // Takes in a list of IOU slips and formats into a readble string for the IOU agent to suggest a resolution between the two users. it should only use slips where statuses don't equal settled when adding to the prompt. the key values in a slip is monetaryValue which is a number, then owner and recipient which are both document references to user documents. it needs to get the full user document from their reference so it can grab the first names which can be referenced by grabbing their full_name.
  List<String> unresolvedIOUs = [];

  for (var slip in slips) {
    if (slip.status != 'settled') {
      String ownerFirstName = "";
      String recipientFirstName = "";
      if (slip.owner == user1.reference) {
        ownerFirstName = user1.fullName.split(' ')[0];
        recipientFirstName = user2.fullName.split(' ')[0];
      } else {
        ownerFirstName = user2.fullName.split(' ')[0];
        recipientFirstName = user1.fullName.split(' ')[0];
      }
      unresolvedIOUs.add(
          '${ownerFirstName} owes ${recipientFirstName} \$${slip.monetaryValue}');
    }
  }

  return unresolvedIOUs.isNotEmpty ? unresolvedIOUs.join(', ') : null;
}
