import '/components/change_name_sheet_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'edit_name_widget.dart' show EditNameWidget;
import 'package:flutter/material.dart';

class EditNameModel extends FlutterFlowModel<EditNameWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ChangeNameSheet component.
  late ChangeNameSheetModel changeNameSheetModel;

  @override
  void initState(BuildContext context) {
    changeNameSheetModel = createModel(context, () => ChangeNameSheetModel());
  }

  @override
  void dispose() {
    changeNameSheetModel.dispose();
  }
}
