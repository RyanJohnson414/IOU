import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/components/button4/button4_widget.dart';
import '/components/text_field4/text_field4_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboarding_widget.dart' show OnboardingWidget;
import 'package:flutter/material.dart';

class OnboardingModel extends FlutterFlowModel<OnboardingWidget> {
  ///  Local state fields for this page.

  String? usernameError;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataStack = false;
  FFUploadedFile uploadedLocalFile_uploadDataStack =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataStack = '';

  // Model for FullName.
  late TextField4Model fullNameModel;
  // Model for UserName.
  late TextField4Model userNameModel;
  // Model for PhoneNumber.
  late TextField4Model phoneNumberModel;
  // Model for Button.
  late Button4Model buttonModel1;
  // Stores action output result for [Cloud Function - checkUsername] action in Button widget.
  CheckUsernameCloudFunctionCallResponse? usernameCheck;
  // Model for Button.
  late Button4Model buttonModel2;

  @override
  void initState(BuildContext context) {
    fullNameModel = createModel(context, () => TextField4Model());
    userNameModel = createModel(context, () => TextField4Model());
    phoneNumberModel = createModel(context, () => TextField4Model());
    buttonModel1 = createModel(context, () => Button4Model());
    buttonModel2 = createModel(context, () => Button4Model());
  }

  @override
  void dispose() {
    fullNameModel.dispose();
    userNameModel.dispose();
    phoneNumberModel.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
