import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/button/button_widget.dart';
import '/components/settle_request_review_widget.dart';
import '/components/settle_up_popup_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'iou_item_ae8c4964_model.dart';
export 'iou_item_ae8c4964_model.dart';

class IouItemAe8c4964Widget extends StatefulWidget {
  const IouItemAe8c4964Widget({
    super.key,
    String? date,
    String? title,
    String? value,
    bool? isMonetary,
    bool? canSettle,
    required this.recipient,
    this.slip,
    String? status,
    required this.slipDoc,
    required this.fullName,
  })  : this.date = date ?? 'Oct 24, 2023',
        this.title = title ?? 'Dinner at Kin Khao',
        this.value = value ?? '\$45.00',
        this.isMonetary = isMonetary ?? true,
        this.canSettle = canSettle ?? false,
        this.status = status ?? 'pending';

  final String date;
  final String title;
  final String value;
  final bool isMonetary;
  final bool canSettle;
  final DocumentReference? recipient;
  final DocumentReference? slip;
  final String status;
  final IOUsRecord? slipDoc;
  final String? fullName;

  @override
  State<IouItemAe8c4964Widget> createState() => _IouItemAe8c4964WidgetState();
}

class _IouItemAe8c4964WidgetState extends State<IouItemAe8c4964Widget> {
  late IouItemAe8c4964Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => IouItemAe8c4964Model());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.slipPull = await IOUsRecord.getDocumentOnce(widget.slip!);
      _model.slipDoc = _model.slipPull;
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(4.0),
        shape: BoxShape.rectangle,
        border: Border.all(
          color: FlutterFlowTheme.of(context).alternate,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Container(
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 40.0,
                height: 40.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.circular(4.0),
                  shape: BoxShape.rectangle,
                ),
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Icon(
                  Icons.payments_rounded,
                  color: FlutterFlowTheme.of(context).primary,
                  size: 20.0,
                ),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        widget.title,
                        'Dinner at Kin Khao',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).primaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                            lineHeight: 1.5,
                          ),
                    ),
                    Text(
                      valueOrDefault<String>(
                        widget.date,
                        'Oct 24, 2023',
                      ),
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                            font: GoogleFonts.jetBrainsMono(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontStyle,
                            lineHeight: 1.2,
                          ),
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    valueOrDefault<String>(
                      widget.value,
                      '\$45.00',
                    ),
                    style: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.jetBrainsMono(
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.bold,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                          lineHeight: 1.4,
                        ),
                  ),
                  if (widget.status != 'settled')
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        if (widget.status == 'pending_settle') {
                          await showModalBottomSheet(
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            enableDrag: false,
                            context: context,
                            builder: (context) {
                              return Padding(
                                padding: MediaQuery.viewInsetsOf(context),
                                child: SettleUpPopupWidget(
                                  recipient: widget.recipient,
                                  slip: widget.slip!,
                                ),
                              );
                            },
                          ).then((value) => safeSetState(() {}));
                        } else {
                          if (widget.status == 'settled') {
                            return;
                          }

                          if ((widget.status == 'pending_settle_offer') &&
                              (_model.slipDoc?.settleOfferSender !=
                                  currentUserReference)) {
                            await showModalBottomSheet(
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              context: context,
                              builder: (context) {
                                return Padding(
                                  padding: MediaQuery.viewInsetsOf(context),
                                  child: SettleRequestReviewWidget(
                                    slip: widget.slipDoc!,
                                    senderName: widget.fullName!,
                                  ),
                                );
                              },
                            ).then((value) => safeSetState(() {}));

                            return;
                          } else {
                            return;
                          }
                        }
                      },
                      child: wrapWithModel(
                        model: _model.buttonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: ButtonWidget(
                          iconPresent: false,
                          iconEndPresent: false,
                          content: widget.status == 'pending_settle_offer'
                              ? 'View Settle Offer'
                              : 'Settle',
                          variant: 'outline',
                          size: 'small',
                          fullWidth: false,
                          loading: false,
                          disabled: false,
                        ),
                      ),
                    ),
                  Container(
                    child: custom_widgets.IouReminderButton(
                      slip: widget.slip,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: valueOrDefault<Color>(
                        () {
                          if (widget.status == 'settled') {
                            return FlutterFlowTheme.of(context).success10;
                          } else if (widget.status == 'pending_settle_offer') {
                            return FlutterFlowTheme.of(context).info10;
                          } else {
                            return FlutterFlowTheme.of(context).warning10;
                          }
                        }(),
                        FlutterFlowTheme.of(context).warning10,
                      ),
                      borderRadius: BorderRadius.circular(2.0),
                      shape: BoxShape.rectangle,
                    ),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(8.0, 4.0, 8.0, 4.0),
                      child: Container(
                        decoration: BoxDecoration(),
                        child: Text(
                          () {
                            if (widget.status == 'pending') {
                              return 'Pending';
                            } else if (widget.status ==
                                'pending_settle_offer') {
                              return 'Pending Settle Offer';
                            } else if (widget.status == 'settled') {
                              return 'Settled';
                            } else {
                              return 'pending';
                            }
                          }(),
                          style: FlutterFlowTheme.of(context)
                              .labelSmall
                              .override(
                                font: GoogleFonts.jetBrainsMono(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .fontStyle,
                                ),
                                color: valueOrDefault<Color>(
                                  () {
                                    if (widget.status == 'settled') {
                                      return FlutterFlowTheme.of(context)
                                          .success;
                                    } else if (widget.status ==
                                        'pending_settle_offer') {
                                      return FlutterFlowTheme.of(context).info;
                                    } else {
                                      return FlutterFlowTheme.of(context)
                                          .warning;
                                    }
                                  }(),
                                  FlutterFlowTheme.of(context).warning,
                                ),
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelSmall
                                    .fontStyle,
                                lineHeight: 1.2,
                              ),
                        ),
                      ),
                    ),
                  ),
                ].divide(SizedBox(height: 4.0)),
              ),
            ].divide(SizedBox(width: 16.0)),
          ),
        ),
      ),
    );
  }
}
