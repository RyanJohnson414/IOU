import '/components/button8_widget.dart';
import '/components/text_field6_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'change_password_popup_widget.dart' show ChangePasswordPopupWidget;
import 'package:flutter/material.dart';

class ChangePasswordPopupModel
    extends FlutterFlowModel<ChangePasswordPopupWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for currentPassword.
  late TextField6Model currentPasswordModel;
  // Model for newPassword.
  late TextField6Model newPasswordModel;
  // Model for newPasswordConfirm.
  late TextField6Model newPasswordConfirmModel;
  // Model for Button.
  late Button8Model buttonModel1;
  // Model for Button.
  late Button8Model buttonModel2;

  @override
  void initState(BuildContext context) {
    currentPasswordModel = createModel(context, () => TextField6Model());
    newPasswordModel = createModel(context, () => TextField6Model());
    newPasswordConfirmModel = createModel(context, () => TextField6Model());
    buttonModel1 = createModel(context, () => Button8Model());
    buttonModel2 = createModel(context, () => Button8Model());
  }

  @override
  void dispose() {
    currentPasswordModel.dispose();
    newPasswordModel.dispose();
    newPasswordConfirmModel.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
