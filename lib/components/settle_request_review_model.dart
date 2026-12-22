import '/backend/backend.dart';
import '/components/button7_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'settle_request_review_widget.dart' show SettleRequestReviewWidget;
import 'package:flutter/material.dart';

class SettleRequestReviewModel
    extends FlutterFlowModel<SettleRequestReviewWidget> {
  ///  Local state fields for this component.

  IOUsRecord? slip;

  UsersRecord? sender;

  bool? loaded = false;

  List<IOUsRecord> settleOfferSlips = [];
  void addToSettleOfferSlips(IOUsRecord item) => settleOfferSlips.add(item);
  void removeFromSettleOfferSlips(IOUsRecord item) =>
      settleOfferSlips.remove(item);
  void removeAtIndexFromSettleOfferSlips(int index) =>
      settleOfferSlips.removeAt(index);
  void insertAtIndexInSettleOfferSlips(int index, IOUsRecord item) =>
      settleOfferSlips.insert(index, item);
  void updateSettleOfferSlipsAtIndex(
          int index, Function(IOUsRecord) updateFn) =>
      settleOfferSlips[index] = updateFn(settleOfferSlips[index]);

  bool slipsLoaded = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - getSlipsFromRefs] action in settleRequestReview widget.
  List<IOUsRecord>? settleOffers;
  // Model for Button.
  late Button7Model buttonModel1;
  // Model for Button.
  late Button7Model buttonModel2;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => Button7Model());
    buttonModel2 = createModel(context, () => Button7Model());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
