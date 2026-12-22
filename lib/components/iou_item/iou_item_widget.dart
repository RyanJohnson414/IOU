import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'iou_item_model.dart';
export 'iou_item_model.dart';

class IouItemWidget extends StatefulWidget {
  const IouItemWidget({
    super.key,
    String? date,
    String? name,
    String? title,
    String? value,
    String? status,
    String? imageUrl,
    this.offerSender,
  })  : this.date = date ?? 'Yesterday',
        this.name = name ?? 'Alex Rivera',
        this.title = title ?? 'Dinner at Tacos',
        this.value = value ?? '\$24.50',
        this.status = status ?? 'pending',
        this.imageUrl = imageUrl ??
            'https://firebasestorage.googleapis.com/v0/b/iou-app-91edc.firebasestorage.app/o/base_url.png?alt=media&token=60ebdba4-83e4-4caf-8716-d0662b922449';

  final String date;
  final String name;
  final String title;
  final String value;
  final String status;
  final String imageUrl;
  final DocumentReference? offerSender;

  @override
  State<IouItemWidget> createState() => _IouItemWidgetState();
}

class _IouItemWidgetState extends State<IouItemWidget> {
  late IouItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => IouItemModel());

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
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: Image.network(
                      widget.imageUrl,
                    ).image,
                  ),
                  borderRadius: BorderRadius.circular(4.0),
                  shape: BoxShape.rectangle,
                ),
                alignment: AlignmentDirectional(0.0, 0.0),
              ),
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          valueOrDefault<String>(
                            widget.name,
                            'Alex Rivera',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .labelLarge
                              .override(
                                font: GoogleFonts.jetBrainsMono(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelLarge
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).primaryText,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontStyle,
                                lineHeight: 1.2,
                              ),
                        ),
                        Text(
                          valueOrDefault<String>(
                            widget.value,
                            '\$24.50',
                          ),
                          style:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.jetBrainsMono(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                        ),
                      ],
                    ),
                    Text(
                      valueOrDefault<String>(
                        widget.title,
                        'Dinner at Tacos',
                      ),
                      maxLines: 1,
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontStyle,
                            lineHeight: 1.5,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(
                          flex: 1,
                          child: Text(
                            valueOrDefault<String>(
                              widget.date,
                              'Yesterday',
                            ),
                            maxLines: 1,
                            style: FlutterFlowTheme.of(context)
                                .labelSmall
                                .override(
                                  font: GoogleFonts.jetBrainsMono(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).accent3,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .fontStyle,
                                  lineHeight: 1.2,
                                ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (valueOrDefault<bool>(
                          valueOrDefault<String>(
                                    widget.status,
                                    'pending',
                                  ) ==
                                  'empty'
                              ? false
                              : true,
                          true,
                        ))
                          Container(
                            decoration: BoxDecoration(
                              color: valueOrDefault<Color>(
                                () {
                                  if (valueOrDefault<String>(
                                        widget.status,
                                        'pending',
                                      ) ==
                                      'settled') {
                                    return FlutterFlowTheme.of(context)
                                        .success10;
                                  } else if ((widget.status ==
                                          'pending_settle_offer') &&
                                      (widget.offerSender ==
                                          currentUserReference)) {
                                    return FlutterFlowTheme.of(context).info10;
                                  } else if ((widget.status ==
                                          'pending_settle_offer') &&
                                      (widget.offerSender !=
                                          currentUserReference)) {
                                    return FlutterFlowTheme.of(context).accent1;
                                  } else {
                                    return FlutterFlowTheme.of(context)
                                        .warning10;
                                  }
                                }(),
                                FlutterFlowTheme.of(context).warning10,
                              ),
                              borderRadius: BorderRadius.circular(2.0),
                              shape: BoxShape.rectangle,
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  8.0, 4.0, 8.0, 4.0),
                              child: Container(
                                child: Text(
                                  () {
                                    if (widget.status == 'pending_settle') {
                                      return 'Pending';
                                    } else if ((widget.status ==
                                            'pending_settle_offer') &&
                                        (widget.offerSender ==
                                            currentUserReference)) {
                                      return 'Pending Response to Settle Offer';
                                    } else if (widget.status == 'settled') {
                                      return 'Settled';
                                    } else if ((widget.status ==
                                            'pending_settle_offer') &&
                                        (widget.offerSender !=
                                            currentUserReference)) {
                                      return 'View Settle Offer';
                                    } else {
                                      return 'pending';
                                    }
                                  }(),
                                  style: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .override(
                                        font: GoogleFonts.jetBrainsMono(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                        color: valueOrDefault<Color>(
                                          () {
                                            if (valueOrDefault<String>(
                                                  widget.status,
                                                  'pending',
                                                ) ==
                                                'settled') {
                                              return FlutterFlowTheme.of(
                                                      context)
                                                  .success;
                                            } else if ((widget.status ==
                                                    'pending_settle_offer') &&
                                                (widget.offerSender ==
                                                    currentUserReference)) {
                                              return FlutterFlowTheme.of(
                                                      context)
                                                  .info;
                                            } else if ((widget.status ==
                                                    'pending_settle_offer') &&
                                                (widget.offerSender !=
                                                    currentUserReference)) {
                                              return FlutterFlowTheme.of(
                                                      context)
                                                  .primary;
                                            } else {
                                              return FlutterFlowTheme.of(
                                                      context)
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
                      ],
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
              ),
            ].divide(SizedBox(width: 16.0)),
          ),
        ),
      ),
    );
  }
}
