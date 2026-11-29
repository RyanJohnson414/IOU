import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/request_card_widget.dart';
import '/components/section_header2_widget.dart';
import '/components/top_bar2_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'friend_requests_model.dart';
export 'friend_requests_model.dart';

class FriendRequestsWidget extends StatefulWidget {
  const FriendRequestsWidget({super.key});

  static String routeName = 'friendRequests';
  static String routePath = '/friendRequests';

  @override
  State<FriendRequestsWidget> createState() => _FriendRequestsWidgetState();
}

class _FriendRequestsWidgetState extends State<FriendRequestsWidget> {
  late FriendRequestsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FriendRequestsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if ((currentUserDocument?.friendRequests.toList() ?? []).length != 0) {
        _model.friendReqOutput = await queryUsersRecordOnce(
          queryBuilder: (usersRecord) => usersRecord.whereIn(
              'uid', (currentUserDocument?.friendRequests.toList() ?? [])),
        );
        _model.requests = _model.friendReqOutput!.toList().cast<UsersRecord>();
        _model.requestCount = _model.friendReqOutput!.length;
        safeSetState(() {});
      } else {
        return;
      }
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
                child: TopBar2Widget(
                  leadingIcon: Icon(
                    Icons.arrow_back_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                  leadingIconPresent: true,
                  trailingIcon: Icon(
                    Icons.search_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                  trailingIconPresent: true,
                  subtitle: '',
                  subtitlePresent: false,
                  title: 'Friend Requests',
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
                        Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Container(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                wrapWithModel(
                                  model: _model.sectionHeaderModel,
                                  updateCallback: () => safeSetState(() {}),
                                  child: SectionHeader2Widget(
                                    title:
                                        'Pending (${_model.requestCount.toString()})',
                                  ),
                                ),
                                Builder(
                                  builder: (context) {
                                    final reqs = _model.requests.toList();

                                    return ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.vertical,
                                      itemCount: reqs.length,
                                      itemBuilder: (context, reqsIndex) {
                                        final reqsItem = reqs[reqsIndex];
                                        return RequestCardWidget(
                                          key: Key(
                                              'Keykvx_${reqsIndex}_of_${reqs.length}'),
                                          handle: reqsItem.username,
                                          initials: '',
                                          name: reqsItem.fullName,
                                          time: dateTimeFormat(
                                              "relative", reqsItem.createdTime),
                                          uid: reqsItem.uid,
                                          userRef: reqsItem.reference,
                                          imageUrl: reqsItem.photoUrl,
                                          onReqChange: () async {
                                            _model.removeFromRequests(reqsItem);
                                            _model.requestCount =
                                                _model.requestCount + -1;
                                            safeSetState(() {});
                                          },
                                        );
                                      },
                                    );
                                  },
                                ),
                              ].divide(SizedBox(height: 24.0)),
                            ),
                          ),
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
