import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'friends_widget.dart' show FriendsWidget;
import 'package:flutter/material.dart';

class FriendsModel extends FlutterFlowModel<FriendsWidget> {
  ///  Local state fields for this page.

  String? searchvalue;

  List<UsersRecord> friends = [];
  void addToFriends(UsersRecord item) => friends.add(item);
  void removeFromFriends(UsersRecord item) => friends.remove(item);
  void removeAtIndexFromFriends(int index) => friends.removeAt(index);
  void insertAtIndexInFriends(int index, UsersRecord item) =>
      friends.insert(index, item);
  void updateFriendsAtIndex(int index, Function(UsersRecord) updateFn) =>
      friends[index] = updateFn(friends[index]);

  List<UsersRecord> users = [];
  void addToUsers(UsersRecord item) => users.add(item);
  void removeFromUsers(UsersRecord item) => users.remove(item);
  void removeAtIndexFromUsers(int index) => users.removeAt(index);
  void insertAtIndexInUsers(int index, UsersRecord item) =>
      users.insert(index, item);
  void updateUsersAtIndex(int index, Function(UsersRecord) updateFn) =>
      users[index] = updateFn(users[index]);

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

  List<UsersRecord> filteredUsers = [];
  void addToFilteredUsers(UsersRecord item) => filteredUsers.add(item);
  void removeFromFilteredUsers(UsersRecord item) => filteredUsers.remove(item);
  void removeAtIndexFromFilteredUsers(int index) =>
      filteredUsers.removeAt(index);
  void insertAtIndexInFilteredUsers(int index, UsersRecord item) =>
      filteredUsers.insert(index, item);
  void updateFilteredUsersAtIndex(int index, Function(UsersRecord) updateFn) =>
      filteredUsers[index] = updateFn(filteredUsers[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Friends widget.
  List<UsersRecord>? friendsOutput;
  // Stores action output result for [Firestore Query - Query a collection] action in Friends widget.
  List<UsersRecord>? usersOutput;
  // State field(s) for search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();
  }
}
