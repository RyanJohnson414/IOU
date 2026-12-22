import '/components/button9_widget.dart';
import '/components/text_field7_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'edit_username_widget.dart' show EditUsernameWidget;
import 'package:flutter/material.dart';

class EditUsernameModel extends FlutterFlowModel<EditUsernameWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for TextField.
  late TextField7Model textFieldModel;
  // Model for Button.
  late Button9Model buttonModel1;
  // Model for Button.
  late Button9Model buttonModel2;

  @override
  void initState(BuildContext context) {
    textFieldModel = createModel(context, () => TextField7Model());
    buttonModel1 = createModel(context, () => Button9Model());
    buttonModel2 = createModel(context, () => Button9Model());
  }

  @override
  void dispose() {
    textFieldModel.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
