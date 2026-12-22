import '/components/button9_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'change_username_sheet_widget.dart' show ChangeUsernameSheetWidget;
import 'package:flutter/material.dart';

class ChangeUsernameSheetModel
    extends FlutterFlowModel<ChangeUsernameSheetWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for Username widget.
  FocusNode? usernameFocusNode;
  TextEditingController? usernameTextController;
  String? Function(BuildContext, String?)? usernameTextControllerValidator;
  // Model for Button.
  late Button9Model buttonModel1;
  // Model for Button.
  late Button9Model buttonModel2;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => Button9Model());
    buttonModel2 = createModel(context, () => Button9Model());
  }

  @override
  void dispose() {
    usernameFocusNode?.dispose();
    usernameTextController?.dispose();

    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
