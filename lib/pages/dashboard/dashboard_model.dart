import '/backend/backend.dart';
import '/components/section_header/section_header_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dashboard_widget.dart' show DashboardWidget;
import 'package:flutter/material.dart';

class DashboardModel extends FlutterFlowModel<DashboardWidget> {
  ///  Local state fields for this page.

  List<IOUsRecord> slips = [];
  void addToSlips(IOUsRecord item) => slips.add(item);
  void removeFromSlips(IOUsRecord item) => slips.remove(item);
  void removeAtIndexFromSlips(int index) => slips.removeAt(index);
  void insertAtIndexInSlips(int index, IOUsRecord item) =>
      slips.insert(index, item);
  void updateSlipsAtIndex(int index, Function(IOUsRecord) updateFn) =>
      slips[index] = updateFn(slips[index]);

  int notificationCount = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Dashboard widget.
  List<IOUsRecord>? slipsOutput;
  // Stores action output result for [Firestore Query - Query a collection] action in Dashboard widget.
  int? notifyQuery;
  // Model for SectionHeader.
  late SectionHeaderModel sectionHeaderModel1;
  // Model for SectionHeader.
  late SectionHeaderModel sectionHeaderModel2;

  @override
  void initState(BuildContext context) {
    sectionHeaderModel1 = createModel(context, () => SectionHeaderModel());
    sectionHeaderModel2 = createModel(context, () => SectionHeaderModel());
  }

  @override
  void dispose() {
    sectionHeaderModel1.dispose();
    sectionHeaderModel2.dispose();
  }
}
