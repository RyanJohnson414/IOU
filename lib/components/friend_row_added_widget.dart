import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/components/button2_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_styled_border.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'friend_row_added_model.dart';
export 'friend_row_added_model.dart';

class FriendRowAddedWidget extends StatefulWidget {
  const FriendRowAddedWidget({
    super.key,
    String? handle,
    String? name,
    this.balance,
    Color? balanceColor,
    this.initials,
    String? mutuals,
    bool? isFriend,
    String? imageUrl,
    required this.userRef,
    required this.uid,
  })  : this.handle = handle ?? '@arivera',
        this.name = name ?? 'Alex Rivera',
        this.balanceColor = balanceColor ?? const Color(0x00000000),
        this.mutuals = mutuals ?? 'Mutuals',
        this.isFriend = isFriend ?? false,
        this.imageUrl = imageUrl ??
            'https://firebasestorage.googleapis.com/v0/b/iou-app-91edc.firebasestorage.app/o/base_url.png?alt=media&token=60ebdba4-83e4-4caf-8716-d0662b922449';

  final String handle;
  final String name;
  final String? balance;
  final Color balanceColor;
  final String? initials;
  final String mutuals;
  final bool isFriend;
  final String imageUrl;
  final DocumentReference? userRef;
  final String? uid;

  @override
  State<FriendRowAddedWidget> createState() => _FriendRowAddedWidgetState();
}

class _FriendRowAddedWidgetState extends State<FriendRowAddedWidget> {
  late FriendRowAddedModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FriendRowAddedModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        context.pushNamed(
          FriendDetailsWidget.routeName,
          queryParameters: {
            'friend': serializeParam(
              widget.userRef,
              ParamType.DocumentReference,
            ),
          }.withoutNulls,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10.0),
            topRight: Radius.circular(10.0),
          ),
          shape: BoxShape.rectangle,
          border: FlutterFlowStyledBorder(
            side: BorderSide(
              width: 0.5,
            ),
            style: FlutterFlowDashStyle.solid,
            showTop: false,
            showRight: false,
            showLeft: false,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(6.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 44.0,
                height: 44.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).surfaceVariant,
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: Image.network(
                      widget.imageUrl,
                    ).image,
                  ),
                  shape: BoxShape.circle,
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
                    Text(
                      valueOrDefault<String>(
                        widget.name,
                        'Alex Rivera',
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
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                            lineHeight: 1.4,
                          ),
                    ),
                    Text(
                      valueOrDefault<String>(
                        widget.handle,
                        '@arivera',
                      ),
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
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (valueOrDefault<bool>(
                    valueOrDefault<bool>(
                      widget.isFriend,
                      false,
                    )
                        ? true
                        : false,
                    false,
                  ))
                    FlutterFlowIconButton(
                      borderRadius: 8.0,
                      buttonSize: 40.0,
                      fillColor: Colors.transparent,
                      icon: Icon(
                        Icons.send_rounded,
                        color: FlutterFlowTheme.of(context).secondaryText,
                        size: 20.0,
                      ),
                      onPressed: () {
                        print('IconButton pressed ...');
                      },
                    ),
                  if (valueOrDefault<bool>(
                    valueOrDefault<bool>(
                      widget.isFriend,
                      false,
                    )
                        ? false
                        : true,
                    true,
                  ))
                    InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        try {
                          final result = await FirebaseFunctions.instance
                              .httpsCallable('sendFriendRequest')
                              .call({
                            "targetUid": widget.uid!,
                          });
                          _model.friendRequest =
                              SendFriendRequestCloudFunctionCallResponse(
                            data: result.data,
                            succeeded: true,
                            resultAsString: result.data.toString(),
                            jsonBody: result.data,
                          );
                        } on FirebaseFunctionsException catch (error) {
                          _model.friendRequest =
                              SendFriendRequestCloudFunctionCallResponse(
                            errorCode: error.code,
                            succeeded: false,
                          );
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              _model.friendRequest!.resultAsString!,
                              style: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.jetBrainsMono(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                            ),
                            duration: Duration(milliseconds: 4000),
                            backgroundColor:
                                FlutterFlowTheme.of(context).secondary,
                          ),
                        );

                        safeSetState(() {});
                      },
                      child: wrapWithModel(
                        model: _model.buttonModel,
                        updateCallback: () => safeSetState(() {}),
                        child: Button2Widget(
                          iconPresent: false,
                          iconEndPresent: false,
                          content: valueOrDefault<String>(
                            valueOrDefault<bool>(
                              widget.isFriend,
                              false,
                            )
                                ? 'Message'
                                : 'Add',
                            'Add',
                          ),
                          variant: 'primary',
                          size: 'small',
                          fullWidth: false,
                          loading: false,
                          disabled: false,
                        ),
                      ),
                    ),
                ].divide(SizedBox(width: 8.0)),
              ),
            ].divide(SizedBox(width: 16.0)),
          ),
        ),
      ),
    );
  }
}
