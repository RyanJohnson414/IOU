import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/components/button2_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'friend_row_added_widget.dart' show FriendRowAddedWidget;
import 'package:flutter/material.dart';

class FriendRowAddedModel extends FlutterFlowModel<FriendRowAddedWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for Button.
  late Button2Model buttonModel;
  // Stores action output result for [Cloud Function - sendFriendRequest] action in Button widget.
  SendFriendRequestCloudFunctionCallResponse? friendRequest;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => Button2Model());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
