import '/backend/backend.dart';
import '/components/button/button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'friend_details_widget.dart' show FriendDetailsWidget;
import 'package:flutter/material.dart';

class FriendDetailsModel extends FlutterFlowModel<FriendDetailsWidget> {
  ///  Local state fields for this page.

  List<IOUsRecord> slips = [];
  void addToSlips(IOUsRecord item) => slips.add(item);
  void removeFromSlips(IOUsRecord item) => slips.remove(item);
  void removeAtIndexFromSlips(int index) => slips.removeAt(index);
  void insertAtIndexInSlips(int index, IOUsRecord item) =>
      slips.insert(index, item);
  void updateSlipsAtIndex(int index, Function(IOUsRecord) updateFn) =>
      slips[index] = updateFn(slips[index]);

  String? aiSuggestion;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in FriendDetails widget.
  List<IOUsRecord>? relatedSlips;
  // Stores action output result for [Backend Call - Read Document] action in FriendDetails widget.
  UsersRecord? friendDoc;
  // Stores action output result for [Backend Call - Read Document] action in FriendDetails widget.
  UsersRecord? authDoc;
  // Stores action output result for [AI Agent - Send Message to settleUp ] action in FriendDetails widget.
  String? aiOutput;
  // Model for Button.
  late ButtonModel buttonModel1;
  // Model for Button.
  late ButtonModel buttonModel2;
  // Model for Button.
  late ButtonModel buttonModel3;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => ButtonModel());
    buttonModel2 = createModel(context, () => ButtonModel());
    buttonModel3 = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
    buttonModel3.dispose();
  }
}
