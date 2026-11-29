import '/backend/backend.dart';
import '/components/button5_widget.dart';
import '/components/date_picker_widget.dart';
import '/components/form_label2_widget.dart';
import '/components/tab_group2_widget.dart';
import '/components/text_field3_widget.dart';
import '/components/top_bar3_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'send_i_o_u_widget.dart' show SendIOUWidget;
import 'package:flutter/material.dart';

class SendIOUModel extends FlutterFlowModel<SendIOUWidget> {
  ///  Local state fields for this page.

  String slipType = 'monetary';

  List<UsersRecord> friends = [];
  void addToFriends(UsersRecord item) => friends.add(item);
  void removeFromFriends(UsersRecord item) => friends.remove(item);
  void removeAtIndexFromFriends(int index) => friends.removeAt(index);
  void insertAtIndexInFriends(int index, UsersRecord item) =>
      friends.insert(index, item);
  void updateFriendsAtIndex(int index, Function(UsersRecord) updateFn) =>
      friends[index] = updateFn(friends[index]);

  UsersRecord? selectedFriend;

  List<UsersRecord> filteredFriends = [];
  void addToFilteredFriends(UsersRecord item) => filteredFriends.add(item);
  void removeFromFilteredFriends(UsersRecord item) =>
      filteredFriends.remove(item);
  void removeAtIndexFromFilteredFriends(int index) =>
      filteredFriends.removeAt(index);
  void insertAtIndexInFilteredFriends(int index, UsersRecord item) =>
      filteredFriends.insert(index, item);
  void updateFilteredFriendsAtIndex(
          int index, Function(UsersRecord) updateFn) =>
      filteredFriends[index] = updateFn(filteredFriends[index]);

  String? searchTerm;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in SendIOU widget.
  List<UsersRecord>? friendQuery;
  // Model for TopBar.
  late TopBar3Model topBarModel;
  // State field(s) for Input widget.
  FocusNode? inputFocusNode;
  TextEditingController? inputTextController;
  String? Function(BuildContext, String?)? inputTextControllerValidator;
  // Model for slipName.
  late TextField3Model slipNameModel;
  // Model for FormLabel.
  late FormLabel2Model formLabelModel;
  // Model for TabGroup.
  late TabGroup2Model tabGroupModel;
  // Model for monetaryValue.
  late TextField3Model monetaryValueModel;
  // Model for description.
  late TextField3Model descriptionModel;
  // Model for dueDate.
  late DatePickerModel dueDateModel;
  // Model for category.
  late TextField3Model categoryModel;
  // Model for notes.
  late TextField3Model notesModel;
  // Model for Button.
  late Button5Model buttonModel;

  @override
  void initState(BuildContext context) {
    topBarModel = createModel(context, () => TopBar3Model());
    slipNameModel = createModel(context, () => TextField3Model());
    formLabelModel = createModel(context, () => FormLabel2Model());
    tabGroupModel = createModel(context, () => TabGroup2Model());
    monetaryValueModel = createModel(context, () => TextField3Model());
    descriptionModel = createModel(context, () => TextField3Model());
    dueDateModel = createModel(context, () => DatePickerModel());
    categoryModel = createModel(context, () => TextField3Model());
    notesModel = createModel(context, () => TextField3Model());
    buttonModel = createModel(context, () => Button5Model());
  }

  @override
  void dispose() {
    topBarModel.dispose();
    inputFocusNode?.dispose();
    inputTextController?.dispose();

    slipNameModel.dispose();
    formLabelModel.dispose();
    tabGroupModel.dispose();
    monetaryValueModel.dispose();
    descriptionModel.dispose();
    dueDateModel.dispose();
    categoryModel.dispose();
    notesModel.dispose();
    buttonModel.dispose();
  }
}
