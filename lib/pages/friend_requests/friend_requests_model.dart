import '/backend/backend.dart';
import '/components/section_header2_widget.dart';
import '/components/top_bar2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'friend_requests_widget.dart' show FriendRequestsWidget;
import 'package:flutter/material.dart';

class FriendRequestsModel extends FlutterFlowModel<FriendRequestsWidget> {
  ///  Local state fields for this page.

  List<UsersRecord> requests = [];
  void addToRequests(UsersRecord item) => requests.add(item);
  void removeFromRequests(UsersRecord item) => requests.remove(item);
  void removeAtIndexFromRequests(int index) => requests.removeAt(index);
  void insertAtIndexInRequests(int index, UsersRecord item) =>
      requests.insert(index, item);
  void updateRequestsAtIndex(int index, Function(UsersRecord) updateFn) =>
      requests[index] = updateFn(requests[index]);

  int requestCount = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in friendRequests widget.
  List<UsersRecord>? friendReqOutput;
  // Model for TopBar.
  late TopBar2Model topBarModel;
  // Model for SectionHeader.
  late SectionHeader2Model sectionHeaderModel;

  @override
  void initState(BuildContext context) {
    topBarModel = createModel(context, () => TopBar2Model());
    sectionHeaderModel = createModel(context, () => SectionHeader2Model());
  }

  @override
  void dispose() {
    topBarModel.dispose();
    sectionHeaderModel.dispose();
  }
}
