// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class IouReminderButton extends StatefulWidget {
  const IouReminderButton({super.key, this.width, this.height, this.slip});

  final double? width;
  final double? height;
  final DocumentReference? slip;

  @override
  State<IouReminderButton> createState() => _IouReminderButtonState();
}

class _IouReminderButtonState extends State<IouReminderButton> {
  Stream<DocumentSnapshot>? _slips;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _slips = widget.slip?.snapshots();
  }

  @override
  void didUpdateWidget(covariant IouReminderButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.slip != widget.slip) _slips = widget.slip?.snapshots();
  }

  Future<void> _send(User user, String id) async {
    if (_sending) return;
    setState(() => _sending = true);
    var message = 'Error: Could not confirm the reminder status.';
    try {
      final token = await user.getIdToken();
      final response = await http
          .post(
            Uri.https('us-central1-iou-app-91edc.cloudfunctions.net',
                '/sendReminder'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json'
            },
            body: jsonEncode({
              'data': {'iouId': id}
            }),
          )
          .timeout(const Duration(seconds: 12));
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final error = body['error'] as Map<String, dynamic>?;
      if (error != null) {
        final detail = error['message'];
        message = error['status'] == 'RESOURCE_EXHAUSTED'
            ? '$detail'
            : 'Error: $detail';
      } else if (response.statusCode == 200) {
        final result = body['result'] as Map<String, dynamic>;
        final name = result['recipientName'];
        message = result['pushSent'] == true
            ? 'Reminder sent to $name.'
            : 'Reminder sent. $name may not see a push notification.';
      }
    } catch (_) {
      // A failed response can arrive after the server saved the reminder.
    }
    if (!mounted) return;
    setState(() => _sending = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: _slips,
      builder: (context, snapshot) {
        final user = FirebaseAuth.instance.currentUser;
        final slip = widget.slip;
        final data = snapshot.data?.data() as Map<String, dynamic>?;
        if (user == null ||
            slip == null ||
            data == null ||
            snapshot.data?.reference != slip ||
            data['isOpen'] != true ||
            data['status'] == 'settled' ||
            (data['owner'] as DocumentReference?)?.path !=
                'users/${user.uid}') {
          return const SizedBox.shrink();
        }
        final recipient = data['recipient'] as DocumentReference?;
        if (recipient == null || recipient.path == 'users/${user.uid}') {
          return const SizedBox.shrink();
        }
        return TextButton(
          onPressed: _sending ? null : () => _send(user, slip.id),
          child: Text(_sending ? 'Sending…' : 'Send Reminder'),
        );
      },
    );
  }
}
