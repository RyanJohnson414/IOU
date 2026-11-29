import '/components/button6_widget.dart';
import '/components/form_label3_widget.dart';
import '/components/section_header3_widget.dart';
import '/components/text_field5_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'settle_up_popup_widget.dart' show SettleUpPopupWidget;
import 'package:flutter/material.dart';

class SettleUpPopupModel extends FlutterFlowModel<SettleUpPopupWidget> {
  ///  Local state fields for this component.

  List<DocumentReference> selectedSlips = [];
  void addToSelectedSlips(DocumentReference item) => selectedSlips.add(item);
  void removeFromSelectedSlips(DocumentReference item) =>
      selectedSlips.remove(item);
  void removeAtIndexFromSelectedSlips(int index) =>
      selectedSlips.removeAt(index);
  void insertAtIndexInSelectedSlips(int index, DocumentReference item) =>
      selectedSlips.insert(index, item);
  void updateSelectedSlipsAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      selectedSlips[index] = updateFn(selectedSlips[index]);

  ///  State fields for stateful widgets in this component.

  // Model for FormLabel.
  late FormLabel3Model formLabelModel;
  // Model for TextField.
  late TextField5Model textFieldModel;
  // Model for SectionHeader.
  late SectionHeader3Model sectionHeaderModel;
  // Model for Button.
  late Button6Model buttonModel1;
  // Model for Button.
  late Button6Model buttonModel2;

  @override
  void initState(BuildContext context) {
    formLabelModel = createModel(context, () => FormLabel3Model());
    textFieldModel = createModel(context, () => TextField5Model());
    sectionHeaderModel = createModel(context, () => SectionHeader3Model());
    buttonModel1 = createModel(context, () => Button6Model());
    buttonModel2 = createModel(context, () => Button6Model());
  }

  @override
  void dispose() {
    formLabelModel.dispose();
    textFieldModel.dispose();
    sectionHeaderModel.dispose();
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
