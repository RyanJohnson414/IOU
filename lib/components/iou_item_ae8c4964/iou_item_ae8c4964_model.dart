import '/backend/backend.dart';
import '/components/button/button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'iou_item_ae8c4964_widget.dart' show IouItemAe8c4964Widget;
import 'package:flutter/material.dart';

class IouItemAe8c4964Model extends FlutterFlowModel<IouItemAe8c4964Widget> {
  ///  Local state fields for this component.

  IOUsRecord? slipDoc;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Read Document] action in IouItemAe8c4964 widget.
  IOUsRecord? slipPull;
  // Model for Button.
  late ButtonModel buttonModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}
