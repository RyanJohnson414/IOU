import '/components/button/button_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'friend_row_model.dart';
export 'friend_row_model.dart';

class FriendRowWidget extends StatefulWidget {
  const FriendRowWidget({
    super.key,
    String? handle,
    String? name,
    String? balance,
    Color? balanceColor,
    String? mutuals,
    bool? isFriend,
    this.imageUrl,
  })  : this.handle = handle ?? '@arivera',
        this.name = name ?? 'Alex Rivera',
        this.balance = balance ?? 'Owes you \$24.50',
        this.balanceColor = balanceColor ?? const Color(0x00000000),
        this.mutuals = mutuals ?? 'Mutuals',
        this.isFriend = isFriend ?? false;

  final String handle;
  final String name;
  final String balance;
  final Color balanceColor;
  final String mutuals;
  final bool isFriend;
  final String? imageUrl;

  @override
  State<FriendRowWidget> createState() => _FriendRowWidgetState();
}

class _FriendRowWidgetState extends State<FriendRowWidget> {
  late FriendRowModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FriendRowModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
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
                  valueOrDefault<String>(widget.imageUrl, ''),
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
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primaryText,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.bold,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleSmall.fontStyle,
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
                          fontWeight:
                              FlutterFlowTheme.of(context).bodySmall.fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodySmall.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).secondaryText,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodySmall.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodySmall.fontStyle,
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
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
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
                    Text(
                      valueOrDefault<String>(
                        widget.balance,
                        'Owes you \$24.50',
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
                            color: valueOrDefault<Color>(
                              widget.balanceColor,
                              FlutterFlowTheme.of(context).success,
                            ),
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
                ],
              ),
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
                wrapWithModel(
                  model: _model.buttonModel,
                  updateCallback: () => safeSetState(() {}),
                  child: ButtonWidget(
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
            ].divide(SizedBox(width: 8.0)),
          ),
        ].divide(SizedBox(width: 16.0)),
      ),
    );
  }
}
