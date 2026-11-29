import '/components/tab_item2_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'tab_group2_model.dart';
export 'tab_group2_model.dart';

class TabGroup2Widget extends StatefulWidget {
  const TabGroup2Widget({
    super.key,
    String? label2,
    bool? label2Present,
    String? label1,
    required this.onChange,
  })  : this.label2 = label2 ?? 'Non-Monetary',
        this.label2Present = label2Present ?? true,
        this.label1 = label1 ?? 'Monetary';

  final String label2;
  final bool label2Present;
  final String label1;
  final Future Function(String slipType)? onChange;

  @override
  State<TabGroup2Widget> createState() => _TabGroup2WidgetState();
}

class _TabGroup2WidgetState extends State<TabGroup2Widget> {
  late TabGroup2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TabGroup2Model());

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
        borderRadius: BorderRadius.circular(4.0),
        shape: BoxShape.rectangle,
        border: Border.all(
          color: FlutterFlowTheme.of(context).alternate,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(4.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 1,
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  _model.selectedType = 'monetary';
                  safeSetState(() {});
                  await widget.onChange?.call(
                    _model.selectedType,
                  );
                },
                child: wrapWithModel(
                  model: _model.tabItemModel1,
                  updateCallback: () => safeSetState(() {}),
                  child: TabItem2Widget(
                    label: valueOrDefault<String>(
                      widget.label1,
                      'Monetary',
                    ),
                    selected: _model.selectedType == 'monetary',
                  ),
                ),
              ),
            ),
            if (valueOrDefault<bool>(
              widget.label2Present,
              true,
            ))
              Expanded(
                flex: 1,
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    _model.selectedType = 'non-monetary';
                    safeSetState(() {});
                    await widget.onChange?.call(
                      _model.selectedType,
                    );
                  },
                  child: wrapWithModel(
                    model: _model.tabItemModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: TabItem2Widget(
                      label: valueOrDefault<String>(
                        widget.label2,
                        'Non-Monetary',
                      ),
                      selected: _model.selectedType == 'non-monetary',
                    ),
                  ),
                ),
              ),
          ].divide(SizedBox(width: 0.0)),
        ),
      ),
    );
  }
}
