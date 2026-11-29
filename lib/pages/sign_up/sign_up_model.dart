import '/components/button/button_widget.dart';
import '/components/text_field/text_field_widget.dart';
import '/components/text_field_password/text_field_password_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'sign_up_widget.dart' show SignUpWidget;
import 'package:flutter/material.dart';

class SignUpModel extends FlutterFlowModel<SignUpWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for emailField.
  late TextFieldModel emailFieldModel;
  // Model for password.
  late TextFieldPasswordModel passwordModel;
  // Model for confirmpassword.
  late TextFieldPasswordModel confirmpasswordModel;
  // Model for Button.
  late ButtonModel buttonModel1;
  // Model for Button.
  late ButtonModel buttonModel2;
  // Model for Button.
  late ButtonModel buttonModel3;

  @override
  void initState(BuildContext context) {
    emailFieldModel = createModel(context, () => TextFieldModel());
    passwordModel = createModel(context, () => TextFieldPasswordModel());
    confirmpasswordModel = createModel(context, () => TextFieldPasswordModel());
    buttonModel1 = createModel(context, () => ButtonModel());
    buttonModel2 = createModel(context, () => ButtonModel());
    buttonModel3 = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    emailFieldModel.dispose();
    passwordModel.dispose();
    confirmpasswordModel.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
    buttonModel3.dispose();
  }
}
