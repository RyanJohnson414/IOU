import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/button6_widget.dart';
import '/components/form_label3_widget.dart';
import '/components/section_header3_widget.dart';
import '/components/slip_suggestion_widget.dart';
import '/components/text_field5_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'settle_up_popup_model.dart';
export 'settle_up_popup_model.dart';

class SettleUpPopupWidget extends StatefulWidget {
  const SettleUpPopupWidget({
    super.key,
    this.recipient,
    required this.slip,
  });

  final DocumentReference? recipient;
  final DocumentReference? slip;

  @override
  State<SettleUpPopupWidget> createState() => _SettleUpPopupWidgetState();
}

class _SettleUpPopupWidgetState extends State<SettleUpPopupWidget> {
  late SettleUpPopupModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SettleUpPopupModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.0),
            topRight: Radius.circular(24.0),
          ),
          shape: BoxShape.rectangle,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 1.0,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).alternate,
                shape: BoxShape.rectangle,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(24.0),
              child: Container(
                child: SingleChildScrollView(
                  primary: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Settle Up',
                            style: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontStyle,
                                  ),
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                  lineHeight: 1.3,
                                ),
                          ),
                          FlutterFlowIconButton(
                            borderRadius: 8.0,
                            buttonSize: 40.0,
                            fillColor: Colors.transparent,
                            icon: Icon(
                              Icons.close_rounded,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 24.0,
                            ),
                            onPressed: () async {
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          wrapWithModel(
                            model: _model.formLabelModel,
                            updateCallback: () => safeSetState(() {}),
                            child: FormLabel3Widget(
                              label: 'How did you settle?',
                            ),
                          ),
                          wrapWithModel(
                            model: _model.textFieldModel,
                            updateCallback: () => safeSetState(() {}),
                            child: TextField5Widget(
                              label: '',
                              labelPresent: false,
                              helper: '',
                              helperPresent: false,
                              leadingIconPresent: false,
                              trailingIconPresent: false,
                              hint: 'e.g. Paid via Venmo, Cash, etc.',
                              value: '',
                              onChange: '',
                              onSubmit: '',
                              variant: 'filled',
                              error: false,
                            ),
                          ),
                        ].divide(SizedBox(height: 8.0)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          wrapWithModel(
                            model: _model.sectionHeaderModel,
                            updateCallback: () => safeSetState(() {}),
                            child: SectionHeader3Widget(
                              title: 'Offset with existing debt',
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              StreamBuilder<List<IOUsRecord>>(
                                stream: queryIOUsRecord(
                                  queryBuilder: (iOUsRecord) => iOUsRecord
                                      .where(
                                        'owner',
                                        isEqualTo: currentUserReference,
                                      )
                                      .where(
                                        'recipient',
                                        isEqualTo: widget.recipient,
                                      ),
                                ),
                                builder: (context, snapshot) {
                                  // Customize what your widget looks like when it's loading.
                                  if (!snapshot.hasData) {
                                    return Center(
                                      child: SizedBox(
                                        width: 50.0,
                                        height: 50.0,
                                        child: CircularProgressIndicator(
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                  List<IOUsRecord> listViewIOUsRecordList =
                                      snapshot.data!;

                                  return ListView.builder(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    itemCount: listViewIOUsRecordList.length,
                                    itemBuilder: (context, listViewIndex) {
                                      final listViewIOUsRecord =
                                          listViewIOUsRecordList[listViewIndex];
                                      return SlipSuggestionWidget(
                                        key: Key(
                                            'Key2l0_${listViewIndex}_of_${listViewIOUsRecordList.length}'),
                                        title: listViewIOUsRecord.title,
                                        date: dateTimeFormat("MMMEd",
                                            listViewIOUsRecord.dateCreated),
                                        monetaryValue: listViewIOUsRecord
                                            .monetaryValue
                                            .toString(),
                                        addSlip: () async {
                                          _model.addToSelectedSlips(
                                              listViewIOUsRecord.reference);
                                          safeSetState(() {});
                                        },
                                        removeSlip: () async {
                                          _model.removeFromSelectedSlips(
                                              listViewIOUsRecord.reference);
                                          safeSetState(() {});
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                            ].divide(SizedBox(height: 8.0)),
                          ),
                        ].divide(SizedBox(height: 16.0)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              await widget.slip!.update({
                                ...createIOUsRecordData(
                                  status: 'pending_settle_offer',
                                  settleOfferText: _model
                                      .textFieldModel.inputTextController.text,
                                  settleOfferSender: currentUserReference,
                                ),
                                ...mapToFirestore(
                                  {
                                    'settleOfferSlips': _model.selectedSlips,
                                  },
                                ),
                              });
                              for (int loop1Index = 0;
                                  loop1Index >= 0;
                                  loop1Index++) {
                                final loop$1Items = _model.selectedSlips;
                                if (loop1Index >= loop$1Items.length) break;
                                final currentLoop1Item =
                                    loop$1Items[loop1Index];

                                await currentLoop1Item.update({
                                  ...createIOUsRecordData(
                                    status: 'pending_settle_offer',
                                    settleOfferText: _model.textFieldModel
                                        .inputTextController.text,
                                    settleOfferSender: currentUserReference,
                                  ),
                                  ...mapToFirestore(
                                    {
                                      'settleOfferSlips': _model.selectedSlips,
                                    },
                                  ),
                                });
                              }
                              context.safePop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Sent Settle Offer...',
                                    style: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.jetBrainsMono(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).secondary,
                                ),
                              );
                            },
                            child: wrapWithModel(
                              model: _model.buttonModel1,
                              updateCallback: () => safeSetState(() {}),
                              child: Button6Widget(
                                iconPresent: false,
                                iconEndPresent: false,
                                content: 'Send Settle Up Offer',
                                variant: 'primary',
                                size: 'medium',
                                fullWidth: true,
                                loading: false,
                                disabled: false,
                              ),
                            ),
                          ),
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              Navigator.pop(context);
                            },
                            child: wrapWithModel(
                              model: _model.buttonModel2,
                              updateCallback: () => safeSetState(() {}),
                              child: Button6Widget(
                                iconPresent: false,
                                iconEndPresent: false,
                                content: 'Cancel',
                                variant: 'ghost',
                                size: 'medium',
                                fullWidth: true,
                                loading: false,
                                disabled: false,
                              ),
                            ),
                          ),
                        ].divide(SizedBox(height: 8.0)),
                      ),
                      Container(
                        height: 20.0,
                      ),
                    ].divide(SizedBox(height: 24.0)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
