import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/notification_tile_widget.dart';
import '/components/section_header4_widget.dart';
import '/components/top_bar4_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'notifications_model.dart';
export 'notifications_model.dart';

class NotificationsWidget extends StatefulWidget {
  const NotificationsWidget({super.key});

  static String routeName = 'Notifications';
  static String routePath = '/notifications';

  @override
  State<NotificationsWidget> createState() => _NotificationsWidgetState();
}

class _NotificationsWidgetState extends State<NotificationsWidget> {
  late NotificationsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NotificationsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.notifyQuery = await queryNotificationsRecordOnce(
        queryBuilder: (notificationsRecord) => notificationsRecord.where(
          'notifier',
          isEqualTo: currentUserReference,
        ),
      );
      _model.notifications =
          _model.notifyQuery!.toList().cast<NotificationsRecord>();
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            print('FAB pressed ...');
          },
          backgroundColor: FlutterFlowTheme.of(context).primary,
          icon: Icon(
            Icons.add,
            color: FlutterFlowTheme.of(context).onPrimary,
            size: 24.0,
          ),
          elevation: 0.0,
          label: Text(
            'Send IOU',
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  font: GoogleFonts.jetBrainsMono(
                    fontWeight:
                        FlutterFlowTheme.of(context).labelLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelLarge.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).onPrimary,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).labelLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelLarge.fontStyle,
                  lineHeight: 1.2,
                ),
          ),
        ),
        body: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 35.0, 0.0, 0.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              wrapWithModel(
                model: _model.topBarModel,
                updateCallback: () => safeSetState(() {}),
                child: TopBar4Widget(
                  leadingIcon: Icon(
                    Icons.arrow_back_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                  leadingIconPresent: true,
                  trailingIcon: Icon(
                    Icons.done_all_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                  trailingIconPresent: true,
                  subtitle: '',
                  subtitlePresent: false,
                  title: 'Notifications',
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  shape: BoxShape.rectangle,
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  child: SingleChildScrollView(
                    primary: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        wrapWithModel(
                          model: _model.sectionHeaderModel1,
                          updateCallback: () => safeSetState(() {}),
                          child: SectionHeader4Widget(
                            title: 'Today',
                          ),
                        ),
                        Builder(
                          builder: (context) {
                            final todayNotifications = _model.notifications
                                .where((e) =>
                                    (dateTimeFormat("yMd", e.date) ==
                                        dateTimeFormat(
                                            "yMd", getCurrentTimestamp)) &&
                                    (e.read == false))
                                .toList();

                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: todayNotifications.length,
                              itemBuilder: (context, todayNotificationsIndex) {
                                final todayNotificationsItem =
                                    todayNotifications[todayNotificationsIndex];
                                return NotificationTileWidget(
                                  key: Key(
                                      'Keyqin_${todayNotificationsIndex}_of_${todayNotifications.length}'),
                                  body: todayNotificationsItem.description,
                                  icon: Icon(
                                    Icons.payments_rounded,
                                    color: FlutterFlowTheme.of(context).success,
                                    size: 20.0,
                                  ),
                                  time: dateTimeFormat(
                                      "relative", todayNotificationsItem.date),
                                  title: todayNotificationsItem.title,
                                  tone: FlutterFlowTheme.of(context).success,
                                  isRead: false,
                                  notificationRef:
                                      todayNotificationsItem.reference,
                                  dismissNotify: () async {
                                    _model.removeFromNotifications(
                                        todayNotificationsItem);
                                    safeSetState(() {});
                                    safeSetState(() {});
                                  },
                                );
                              },
                            );
                          },
                        ),
                        wrapWithModel(
                          model: _model.sectionHeaderModel2,
                          updateCallback: () => safeSetState(() {}),
                          child: SectionHeader4Widget(
                            title: 'Past',
                          ),
                        ),
                        Builder(
                          builder: (context) {
                            final pastNotify = _model.notifications
                                .where((e) =>
                                    dateTimeFormat("yMd", e.date) !=
                                    dateTimeFormat("yMd", getCurrentTimestamp))
                                .toList();

                            return ListView.builder(
                              padding: EdgeInsets.zero,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: pastNotify.length,
                              itemBuilder: (context, pastNotifyIndex) {
                                final pastNotifyItem =
                                    pastNotify[pastNotifyIndex];
                                return NotificationTileWidget(
                                  key: Key(
                                      'Keynk0_${pastNotifyIndex}_of_${pastNotify.length}'),
                                  body: pastNotifyItem.description,
                                  icon: Icon(
                                    Icons.alarm_rounded,
                                    color: FlutterFlowTheme.of(context).success,
                                    size: 20.0,
                                  ),
                                  time: dateTimeFormat(
                                      "relative", pastNotifyItem.date),
                                  title: pastNotifyItem.title,
                                  tone: FlutterFlowTheme.of(context).warning,
                                  isRead: false,
                                  notificationRef: pastNotifyItem.reference,
                                  dismissNotify: () async {
                                    _model.removeFromNotifications(
                                        pastNotifyItem);
                                    safeSetState(() {});
                                    safeSetState(() {});
                                  },
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: Container(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
