import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/button5_widget.dart';
import '/components/date_picker_widget.dart';
import '/components/form_label2_widget.dart';
import '/components/friend_row_send/friend_row_send_widget.dart';
import '/components/tab_group2_widget.dart';
import '/components/text_field3_widget.dart';
import '/components/top_bar3_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'send_i_o_u_model.dart';
export 'send_i_o_u_model.dart';

class SendIOUWidget extends StatefulWidget {
  const SendIOUWidget({super.key});

  static String routeName = 'SendIOU';
  static String routePath = '/sendIOU';

  @override
  State<SendIOUWidget> createState() => _SendIOUWidgetState();
}

class _SendIOUWidgetState extends State<SendIOUWidget> {
  late SendIOUModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SendIOUModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.friendQuery = await queryUsersRecordOnce(
        queryBuilder: (usersRecord) => usersRecord.where(
          'friends',
          arrayContains: currentUserReference,
        ),
      );
      _model.friends = _model.friendQuery!.toList().cast<UsersRecord>();
      safeSetState(() {});
    });

    _model.inputTextController ??= TextEditingController(text: '');
    _model.inputFocusNode ??= FocusNode();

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
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 30.0, 0.0, 0.0),
              child: wrapWithModel(
                model: _model.topBarModel,
                updateCallback: () => safeSetState(() {}),
                child: TopBar3Widget(
                  leadingIcon: Icon(
                    Icons.arrow_back_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                  leadingIconPresent: true,
                  trailingIcon: Icon(
                    Icons.help_outline_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 24.0,
                  ),
                  trailingIconPresent: true,
                  subtitle: '',
                  subtitlePresent: false,
                  title: 'Send IOU',
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Container(
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              decoration: BoxDecoration(),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Who is this for?',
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
                                  Container(
                                    height: 40.0,
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      shape: BoxShape.rectangle,
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .alternate,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(4.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.search_rounded,
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            size: 16.0,
                                          ),
                                          Expanded(
                                            flex: 1,
                                            child: TextFormField(
                                              controller:
                                                  _model.inputTextController,
                                              focusNode: _model.inputFocusNode,
                                              onChanged: (_) =>
                                                  EasyDebounce.debounce(
                                                '_model.inputTextController',
                                                Duration(milliseconds: 2000),
                                                () async {
                                                  _model.searchTerm = _model
                                                      .inputTextController.text;
                                                  _model.filteredFriends =
                                                      _model.filteredFriends
                                                          .toList()
                                                          .cast<UsersRecord>();
                                                  safeSetState(() {});
                                                },
                                              ),
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                isDense: true,
                                                hintText: 'Search friends...',
                                                hintStyle: FlutterFlowTheme.of(
                                                        context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .accent3,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                      lineHeight: 1.5,
                                                    ),
                                                enabledBorder: InputBorder.none,
                                                focusedBorder: InputBorder.none,
                                                errorBorder: InputBorder.none,
                                                focusedErrorBorder:
                                                    InputBorder.none,
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                        lineHeight: 1.5,
                                                      ),
                                              validator: _model
                                                  .inputTextControllerValidator
                                                  .asValidator(context),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 3.0)),
                                      ),
                                    ),
                                  ),
                                  if (_model.searchTerm != null &&
                                      _model.searchTerm != '')
                                    Builder(
                                      builder: (context) {
                                        final friend = _model.friends
                                            .toList()
                                            .take(5)
                                            .toList();

                                        return ListView.builder(
                                          padding: EdgeInsets.zero,
                                          shrinkWrap: true,
                                          scrollDirection: Axis.vertical,
                                          itemCount: friend.length,
                                          itemBuilder: (context, friendIndex) {
                                            final friendItem =
                                                friend[friendIndex];
                                            return InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                _model.selectedFriend =
                                                    friendItem;
                                                _model.searchTerm = '';
                                                safeSetState(() {});
                                                safeSetState(() {
                                                  _model.inputTextController
                                                      ?.text = '';
                                                });
                                              },
                                              child: FriendRowSendWidget(
                                                key: Key(
                                                    'Keyp51_${friendIndex}_of_${friend.length}'),
                                                handle:
                                                    '@${friendItem.username}',
                                                name: friendItem.fullName,
                                                isFriend: false,
                                                imageUrl: friendItem.photoUrl,
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      borderRadius: BorderRadius.circular(4.0),
                                      shape: BoxShape.rectangle,
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(16.0),
                                      child: Container(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 40.0,
                                              height: 40.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .tertiary,
                                                image: DecorationImage(
                                                  fit: BoxFit.cover,
                                                  image: Image.network(
                                                    valueOrDefault<String>(
                                                      _model.selectedFriend
                                                          ?.photoUrl,
                                                      'https://firebasestorage.googleapis.com/v0/b/iou-app-91edc.firebasestorage.app/o/base_url.png?alt=media&token=60ebdba4-83e4-4caf-8716-d0662b922449',
                                                    ),
                                                  ).image,
                                                ),
                                                shape: BoxShape.circle,
                                              ),
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    valueOrDefault<String>(
                                                      _model.selectedFriend
                                                          ?.fullName,
                                                      'Select a friend.',
                                                    ),
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .titleSmall
                                                        .override(
                                                          font: GoogleFonts
                                                              .jetBrainsMono(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                          lineHeight: 1.4,
                                                        ),
                                                  ),
                                                  Text(
                                                    '@${valueOrDefault<String>(
                                                      _model.selectedFriend
                                                          ?.username,
                                                      'example',
                                                    )}',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelSmall
                                                        .override(
                                                          font: GoogleFonts
                                                              .jetBrainsMono(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryText,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontStyle,
                                                          lineHeight: 1.2,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 16.0)),
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 8.0)),
                              ),
                            ),
                            if (_model.selectedFriend != null)
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 10.0),
                                    child: wrapWithModel(
                                      model: _model.slipNameModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child: TextField3Widget(
                                        label: 'Title',
                                        labelPresent: true,
                                        helper: '',
                                        helperPresent: false,
                                        leadingIcon: Icon(
                                          Icons.edit_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 24.0,
                                        ),
                                        leadingIconPresent: true,
                                        trailingIconPresent: false,
                                        hint: 'e.g., Friday Night Dinner',
                                        value: '',
                                        onChange: '',
                                        onSubmit: '',
                                        variant: 'outlined',
                                        error: false,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      wrapWithModel(
                                        model: _model.formLabelModel,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: FormLabel2Widget(
                                          label: 'IOU Type',
                                        ),
                                      ),
                                      wrapWithModel(
                                        model: _model.tabGroupModel,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: TabGroup2Widget(
                                          label2: 'Non-Monetary',
                                          label2Present: true,
                                          label1: 'Monetary',
                                          onChange: (slipType) async {
                                            _model.slipType = slipType;
                                            safeSetState(() {});
                                          },
                                        ),
                                      ),
                                    ].divide(SizedBox(height: 8.0)),
                                  ),
                                  if (_model.slipType == 'monetary')
                                    wrapWithModel(
                                      model: _model.monetaryValueModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child: TextField3Widget(
                                        label: 'Amount',
                                        labelPresent: true,
                                        helper: '',
                                        helperPresent: false,
                                        leadingIcon: Icon(
                                          Icons.payments_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 24.0,
                                        ),
                                        leadingIconPresent: true,
                                        trailingIconPresent: false,
                                        hint: 'Enter Dollar Amount...',
                                        value: '',
                                        onChange: '',
                                        onSubmit: '',
                                        variant: 'outlined',
                                        error: false,
                                      ),
                                    ),
                                  if (_model.slipType == 'non-monetary')
                                    wrapWithModel(
                                      model: _model.descriptionModel,
                                      updateCallback: () => safeSetState(() {}),
                                      child: TextField3Widget(
                                        label: 'Description',
                                        labelPresent: true,
                                        helper: '',
                                        helperPresent: false,
                                        leadingIcon: Icon(
                                          Icons.description_sharp,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 24.0,
                                        ),
                                        leadingIconPresent: true,
                                        trailingIconPresent: false,
                                        hint: 'Describe what this IOU is...',
                                        value: '',
                                        onChange: '',
                                        onSubmit: '',
                                        variant: 'outlined',
                                        error: false,
                                        boxHeight: 80.0,
                                      ),
                                    ),
                                ].divide(SizedBox(height: 16.0)),
                              ),
                            if (_model.selectedFriend != null)
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                          ),
                                          child: Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: wrapWithModel(
                                              model: _model.dueDateModel,
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: DatePickerWidget(
                                                label: 'Due Date',
                                                labelPresent: true,
                                                helper: '',
                                                helperPresent: false,
                                                leadingIcon: Icon(
                                                  Icons.calendar_month,
                                                ),
                                                leadingIconPresent: false,
                                                trailingIconPresent: false,
                                                hint: 'Select Date...',
                                                error: false,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: wrapWithModel(
                                          model: _model.categoryModel,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: TextField3Widget(
                                            label: 'Category',
                                            labelPresent: true,
                                            helper: '',
                                            helperPresent: false,
                                            leadingIcon: Icon(
                                              Icons.restaurant_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              size: 24.0,
                                            ),
                                            leadingIconPresent: true,
                                            trailingIconPresent: false,
                                            hint: 'Type here...',
                                            value: 'Food',
                                            onChange: '',
                                            onSubmit: '',
                                            variant: 'outlined',
                                            error: false,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 16.0)),
                                  ),
                                  wrapWithModel(
                                    model: _model.notesModel,
                                    updateCallback: () => safeSetState(() {}),
                                    child: TextField3Widget(
                                      label: 'Notes',
                                      labelPresent: true,
                                      helper: '',
                                      helperPresent: false,
                                      leadingIcon: Icon(
                                        Icons.notes_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        size: 24.0,
                                      ),
                                      leadingIconPresent: true,
                                      trailingIconPresent: false,
                                      hint: 'Add a private note...',
                                      value: '',
                                      onChange: '',
                                      onSubmit: '',
                                      variant: 'outlined',
                                      error: false,
                                    ),
                                  ),
                                ].divide(SizedBox(height: 16.0)),
                              ),
                            Spacer(),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await IOUsRecord.collection
                                    .doc()
                                    .set(createIOUsRecordData(
                                      dateCreated: getCurrentTimestamp,
                                      type: _model.slipType,
                                      recipient:
                                          _model.selectedFriend?.reference,
                                      owner: currentUserReference,
                                      dueDate: _model.dueDateModel.datePicked,
                                      isOpen: true,
                                      description: _model.descriptionModel
                                          .inputTextController.text,
                                      monetaryValue: double.tryParse(_model
                                          .monetaryValueModel
                                          .inputTextController
                                          .text),
                                      status: 'pending_settle',
                                      notes: _model
                                          .notesModel.inputTextController.text,
                                      title: _model.slipNameModel
                                          .inputTextController.text,
                                    ));

                                await NotificationsRecord.collection
                                    .doc()
                                    .set(createNotificationsRecordData(
                                      title: 'new iOU sent',
                                      description:
                                          '${functions.getFirstName(valueOrDefault(currentUserDocument?.fullName, ''))} sent you an IOU for \'${_model.slipNameModel.inputTextController.text}\'',
                                      date: getCurrentTimestamp,
                                      notifier:
                                          _model.selectedFriend?.reference,
                                      read: false,
                                    ));
                                logFirebaseEvent(
                                  'slip_sent',
                                  parameters: {
                                    'user': currentUserReference,
                                  },
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'IOU Slip Sent!',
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

                                context.goNamed(DashboardWidget.routeName);
                              },
                              child: wrapWithModel(
                                model: _model.buttonModel,
                                updateCallback: () => safeSetState(() {}),
                                child: Button5Widget(
                                  icon: Icon(
                                    Icons.send_rounded,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryBackground,
                                    size: 24.0,
                                  ),
                                  iconPresent: true,
                                  iconEndPresent: false,
                                  content: 'Send IOU',
                                  variant: 'primary',
                                  size: 'large',
                                  fullWidth: true,
                                  loading: false,
                                  disabled: false,
                                ),
                              ),
                            ),
                          ].divide(SizedBox(height: 24.0)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
