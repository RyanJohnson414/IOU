// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
Future<List<IOUsRecord>> getSlipsFromRefs(List<DocumentReference> refs) async {
  final results = await Future.wait(
    refs.map((r) async {
      try {
        final snap = await r.get();
        return snap.exists ? IOUsRecord.fromSnapshot(snap) : null;
      } catch (_) {
        return null; // one bad ref won't break the whole list
      }
    }),
  );
  return results.whereType<IOUsRecord>().toList();
}
