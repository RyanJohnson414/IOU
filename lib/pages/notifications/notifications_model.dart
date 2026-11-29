import '/backend/backend.dart';
import '/components/section_header4_widget.dart';
import '/components/top_bar4_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'notifications_widget.dart' show NotificationsWidget;
import 'package:flutter/material.dart';

class NotificationsModel extends FlutterFlowModel<NotificationsWidget> {
  ///  Local state fields for this page.

  List<NotificationsRecord> notifications = [];
  void addToNotifications(NotificationsRecord item) => notifications.add(item);
  void removeFromNotifications(NotificationsRecord item) =>
      notifications.remove(item);
  void removeAtIndexFromNotifications(int index) =>
      notifications.removeAt(index);
  void insertAtIndexInNotifications(int index, NotificationsRecord item) =>
      notifications.insert(index, item);
  void updateNotificationsAtIndex(
          int index, Function(NotificationsRecord) updateFn) =>
      notifications[index] = updateFn(notifications[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Notifications widget.
  List<NotificationsRecord>? notifyQuery;
  // Model for TopBar.
  late TopBar4Model topBarModel;
  // Model for SectionHeader.
  late SectionHeader4Model sectionHeaderModel1;
  // Model for SectionHeader.
  late SectionHeader4Model sectionHeaderModel2;

  @override
  void initState(BuildContext context) {
    topBarModel = createModel(context, () => TopBar4Model());
    sectionHeaderModel1 = createModel(context, () => SectionHeader4Model());
    sectionHeaderModel2 = createModel(context, () => SectionHeader4Model());
  }

  @override
  void dispose() {
    topBarModel.dispose();
    sectionHeaderModel1.dispose();
    sectionHeaderModel2.dispose();
  }
}
