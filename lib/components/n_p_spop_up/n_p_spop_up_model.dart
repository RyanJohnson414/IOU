import '/flutter_flow/flutter_flow_util.dart';
import 'n_p_spop_up_widget.dart' show NPSpopUpWidget;
import 'package:flutter/material.dart';

class NPSpopUpModel extends FlutterFlowModel<NPSpopUpWidget> {
  ///  Local state fields for this component.

  int? npsScore;

  String? comment;

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
