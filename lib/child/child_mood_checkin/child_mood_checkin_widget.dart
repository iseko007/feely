import '/auth/firebase_auth/auth_util.dart';
import '/backend/ai_agents/ai_agent.dart';
import '/backend/backend.dart';
import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/backend/firebase_storage/storage.dart';
import '/child/child_nav_bar/child_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:async';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'child_mood_checkin_model.dart';
export 'child_mood_checkin_model.dart';

class ChildMoodCheckinWidget extends StatefulWidget {
  const ChildMoodCheckinWidget({
    super.key,
    required this.passedDate,
  });

  final DateTime? passedDate;

  static String routeName = 'childMoodCheckin';
  static String routePath = '/childMoodCheckin';

  @override
  State<ChildMoodCheckinWidget> createState() => _ChildMoodCheckinWidgetState();
}

class _ChildMoodCheckinWidgetState extends State<ChildMoodCheckinWidget> {
  late ChildMoodCheckinModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChildMoodCheckinModel());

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
        body: AuthUserStreamWidget(
          builder: (context) => Container(
            width: MediaQuery.sizeOf(context).width * 1.0,
            height: MediaQuery.sizeOf(context).height * 1.0,
            decoration: BoxDecoration(
              color: valueOrDefault<Color>(
                currentUserDocument?.childBackgroundColor,
                Color(0xFFF5C2A8),
              ),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 55.0),
                  child: SafeArea(
                    child: Container(
                      decoration: BoxDecoration(),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                4.0, 0.0, 16.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                FlutterFlowIconButton(
                                  borderRadius: 8.0,
                                  buttonSize: 40.0,
                                  fillColor: Colors.transparent,
                                  icon: Icon(
                                    Icons.arrow_back,
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    size: 24.0,
                                  ),
                                  onPressed: () async {
                                    context.safePop();
                                  },
                                ),
                                Text(
                                  'Как се чувстваш?',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        fontSize: 24.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(width: 16.0)),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 16.0, 16.0, 0.0),
                              child: SingleChildScrollView(
                                primary: false,
                                controller: _model.columnController,
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 24.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .alternate,
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      16.0, 16.0, 16.0, 16.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 8.0,
                                                                0.0, 8.0),
                                                    child: Text(
                                                      'Посочи как се чувстваш',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 18.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 12.0,
                                                                0.0, 16.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceEvenly,
                                                      children: [
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            _model.selectedMood =
                                                                1;
                                                            safeSetState(() {});
                                                          },
                                                          child: Material(
                                                            color: Colors
                                                                .transparent,
                                                            elevation:
                                                                _model.selectedMood ==
                                                                        1
                                                                    ? 6.0
                                                                    : 0.0,
                                                            shape:
                                                                const CircleBorder(),
                                                            child:
                                                                AnimatedContainer(
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      200),
                                                              curve:
                                                                  Curves.easeIn,
                                                              width:
                                                                  _model.selectedMood ==
                                                                          1
                                                                      ? 40.0
                                                                      : 36.0,
                                                              height:
                                                                  _model.selectedMood ==
                                                                          1
                                                                      ? 40.0
                                                                      : 36.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            48.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/vnimc_1.png',
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            _model.selectedMood =
                                                                2;
                                                            safeSetState(() {});
                                                          },
                                                          child: Material(
                                                            color: Colors
                                                                .transparent,
                                                            elevation:
                                                                _model.selectedMood ==
                                                                        2
                                                                    ? 6.0
                                                                    : 0.0,
                                                            shape:
                                                                const CircleBorder(),
                                                            child:
                                                                AnimatedContainer(
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      200),
                                                              curve:
                                                                  Curves.easeIn,
                                                              width:
                                                                  _model.selectedMood ==
                                                                          2
                                                                      ? 40.0
                                                                      : 36.0,
                                                              height:
                                                                  _model.selectedMood ==
                                                                          2
                                                                      ? 40.0
                                                                      : 36.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            48.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/49svh_2.png',
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            _model.selectedMood =
                                                                3;
                                                            safeSetState(() {});
                                                          },
                                                          child: Material(
                                                            color: Colors
                                                                .transparent,
                                                            elevation:
                                                                _model.selectedMood ==
                                                                        3
                                                                    ? 6.0
                                                                    : 0.0,
                                                            shape:
                                                                const CircleBorder(),
                                                            child:
                                                                AnimatedContainer(
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      200),
                                                              curve:
                                                                  Curves.easeIn,
                                                              width:
                                                                  _model.selectedMood ==
                                                                          3
                                                                      ? 40.0
                                                                      : 36.0,
                                                              height:
                                                                  _model.selectedMood ==
                                                                          3
                                                                      ? 40.0
                                                                      : 36.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            48.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/3a9k2_3.png',
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            _model.selectedMood =
                                                                4;
                                                            safeSetState(() {});
                                                          },
                                                          child: Material(
                                                            color: Colors
                                                                .transparent,
                                                            elevation:
                                                                _model.selectedMood ==
                                                                        4
                                                                    ? 6.0
                                                                    : 0.0,
                                                            shape:
                                                                const CircleBorder(),
                                                            child:
                                                                AnimatedContainer(
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      200),
                                                              curve:
                                                                  Curves.easeIn,
                                                              width:
                                                                  _model.selectedMood ==
                                                                          4
                                                                      ? 40.0
                                                                      : 36.0,
                                                              height:
                                                                  _model.selectedMood ==
                                                                          4
                                                                      ? 40.0
                                                                      : 36.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            48.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/fijek_4.png',
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            _model.selectedMood =
                                                                5;
                                                            safeSetState(() {});
                                                          },
                                                          child: Material(
                                                            color: Colors
                                                                .transparent,
                                                            elevation:
                                                                _model.selectedMood ==
                                                                        5
                                                                    ? 6.0
                                                                    : 0.0,
                                                            shape:
                                                                const CircleBorder(),
                                                            child:
                                                                AnimatedContainer(
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      200),
                                                              curve:
                                                                  Curves.easeIn,
                                                              width:
                                                                  _model.selectedMood ==
                                                                          5
                                                                      ? 40.0
                                                                      : 36.0,
                                                              height:
                                                                  _model.selectedMood ==
                                                                          5
                                                                      ? 40.0
                                                                      : 36.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            48.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/2emqy_5.png',
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            _model.selectedMood =
                                                                6;
                                                            safeSetState(() {});
                                                          },
                                                          child: Material(
                                                            color: Colors
                                                                .transparent,
                                                            elevation:
                                                                _model.selectedMood ==
                                                                        6
                                                                    ? 6.0
                                                                    : 0.0,
                                                            shape:
                                                                const CircleBorder(),
                                                            child:
                                                                AnimatedContainer(
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      200),
                                                              curve:
                                                                  Curves.easeIn,
                                                              width:
                                                                  _model.selectedMood ==
                                                                          6
                                                                      ? 40.0
                                                                      : 36.0,
                                                              height:
                                                                  _model.selectedMood ==
                                                                          6
                                                                      ? 40.0
                                                                      : 36.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            48.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/dfjsb_6.png',
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            _model.selectedMood =
                                                                7;
                                                            safeSetState(() {});
                                                          },
                                                          child: Material(
                                                            color: Colors
                                                                .transparent,
                                                            elevation:
                                                                _model.selectedMood ==
                                                                        7
                                                                    ? 6.0
                                                                    : 0.0,
                                                            shape:
                                                                const CircleBorder(),
                                                            child:
                                                                AnimatedContainer(
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      200),
                                                              curve:
                                                                  Curves.easeIn,
                                                              width:
                                                                  _model.selectedMood ==
                                                                          7
                                                                      ? 40.0
                                                                      : 36.0,
                                                              height:
                                                                  _model.selectedMood ==
                                                                          7
                                                                      ? 40.0
                                                                      : 36.0,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                              ),
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      0.0, 0.0),
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            48.0),
                                                                child:
                                                                    Image.asset(
                                                                  'assets/images/x7hc1_7.png',
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ].divide(
                                                          SizedBox(width: 4.0)),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 12.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          'Чувстваш се\nмного зле',
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                        Text(
                                                          'Чувстваш се\nсупер',
                                                          textAlign:
                                                              TextAlign.end,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 12.0,
                                                                0.0, 16.0),
                                                    child: FFButtonWidget(
                                                      onPressed: () async {
                                                        var _shouldSetState =
                                                            false;
                                                        if (_model
                                                                .selectedMood !=
                                                            null) {
                                                          await ChildReportsRecord
                                                              .collection
                                                              .doc()
                                                              .set(
                                                                  createChildReportsRecordData(
                                                                dateCreated: widget
                                                                    .passedDate,
                                                                childRef:
                                                                    currentUserReference,
                                                                type: 'mood',
                                                                moodScore: _model
                                                                    .selectedMood,
                                                              ));
                                                          await Future.wait([
                                                            Future(() async {
                                                              _model.queryDailySummary =
                                                                  await queryDailySummaryRecordOnce(
                                                                parent:
                                                                    currentUserReference,
                                                                queryBuilder:
                                                                    (dailySummaryRecord) =>
                                                                        dailySummaryRecord
                                                                            .where(
                                                                  'date',
                                                                  isEqualTo: functions
                                                                      .startOfDay(
                                                                          getCurrentTimestamp),
                                                                ),
                                                                singleRecord:
                                                                    true,
                                                              ).then((s) => s
                                                                      .firstOrNull);
                                                              _shouldSetState =
                                                                  true;
                                                              if (_model
                                                                      .queryDailySummary !=
                                                                  null) {
                                                                await _model
                                                                    .queryDailySummary!
                                                                    .reference
                                                                    .update(
                                                                        createDailySummaryRecordData(
                                                                  average: functions.calculateNewAverageFromOld(
                                                                      _model
                                                                          .queryDailySummary!
                                                                          .average,
                                                                      _model
                                                                          .queryDailySummary!
                                                                          .count,
                                                                      _model
                                                                          .selectedMood!),
                                                                  count: _model
                                                                          .queryDailySummary!
                                                                          .count +
                                                                      1,
                                                                ));
                                                              } else {
                                                                await DailySummaryRecord
                                                                        .createDoc(
                                                                            currentUserReference!)
                                                                    .set(
                                                                        createDailySummaryRecordData(
                                                                  date: functions
                                                                      .startOfDay(
                                                                          getCurrentTimestamp),
                                                                  average: _model
                                                                      .selectedMood
                                                                      ?.toDouble(),
                                                                  count: 1,
                                                                  type: 'mood',
                                                                ));
                                                              }
                                                            }),
                                                            Future(() async {
                                                              _model.queryWeeklySummary =
                                                                  await queryWeeklySummaryRecordOnce(
                                                                parent:
                                                                    currentUserReference,
                                                                queryBuilder:
                                                                    (weeklySummaryRecord) =>
                                                                        weeklySummaryRecord
                                                                            .where(
                                                                              'startDate',
                                                                              isEqualTo: functions.getWeekRange(getCurrentTimestamp).firstOrNull,
                                                                            )
                                                                            .where(
                                                                              'endDate',
                                                                              isEqualTo: functions.getWeekRange(getCurrentTimestamp).lastOrNull,
                                                                            ),
                                                                singleRecord:
                                                                    true,
                                                              ).then((s) => s
                                                                      .firstOrNull);
                                                              _shouldSetState =
                                                                  true;
                                                              if (_model
                                                                      .queryWeeklySummary !=
                                                                  null) {
                                                                await _model
                                                                    .queryWeeklySummary!
                                                                    .reference
                                                                    .update(
                                                                        createWeeklySummaryRecordData(
                                                                  average: functions.calculateNewAverageFromOld(
                                                                      _model
                                                                          .queryWeeklySummary!
                                                                          .average,
                                                                      _model
                                                                          .queryWeeklySummary!
                                                                          .count,
                                                                      _model
                                                                          .selectedMood!),
                                                                  count: _model
                                                                          .queryWeeklySummary!
                                                                          .count +
                                                                      1,
                                                                ));
                                                              } else {
                                                                await WeeklySummaryRecord
                                                                        .createDoc(
                                                                            currentUserReference!)
                                                                    .set(
                                                                        createWeeklySummaryRecordData(
                                                                  average: _model
                                                                      .selectedMood
                                                                      ?.toDouble(),
                                                                  count: 1,
                                                                  type: 'mood',
                                                                  startDate: functions
                                                                      .getWeekRange(
                                                                          getCurrentTimestamp)
                                                                      .firstOrNull,
                                                                  endDate: functions
                                                                      .getWeekRange(
                                                                          getCurrentTimestamp)
                                                                      .lastOrNull,
                                                                ));
                                                              }
                                                            }),
                                                            Future(() async {
                                                              _model.queryMonthlySummary =
                                                                  await queryMonthlySummaryRecordOnce(
                                                                parent:
                                                                    currentUserReference,
                                                                queryBuilder:
                                                                    (monthlySummaryRecord) =>
                                                                        monthlySummaryRecord
                                                                            .where(
                                                                  'monthStart',
                                                                  isEqualTo: functions
                                                                      .getStartOfMonth(
                                                                          getCurrentTimestamp),
                                                                ),
                                                                singleRecord:
                                                                    true,
                                                              ).then((s) => s
                                                                      .firstOrNull);
                                                              _shouldSetState =
                                                                  true;
                                                              if (_model
                                                                      .queryMonthlySummary !=
                                                                  null) {
                                                                await _model
                                                                    .queryMonthlySummary!
                                                                    .reference
                                                                    .update(
                                                                        createMonthlySummaryRecordData(
                                                                  average: functions.calculateNewAverageFromOld(
                                                                      _model
                                                                          .queryMonthlySummary!
                                                                          .average,
                                                                      _model
                                                                          .queryMonthlySummary!
                                                                          .count,
                                                                      _model
                                                                          .selectedMood!),
                                                                  count: _model
                                                                          .queryMonthlySummary!
                                                                          .count +
                                                                      1,
                                                                ));
                                                              } else {
                                                                await MonthlySummaryRecord
                                                                        .createDoc(
                                                                            currentUserReference!)
                                                                    .set(
                                                                        createMonthlySummaryRecordData(
                                                                  average: _model
                                                                      .selectedMood
                                                                      ?.toDouble(),
                                                                  count: 1,
                                                                  type: 'mood',
                                                                  monthStart: functions
                                                                      .getStartOfMonth(
                                                                          getCurrentTimestamp),
                                                                ));
                                                              }
                                                            }),
                                                          ]);
                                                        } else {
                                                          await showDialog(
                                                            context: context,
                                                            builder:
                                                                (alertDialogContext) {
                                                              return AlertDialog(
                                                                title: Text(
                                                                    'Как се чувстваш'),
                                                                content: Text(
                                                                    'Моля, избери или нарисувай как се чувстваш преди да завършиш!'),
                                                                actions: [
                                                                  TextButton(
                                                                    onPressed: () =>
                                                                        Navigator.pop(
                                                                            alertDialogContext),
                                                                    child: Text(
                                                                        'Ok'),
                                                                  ),
                                                                ],
                                                              );
                                                            },
                                                          );
                                                          if (_shouldSetState)
                                                            safeSetState(() {});
                                                          return;
                                                        }

                                                        _model.queryMoodCounts =
                                                            await queryChildReportsRecordCount(
                                                          queryBuilder:
                                                              (childReportsRecord) =>
                                                                  childReportsRecord
                                                                      .where(
                                                                        'dateCreated',
                                                                        isGreaterThanOrEqualTo:
                                                                            functions.startOfDay(getCurrentTimestamp),
                                                                      )
                                                                      .where(
                                                                        'dateCreated',
                                                                        isLessThan:
                                                                            functions.startOfNextDay(getCurrentTimestamp),
                                                                      )
                                                                      .where(
                                                                        'type',
                                                                        isEqualTo:
                                                                            'mood',
                                                                      )
                                                                      .where(
                                                                        'childRef',
                                                                        isEqualTo:
                                                                            currentUserReference,
                                                                      ),
                                                        );
                                                        _shouldSetState = true;
                                                        if (_model
                                                                .queryMoodCounts ==
                                                            3) {
                                                          if (functions.startOfDay(currentUserDocument
                                                                          ?.childLastMoodComplete !=
                                                                      null
                                                                  ? currentUserDocument!
                                                                      .childLastMoodComplete!
                                                                  : getCurrentTimestamp) ==
                                                              functions
                                                                  .getYesterdayDate(
                                                                      getCurrentTimestamp)) {
                                                            await currentUserReference!
                                                                .update(
                                                                    createUsersRecordData(
                                                              childLastMoodComplete:
                                                                  getCurrentTimestamp,
                                                              childMoodStreakCount:
                                                                  valueOrDefault(
                                                                          currentUserDocument
                                                                              ?.childMoodStreakCount,
                                                                          0) +
                                                                      1,
                                                            ));
                                                          } else {
                                                            await currentUserReference!
                                                                .update(
                                                                    createUsersRecordData(
                                                              childLastMoodComplete:
                                                                  getCurrentTimestamp,
                                                              childMoodStreakCount:
                                                                  1,
                                                            ));
                                                          }

                                                          _model.queryBadgeDefs =
                                                              await queryBadgeDefinitionsRecordOnce(
                                                            queryBuilder:
                                                                (badgeDefinitionsRecord) =>
                                                                    badgeDefinitionsRecord
                                                                        .where(
                                                              'category',
                                                              isEqualTo: 'mood',
                                                            ),
                                                          );
                                                          _shouldSetState =
                                                              true;
                                                          _model.claimedBadges =
                                                              await queryClaimedBadgesRecordOnce(
                                                            parent:
                                                                currentUserReference,
                                                            queryBuilder: (claimedBadgesRecord) =>
                                                                claimedBadgesRecord.whereIn(
                                                                    'badgeRef',
                                                                    _model
                                                                        .queryBadgeDefs
                                                                        ?.map((e) =>
                                                                            e.reference)
                                                                        .toList()),
                                                          );
                                                          _shouldSetState =
                                                              true;
                                                          if (_model
                                                                  .queryBadgeDefs
                                                                  ?.length !=
                                                              valueOrDefault<
                                                                  int>(
                                                                _model
                                                                    .claimedBadges
                                                                    ?.length,
                                                                0,
                                                              )) {
                                                            unawaited(
                                                              () async {
                                                                try {
                                                                  final result = await FirebaseFunctions
                                                                      .instance
                                                                      .httpsCallable(
                                                                          'claimMoodBadges')
                                                                      .call({
                                                                    "userId":
                                                                        currentUserReference!
                                                                            .id,
                                                                  });
                                                                  _model.cloudFunctionx4z =
                                                                      ClaimMoodBadgesCloudFunctionCallResponse(
                                                                    succeeded:
                                                                        true,
                                                                  );
                                                                } on FirebaseFunctionsException catch (error) {
                                                                  _model.cloudFunctionx4z =
                                                                      ClaimMoodBadgesCloudFunctionCallResponse(
                                                                    errorCode:
                                                                        error
                                                                            .code,
                                                                    succeeded:
                                                                        false,
                                                                  );
                                                                }
                                                              }(),
                                                            );
                                                            _shouldSetState =
                                                                true;
                                                          }
                                                        }

                                                        context.goNamed(
                                                          ChildHomeWidget
                                                              .routeName,
                                                          queryParameters: {
                                                            'moodCompletedDate':
                                                                serializeParam(
                                                              _model.queryMoodCounts ==
                                                                      3
                                                                  ? getCurrentTimestamp
                                                                  : null,
                                                              ParamType
                                                                  .DateTime,
                                                            ),
                                                          }.withoutNulls,
                                                          extra: <String,
                                                              dynamic>{
                                                            kTransitionInfoKey:
                                                                TransitionInfo(
                                                              hasTransition:
                                                                  true,
                                                              transitionType:
                                                                  PageTransitionType
                                                                      .fade,
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      0),
                                                            ),
                                                          },
                                                        );

                                                        ScaffoldMessenger.of(
                                                                context)
                                                            .showSnackBar(
                                                          SnackBar(
                                                            content: Text(
                                                              'Благодаря, че сподели чувствата си!',
                                                              style: TextStyle(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                              ),
                                                            ),
                                                            duration: Duration(
                                                                milliseconds:
                                                                    2000),
                                                            backgroundColor:
                                                                valueOrDefault<
                                                                    Color>(
                                                              currentUserDocument
                                                                  ?.childAccentColor,
                                                              Color(0xFFFC8C18),
                                                            ),
                                                          ),
                                                        );
                                                        if (_shouldSetState)
                                                          safeSetState(() {});
                                                      },
                                                      text: 'Завърши',
                                                      icon: Icon(
                                                        Icons.arrow_forward_ios,
                                                        size: 16.0,
                                                      ),
                                                      options: FFButtonOptions(
                                                        width: double.infinity,
                                                        height: 40.0,
                                                        padding:
                                                            EdgeInsets.all(8.0),
                                                        iconAlignment:
                                                            IconAlignment.end,
                                                        iconPadding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        color: valueOrDefault<
                                                            Color>(
                                                          currentUserDocument
                                                              ?.childAccentColor,
                                                          Color(0xFFFC8C18),
                                                        ),
                                                        textStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .interTight(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  fontSize:
                                                                      14.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                        elevation: 0.0,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16.0),
                                                      ),
                                                    ),
                                                  ),
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .alternate,
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 8.0,
                                                                0.0, 8.0),
                                                    child: Text(
                                                      'Нарисувай изражението на лицето си',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .bodyMedium
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 18.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 12.0,
                                                                0.0, 0.0),
                                                    child: Container(
                                                      width: double.infinity,
                                                      height: 220.0,
                                                      child: custom_widgets
                                                          .DrawingWidget(
                                                        width: double.infinity,
                                                        height: 220.0,
                                                        backgroundColor:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryBackground,
                                                        penColor:
                                                            valueOrDefault<
                                                                Color>(
                                                          currentUserDocument
                                                              ?.childAccentColor,
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .childDefault,
                                                        ),
                                                        penWidth: 4.0,
                                                        clearRequest:
                                                            _model.clearDrawing,
                                                        analyseRequest: _model
                                                            .analyseRequest,
                                                        onAnalyse:
                                                            (drawing) async {
                                                          _model.analysedAI =
                                                              false;
                                                          safeSetState(() {});
                                                          ScaffoldMessenger.of(
                                                                  context)
                                                              .showSnackBar(
                                                            SnackBar(
                                                              content: Text(
                                                                'Анализирам рисунката...',
                                                                style:
                                                                    TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                ),
                                                              ),
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      8000),
                                                              backgroundColor:
                                                                  valueOrDefault<
                                                                      Color>(
                                                                currentUserDocument
                                                                    ?.childAccentColor,
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .childDefault,
                                                              ),
                                                            ),
                                                          );
                                                          {
                                                            safeSetState(() =>
                                                                _model.isDataUploading_uploadDataUoea =
                                                                    true);
                                                            var selectedUploadedFiles =
                                                                <FFUploadedFile>[];
                                                            var selectedMedia =
                                                                <SelectedFile>[];
                                                            var downloadUrls =
                                                                <String>[];
                                                            try {
                                                              selectedUploadedFiles = drawing
                                                                      .bytes!
                                                                      .isNotEmpty
                                                                  ? [drawing]
                                                                  : <FFUploadedFile>[];
                                                              selectedMedia =
                                                                  selectedFilesFromUploadedFiles(
                                                                selectedUploadedFiles,
                                                              );
                                                              downloadUrls =
                                                                  (await Future
                                                                          .wait(
                                                                selectedMedia
                                                                    .map(
                                                                  (m) async =>
                                                                      await uploadData(
                                                                          m.storagePath,
                                                                          m.bytes),
                                                                ),
                                                              ))
                                                                      .where((u) =>
                                                                          u !=
                                                                          null)
                                                                      .map((u) =>
                                                                          u!)
                                                                      .toList();
                                                            } finally {
                                                              _model.isDataUploading_uploadDataUoea =
                                                                  false;
                                                            }
                                                            if (selectedUploadedFiles
                                                                        .length ==
                                                                    selectedMedia
                                                                        .length &&
                                                                downloadUrls
                                                                        .length ==
                                                                    selectedMedia
                                                                        .length) {
                                                              safeSetState(() {
                                                                _model.uploadedLocalFile_uploadDataUoea =
                                                                    selectedUploadedFiles
                                                                        .first;
                                                                _model.uploadedFileUrl_uploadDataUoea =
                                                                    downloadUrls
                                                                        .first;
                                                              });
                                                            } else {
                                                              safeSetState(
                                                                  () {});
                                                              return;
                                                            }
                                                          }

                                                          await callAiAgent(
                                                            context: context,
                                                            prompt:
                                                                'Here is the image to analyze:',
                                                            imageUrl: _model
                                                                .uploadedFileUrl_uploadDataUoea,
                                                            threadId: random_data
                                                                .randomString(
                                                              5,
                                                              12,
                                                              true,
                                                              true,
                                                              true,
                                                            ),
                                                            agentCloudFunctionName:
                                                                'imageAnalyser',
                                                            provider: 'GOOGLE',
                                                            agentJson:
                                                                '{\"status\":\"LIVE\",\"identifier\":{\"name\":\"imageAnalyser\",\"key\":\"x8z9a\"},\"name\":\"Image Analyser\",\"description\":\"Analyses the images uploaded by the kid\",\"aiModel\":{\"provider\":\"GOOGLE\",\"model\":\"gemini-2.0-flash-lite\",\"parameters\":{\"temperature\":{\"inputValue\":1.4},\"maxTokens\":{\"inputValue\":810},\"topP\":{\"inputValue\":0.95}},\"messages\":[{\"role\":\"SYSTEM\",\"text\":\"You are a specialized vision–and–emotion model for children’s hand‑drawn faces.  \\r\\nYour job is to return only an integer 1–7 if the drawing shows a face with an emotion, or exactly the Bulgarian error string if it does not.  \\r\\n\\r\\nVALIDITY CRITERIA (very flexible):  \\r\\n • The drawing must contain at least two eye‑like marks (dots, short lines, circles) that are roughly horizontally aligned.  \\r\\n • It must also contain at least one mouth‑like mark (curved or straight line) located below the eyes.  \\r\\n • You do **not** require a closed oval contour for the head—minimal or abstract outlines are fine.  \\r\\n • Any medium (crayon, marker, pen, even simple pencil lines) is acceptable **as long as** the facial features above are present.  \\r\\n • **Invalid** if you cannot confidently find two eyes and one mouth (e.g. a landscape, animal, object, or random squiggles).\\r\\n\\r\\nEMOTION SCALE (1–7):  \\r\\n 1 = Very sad  \\r\\n 2 = Sad  \\r\\n 3 = Slightly sad  \\r\\n 4 = Neutral  \\r\\n 5 = Slightly happy  \\r\\n 6 = Happy  \\r\\n 7 = Very happy  \\r\\n\\r\\nOUTPUT RULES:  \\r\\n • If the drawing is **invalid**, return exactly: \\\"Невалидно изображение. Моля, нарисувай лице с ясно изразена емоция. \\\"\\r\\n • Otherwise, return **only** the integer 1–7 corresponding to the detected emotion.\\n• **Do not** output any additional characters, spaces, punctuation, or newline characters—just the single digit.\"}]},\"requestOptions\":{\"requestTypes\":[\"PLAINTEXT\",\"IMAGE\"]},\"responseOptions\":{\"responseType\":\"PLAINTEXT\"}}',
                                                            responseType:
                                                                'PLAINTEXT',
                                                          ).then(
                                                              (generatedText) {
                                                            safeSetState(() =>
                                                                _model.aIresult =
                                                                    generatedText);
                                                          });

                                                          if ((String var1) {
                                                            return {
                                                                  '1',
                                                                  '2',
                                                                  '3',
                                                                  '4',
                                                                  '5',
                                                                  '6',
                                                                  '7'
                                                                }.contains(var1
                                                                    .trim());
                                                          }(_model.aIresult!)) {
                                                            _model.analysedAI =
                                                                true;
                                                            safeSetState(() {});
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .clearSnackBars();
                                                            await Future
                                                                .delayed(
                                                              Duration(
                                                                milliseconds:
                                                                    50,
                                                              ),
                                                            );
                                                            await _model
                                                                .columnController
                                                                ?.animateTo(
                                                              _model
                                                                  .columnController!
                                                                  .position
                                                                  .maxScrollExtent,
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      100),
                                                              curve:
                                                                  Curves.ease,
                                                            );
                                                          } else {
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .clearSnackBars();
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              SnackBar(
                                                                content: Text(
                                                                  _model
                                                                      .aIresult!,
                                                                  style:
                                                                      TextStyle(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .primaryText,
                                                                  ),
                                                                ),
                                                                duration: Duration(
                                                                    milliseconds:
                                                                        4000),
                                                                backgroundColor:
                                                                    valueOrDefault<
                                                                        Color>(
                                                                  currentUserDocument
                                                                      ?.childAccentColor,
                                                                  Color(
                                                                      0xFFFC8C18),
                                                                ),
                                                              ),
                                                            );
                                                            _model.analyseRequest =
                                                                false;
                                                            safeSetState(() {});
                                                          }

                                                          safeSetState(() {});
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  if (_model.analysedAI)
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  12.0,
                                                                  0.0,
                                                                  12.0),
                                                      child: Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          color: valueOrDefault<
                                                              Color>(
                                                            currentUserDocument
                                                                ?.childBackgroundColor,
                                                            Color(0xFFF5C2A8),
                                                          ),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      16.0),
                                                          border: Border.all(
                                                            color: Colors
                                                                .transparent,
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsets.all(
                                                                  16.0),
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            children: [
                                                              Text(
                                                                'AI мисли, че се чувстваш:',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryText,
                                                                      fontSize:
                                                                          14.0,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyMedium
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                              Padding(
                                                                padding: EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        0.0,
                                                                        16.0,
                                                                        0.0,
                                                                        16.0),
                                                                child: Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .max,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    if ((int.parse((_model.aIresult!)))
                                                                            .toString() ==
                                                                        '1')
                                                                      AnimatedContainer(
                                                                        duration:
                                                                            Duration(milliseconds: 200),
                                                                        curve: Curves
                                                                            .easeIn,
                                                                        width:
                                                                            36.0,
                                                                        height:
                                                                            36.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          shape:
                                                                              BoxShape.circle,
                                                                        ),
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            ClipRRect(
                                                                          borderRadius:
                                                                              BorderRadius.circular(48.0),
                                                                          child:
                                                                              Image.asset(
                                                                            'assets/images/vnimc_1.png',
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    if ((int.parse((_model.aIresult!)))
                                                                            .toString() ==
                                                                        '2')
                                                                      AnimatedContainer(
                                                                        duration:
                                                                            Duration(milliseconds: 200),
                                                                        curve: Curves
                                                                            .easeIn,
                                                                        width:
                                                                            36.0,
                                                                        height:
                                                                            36.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          shape:
                                                                              BoxShape.circle,
                                                                        ),
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            ClipRRect(
                                                                          borderRadius:
                                                                              BorderRadius.circular(48.0),
                                                                          child:
                                                                              Image.asset(
                                                                            'assets/images/49svh_2.png',
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    if ((int.parse((_model.aIresult!)))
                                                                            .toString() ==
                                                                        '3')
                                                                      AnimatedContainer(
                                                                        duration:
                                                                            Duration(milliseconds: 200),
                                                                        curve: Curves
                                                                            .easeIn,
                                                                        width:
                                                                            36.0,
                                                                        height:
                                                                            36.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          shape:
                                                                              BoxShape.circle,
                                                                        ),
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            ClipRRect(
                                                                          borderRadius:
                                                                              BorderRadius.circular(48.0),
                                                                          child:
                                                                              Image.asset(
                                                                            'assets/images/3a9k2_3.png',
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    if ((int.parse((_model.aIresult!)))
                                                                            .toString() ==
                                                                        '4')
                                                                      AnimatedContainer(
                                                                        duration:
                                                                            Duration(milliseconds: 200),
                                                                        curve: Curves
                                                                            .easeIn,
                                                                        width:
                                                                            36.0,
                                                                        height:
                                                                            36.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          shape:
                                                                              BoxShape.circle,
                                                                        ),
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            ClipRRect(
                                                                          borderRadius:
                                                                              BorderRadius.circular(48.0),
                                                                          child:
                                                                              Image.asset(
                                                                            'assets/images/fijek_4.png',
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    if ((int.parse((_model.aIresult!)))
                                                                            .toString() ==
                                                                        '5')
                                                                      AnimatedContainer(
                                                                        duration:
                                                                            Duration(milliseconds: 200),
                                                                        curve: Curves
                                                                            .easeIn,
                                                                        width:
                                                                            36.0,
                                                                        height:
                                                                            36.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          shape:
                                                                              BoxShape.circle,
                                                                        ),
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            ClipRRect(
                                                                          borderRadius:
                                                                              BorderRadius.circular(48.0),
                                                                          child:
                                                                              Image.asset(
                                                                            'assets/images/2emqy_5.png',
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    if ((int.parse((_model.aIresult!)))
                                                                            .toString() ==
                                                                        '6')
                                                                      AnimatedContainer(
                                                                        duration:
                                                                            Duration(milliseconds: 200),
                                                                        curve: Curves
                                                                            .easeIn,
                                                                        width:
                                                                            36.0,
                                                                        height:
                                                                            36.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          shape:
                                                                              BoxShape.circle,
                                                                        ),
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            ClipRRect(
                                                                          borderRadius:
                                                                              BorderRadius.circular(48.0),
                                                                          child:
                                                                              Image.asset(
                                                                            'assets/images/dfjsb_6.png',
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    if ((int.parse((_model.aIresult!)))
                                                                            .toString() ==
                                                                        '7')
                                                                      AnimatedContainer(
                                                                        duration:
                                                                            Duration(milliseconds: 200),
                                                                        curve: Curves
                                                                            .easeIn,
                                                                        width:
                                                                            36.0,
                                                                        height:
                                                                            36.0,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          shape:
                                                                              BoxShape.circle,
                                                                        ),
                                                                        alignment: AlignmentDirectional(
                                                                            0.0,
                                                                            0.0),
                                                                        child:
                                                                            ClipRRect(
                                                                          borderRadius:
                                                                              BorderRadius.circular(48.0),
                                                                          child:
                                                                              Image.asset(
                                                                            'assets/images/x7hc1_7.png',
                                                                            fit:
                                                                                BoxFit.cover,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                  ].divide(SizedBox(
                                                                      width:
                                                                          4.0)),
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional
                                                                        .fromSTEB(
                                                                            0.0,
                                                                            0.0,
                                                                            0.0,
                                                                            16.0),
                                                                child: RichText(
                                                                  textScaler: MediaQuery.of(
                                                                          context)
                                                                      .textScaler,
                                                                  text:
                                                                      TextSpan(
                                                                    children: [
                                                                      TextSpan(
                                                                        text:
                                                                            () {
                                                                          if ((int.parse((_model.aIresult!))).toString() ==
                                                                              '1') {
                                                                            return 'Много тъжно';
                                                                          } else if ((int.parse((_model.aIresult!))).toString() ==
                                                                              '2') {
                                                                            return 'Тъжно';
                                                                          } else if ((int.parse((_model.aIresult!))).toString() ==
                                                                              '3') {
                                                                            return 'Малко тъжно';
                                                                          } else if ((int.parse((_model.aIresult!))).toString() ==
                                                                              '4') {
                                                                            return 'Нормално';
                                                                          } else if ((int.parse((_model.aIresult!))).toString() ==
                                                                              '5') {
                                                                            return 'Щастливо';
                                                                          } else if ((int.parse((_model.aIresult!))).toString() ==
                                                                              '6') {
                                                                            return 'Много щастливо';
                                                                          } else if ((int.parse((_model.aIresult!))).toString() ==
                                                                              '7') {
                                                                            return 'Отлично';
                                                                          } else {
                                                                            return 'N/A';
                                                                          }
                                                                        }(),
                                                                        style: FlutterFlowTheme.of(context)
                                                                            .bodyMedium
                                                                            .override(
                                                                              font: GoogleFonts.inter(
                                                                                fontWeight: FontWeight.bold,
                                                                                fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                              ),
                                                                              color: FlutterFlowTheme.of(context).secondaryText,
                                                                              fontSize: 16.0,
                                                                              letterSpacing: 0.0,
                                                                              fontWeight: FontWeight.bold,
                                                                              fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                            ),
                                                                      )
                                                                    ],
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).secondaryText,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .bodyMedium
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                ),
                                                              ),
                                                              Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  FFButtonWidget(
                                                                    onPressed:
                                                                        () async {
                                                                      _model.selectedMood =
                                                                          int.parse(
                                                                              (_model.aIresult!));
                                                                      _model.analysedAI =
                                                                          false;
                                                                      _model.analyseRequest =
                                                                          false;
                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                    text:
                                                                        'Правилно',
                                                                    icon: Icon(
                                                                      Icons
                                                                          .check_sharp,
                                                                      size:
                                                                          16.0,
                                                                    ),
                                                                    options:
                                                                        FFButtonOptions(
                                                                      width:
                                                                          120.0,
                                                                      height:
                                                                          40.0,
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              8.0),
                                                                      iconAlignment:
                                                                          IconAlignment
                                                                              .end,
                                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .primaryText,
                                                                      textStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.interTight(
                                                                              fontWeight: FlutterFlowTheme.of(context).titleMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).secondaryBackground,
                                                                            fontSize:
                                                                                14.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).titleMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                          ),
                                                                      elevation:
                                                                          0.0,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              16.0),
                                                                    ),
                                                                  ),
                                                                  FFButtonWidget(
                                                                    onPressed:
                                                                        () async {
                                                                      _model.analysedAI =
                                                                          false;
                                                                      _model.clearDrawing =
                                                                          true;
                                                                      _model.analyseRequest =
                                                                          false;
                                                                      safeSetState(
                                                                          () {});
                                                                      await Future
                                                                          .delayed(
                                                                        Duration(
                                                                          milliseconds:
                                                                              100,
                                                                        ),
                                                                      );
                                                                      _model.clearDrawing =
                                                                          false;
                                                                      safeSetState(
                                                                          () {});
                                                                    },
                                                                    text:
                                                                        'Не е правилно',
                                                                    options:
                                                                        FFButtonOptions(
                                                                      width:
                                                                          120.0,
                                                                      height:
                                                                          40.0,
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                              8.0),
                                                                      iconAlignment:
                                                                          IconAlignment
                                                                              .end,
                                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .secondaryBackground,
                                                                      textStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.interTight(
                                                                              fontWeight: FlutterFlowTheme.of(context).titleMedium.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).primaryText,
                                                                            fontSize:
                                                                                14.0,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).titleMedium.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).titleMedium.fontStyle,
                                                                          ),
                                                                      elevation:
                                                                          0.0,
                                                                      borderSide:
                                                                          BorderSide(
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .alternate,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              16.0),
                                                                    ),
                                                                  ),
                                                                ].divide(SizedBox(
                                                                    width:
                                                                        16.0)),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 4.0,
                                                                0.0, 8.0),
                                                    child: Text(
                                                      'AI ще анализира рисунката ти и ще предложи емоция',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                fontSize: 14.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 12.0,
                                                                0.0, 0.0),
                                                    child: FFButtonWidget(
                                                      onPressed: () async {
                                                        _model.analyseRequest =
                                                            true;
                                                        safeSetState(() {});
                                                      },
                                                      text:
                                                          'Анализирай рисунката',
                                                      icon: Icon(
                                                        Icons.bolt_sharp,
                                                        size: 20.0,
                                                      ),
                                                      options: FFButtonOptions(
                                                        height: 40.0,
                                                        padding:
                                                            EdgeInsets.all(8.0),
                                                        iconAlignment:
                                                            IconAlignment.start,
                                                        iconPadding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        color: valueOrDefault<
                                                            Color>(
                                                          currentUserDocument
                                                              ?.childAccentColor,
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .childDefault,
                                                        ),
                                                        textStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .interTight(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryBackground,
                                                                  fontSize:
                                                                      14.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                        elevation: 0.0,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16.0),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 12.0,
                                                                0.0, 0.0),
                                                    child: FFButtonWidget(
                                                      onPressed: () async {
                                                        _model.clearDrawing =
                                                            true;
                                                        _model.analyseRequest =
                                                            false;
                                                        safeSetState(() {});
                                                        await Future.delayed(
                                                          Duration(
                                                            milliseconds: 100,
                                                          ),
                                                        );
                                                        _model.clearDrawing =
                                                            false;
                                                        _model.analysedAI =
                                                            false;
                                                        safeSetState(() {});
                                                      },
                                                      text: 'Изчисти',
                                                      icon: Icon(
                                                        Icons.replay,
                                                        size: 16.0,
                                                      ),
                                                      options: FFButtonOptions(
                                                        width: 130.0,
                                                        height: 40.0,
                                                        padding:
                                                            EdgeInsets.all(8.0),
                                                        iconAlignment:
                                                            IconAlignment.start,
                                                        iconPadding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        color:
                                                            Colors.transparent,
                                                        textStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .interTight(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .primaryText,
                                                                  fontSize:
                                                                      14.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                        elevation: 0.0,
                                                        borderSide: BorderSide(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .alternate,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16.0),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Align(
                                            alignment:
                                                AlignmentDirectional(0.0, 0.0),
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 12.0, 0.0, 0.0),
                                              child: Text(
                                                'Твоите чувства са важни! Благодаря, че ги сподели.',
                                                textAlign: TextAlign.center,
                                                style: FlutterFlowTheme.of(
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
                                                              .secondaryText,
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
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: wrapWithModel(
                    model: _model.childNavBarModel,
                    updateCallback: () => safeSetState(() {}),
                    child: ChildNavBarWidget(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
