import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'request_card_widget.dart' show RequestCardWidget;
import 'package:flutter/material.dart';

class RequestCardModel extends FlutterFlowModel<RequestCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Cloud Function - respondToFriendRequest] action in IconButton widget.
  RespondToFriendRequestCloudFunctionCallResponse? declineResponse;
  // Stores action output result for [Cloud Function - respondToFriendRequest] action in IconButton widget.
  RespondToFriendRequestCloudFunctionCallResponse? acceptResponse;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
