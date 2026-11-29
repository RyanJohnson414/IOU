import '/components/button/button_widget.dart';
import '/components/text_field/text_field_widget.dart';
import '/components/text_field_password/text_field_password_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_widget.dart' show LoginWidget;
import 'package:flutter/material.dart';

class LoginModel extends FlutterFlowModel<LoginWidget> {
  ///  Local state fields for this page.

  bool emailExist = false;

  ///  State fields for stateful widgets in this page.

  // Model for Email_field.
  late TextFieldModel emailFieldModel;
  // Model for TextField_password component.
  late TextFieldPasswordModel textFieldPasswordModel;
  // Model for Button.
  late ButtonModel buttonModel1;
  // Model for Button.
  late ButtonModel buttonModel2;
  // Model for Button.
  late ButtonModel buttonModel3;

  @override
  void initState(BuildContext context) {
    emailFieldModel = createModel(context, () => TextFieldModel());
    textFieldPasswordModel =
        createModel(context, () => TextFieldPasswordModel());
    buttonModel1 = createModel(context, () => ButtonModel());
    buttonModel2 = createModel(context, () => ButtonModel());
    buttonModel3 = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    emailFieldModel.dispose();
    textFieldPasswordModel.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
    buttonModel3.dispose();
  }
}
