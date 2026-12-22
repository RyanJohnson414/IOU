import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'edit_username_sheet_model.dart';
export 'edit_username_sheet_model.dart';

class EditUsernameSheetWidget extends StatefulWidget {
  const EditUsernameSheetWidget({super.key});

  @override
  State<EditUsernameSheetWidget> createState() =>
      _EditUsernameSheetWidgetState();
}

class _EditUsernameSheetWidgetState extends State<EditUsernameSheetWidget> {
  late EditUsernameSheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditUsernameSheetModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
