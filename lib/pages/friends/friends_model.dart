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

  String selectedButton = 'All';

  List<DocumentReference> owesYou = [];
  void addToOwesYou(DocumentReference item) => owesYou.add(item);
  void removeFromOwesYou(DocumentReference item) => owesYou.remove(item);
  void removeAtIndexFromOwesYou(int index) => owesYou.removeAt(index);
  void insertAtIndexInOwesYou(int index, DocumentReference item) =>
      owesYou.insert(index, item);
  void updateOwesYouAtIndex(int index, Function(DocumentReference) updateFn) =>
      owesYou[index] = updateFn(owesYou[index]);

  List<DocumentReference> youOwe = [];
  void addToYouOwe(DocumentReference item) => youOwe.add(item);
  void removeFromYouOwe(DocumentReference item) => youOwe.remove(item);
  void removeAtIndexFromYouOwe(int index) => youOwe.removeAt(index);
  void insertAtIndexInYouOwe(int index, DocumentReference item) =>
      youOwe.insert(index, item);
  void updateYouOweAtIndex(int index, Function(DocumentReference) updateFn) =>
      youOwe[index] = updateFn(youOwe[index]);

  List<DocumentReference> settled = [];
  void addToSettled(DocumentReference item) => settled.add(item);
  void removeFromSettled(DocumentReference item) => settled.remove(item);
  void removeAtIndexFromSettled(int index) => settled.removeAt(index);
  void insertAtIndexInSettled(int index, DocumentReference item) =>
      settled.insert(index, item);
  void updateSettledAtIndex(int index, Function(DocumentReference) updateFn) =>
      settled[index] = updateFn(settled[index]);

  List<UsersRecord> owesYouFriends = [];
  void addToOwesYouFriends(UsersRecord item) => owesYouFriends.add(item);
  void removeFromOwesYouFriends(UsersRecord item) =>
      owesYouFriends.remove(item);
  void removeAtIndexFromOwesYouFriends(int index) =>
      owesYouFriends.removeAt(index);
  void insertAtIndexInOwesYouFriends(int index, UsersRecord item) =>
      owesYouFriends.insert(index, item);
  void updateOwesYouFriendsAtIndex(int index, Function(UsersRecord) updateFn) =>
      owesYouFriends[index] = updateFn(owesYouFriends[index]);

  List<UsersRecord> youOweFriends = [];
  void addToYouOweFriends(UsersRecord item) => youOweFriends.add(item);
  void removeFromYouOweFriends(UsersRecord item) => youOweFriends.remove(item);
  void removeAtIndexFromYouOweFriends(int index) =>
      youOweFriends.removeAt(index);
  void insertAtIndexInYouOweFriends(int index, UsersRecord item) =>
      youOweFriends.insert(index, item);
  void updateYouOweFriendsAtIndex(int index, Function(UsersRecord) updateFn) =>
      youOweFriends[index] = updateFn(youOweFriends[index]);

  List<UsersRecord> settledFriends = [];
  void addToSettledFriends(UsersRecord item) => settledFriends.add(item);
  void removeFromSettledFriends(UsersRecord item) =>
      settledFriends.remove(item);
  void removeAtIndexFromSettledFriends(int index) =>
      settledFriends.removeAt(index);
  void insertAtIndexInSettledFriends(int index, UsersRecord item) =>
      settledFriends.insert(index, item);
  void updateSettledFriendsAtIndex(int index, Function(UsersRecord) updateFn) =>
      settledFriends[index] = updateFn(settledFriends[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Friends widget.
  List<UsersRecord>? friendsOutput;
  // Stores action output result for [Firestore Query - Query a collection] action in Friends widget.
  List<IOUsRecord>? slipsInvolved;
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
