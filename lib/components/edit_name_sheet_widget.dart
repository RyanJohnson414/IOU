import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'edit_name_sheet_model.dart';
export 'edit_name_sheet_model.dart';

class EditNameSheetWidget extends StatefulWidget {
  const EditNameSheetWidget({super.key});

  @override
  State<EditNameSheetWidget> createState() => _EditNameSheetWidgetState();
}

class _EditNameSheetWidgetState extends State<EditNameSheetWidget> {
  late EditNameSheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditNameSheetModel());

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
