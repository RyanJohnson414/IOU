import '/components/button10_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'change_name_sheet_widget.dart' show ChangeNameSheetWidget;
import 'package:flutter/material.dart';

class ChangeNameSheetModel extends FlutterFlowModel<ChangeNameSheetWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for Button.
  late Button10Model buttonModel1;
  // Model for Button.
  late Button10Model buttonModel2;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => Button10Model());
    buttonModel2 = createModel(context, () => Button10Model());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
