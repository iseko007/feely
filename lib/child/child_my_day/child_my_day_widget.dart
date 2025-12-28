import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/backend/schema/enums/enums.dart';
import '/child/child_nav_bar/child_nav_bar_widget.dart';
import '/child/child_slider_my_circle/child_slider_my_circle_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'child_my_day_model.dart';
export 'child_my_day_model.dart';

class ChildMyDayWidget extends StatefulWidget {
  const ChildMyDayWidget({super.key});

  static String routeName = 'childMyDay';
  static String routePath = '/childMyDay';

  @override
  State<ChildMyDayWidget> createState() => _ChildMyDayWidgetState();
}

class _ChildMyDayWidgetState extends State<ChildMyDayWidget> {
  late ChildMyDayModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChildMyDayModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.addToAnswers(VoteResponseStruct());
      safeSetState(() {});
      _model.addToAnswers(VoteResponseStruct());
      safeSetState(() {});
      _model.addToAnswers(VoteResponseStruct());
      safeSetState(() {});
      _model.addToAnswers(VoteResponseStruct());
      safeSetState(() {});
      _model.addToAnswers(VoteResponseStruct());
      safeSetState(() {});
      _model.addToAnswers(VoteResponseStruct());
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
                                4.0, 0.0, 16.0, 8.0),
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
                                  'Моят ден',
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
                                  16.0, 0.0, 16.0, 0.0),
                              child: SingleChildScrollView(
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
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 0.0, 0.0, 12.0),
                                            child: Text(
                                              'Използвай плъзгачите, за да покажеш как се чувстваше през днешния ден.',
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
                                                      16.0, 16.0, 0.0, 16.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: Text(
                                                          'Колко енергичен и силен се чувстваше днес?',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      wrapWithModel(
                                                        model: _model
                                                            .energySliderModel,
                                                        updateCallback: () =>
                                                            safeSetState(() {}),
                                                        child:
                                                            ChildSliderMyCircleWidget(
                                                          type: 'day',
                                                          index: 0,
                                                          subtype: DayTypes
                                                              .energy.name,
                                                          updateAction: (item,
                                                              index) async {
                                                            _model
                                                                .updateAnswersAtIndex(
                                                              index!,
                                                              (_) => item!,
                                                            );
                                                            safeSetState(() {});
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .alternate,
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: Text(
                                                          'Как се справи с училищните си задачи днес?',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      wrapWithModel(
                                                        model: _model
                                                            .tasksSliderModel,
                                                        updateCallback: () =>
                                                            safeSetState(() {}),
                                                        child:
                                                            ChildSliderMyCircleWidget(
                                                          type: 'day',
                                                          index: 1,
                                                          subtype: DayTypes
                                                              .tasks.name,
                                                          updateAction: (item,
                                                              index) async {
                                                            _model
                                                                .updateAnswersAtIndex(
                                                              index!,
                                                              (_) => item!,
                                                            );
                                                            safeSetState(() {});
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .alternate,
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: Text(
                                                          'Колко уверен се чувстваше днес?',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      wrapWithModel(
                                                        model: _model
                                                            .confidenceSliderModel,
                                                        updateCallback: () =>
                                                            safeSetState(() {}),
                                                        child:
                                                            ChildSliderMyCircleWidget(
                                                          type: 'day',
                                                          index: 2,
                                                          subtype: DayTypes
                                                              .confidence.name,
                                                          updateAction: (item,
                                                              index) async {
                                                            _model
                                                                .updateAnswersAtIndex(
                                                              index!,
                                                              (_) => item!,
                                                            );
                                                            safeSetState(() {});
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .alternate,
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: Text(
                                                          'Колко добре спа снощи?',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      wrapWithModel(
                                                        model: _model
                                                            .sleepSliderModel,
                                                        updateCallback: () =>
                                                            safeSetState(() {}),
                                                        child:
                                                            ChildSliderMyCircleWidget(
                                                          type: 'day',
                                                          index: 3,
                                                          subtype: DayTypes
                                                              .sleep.name,
                                                          updateAction: (item,
                                                              index) async {
                                                            _model
                                                                .updateAnswersAtIndex(
                                                              index!,
                                                              (_) => item!,
                                                            );
                                                            safeSetState(() {});
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .alternate,
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: Text(
                                                          'Колко обичан се чувстваше днес?',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      wrapWithModel(
                                                        model: _model
                                                            .loveSliderModel,
                                                        updateCallback: () =>
                                                            safeSetState(() {}),
                                                        child:
                                                            ChildSliderMyCircleWidget(
                                                          type: 'day',
                                                          index: 4,
                                                          subtype: DayTypes
                                                              .love.name,
                                                          updateAction: (item,
                                                              index) async {
                                                            _model
                                                                .updateAnswersAtIndex(
                                                              index!,
                                                              (_) => item!,
                                                            );
                                                            safeSetState(() {});
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Divider(
                                                    thickness: 1.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .alternate,
                                                  ),
                                                  Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    0.0,
                                                                    0.0,
                                                                    16.0,
                                                                    0.0),
                                                        child: Text(
                                                          'Колко забавен беше денят ти?',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                      wrapWithModel(
                                                        model: _model
                                                            .funSliderModel,
                                                        updateCallback: () =>
                                                            safeSetState(() {}),
                                                        child:
                                                            ChildSliderMyCircleWidget(
                                                          type: 'day',
                                                          index: 5,
                                                          subtype:
                                                              DayTypes.fun.name,
                                                          updateAction: (item,
                                                              index) async {
                                                            _model
                                                                .updateAnswersAtIndex(
                                                              index!,
                                                              (_) => item!,
                                                            );
                                                            safeSetState(() {});
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 12.0, 0.0, 0.0),
                                            child: FFButtonWidget(
                                              onPressed: () async {
                                                var _shouldSetState = false;
                                                if (!((_model
                                                            .energySliderModel.sliderValueX !=
                                                        null) ||
                                                    (_model.tasksSliderModel
                                                            .sliderValueX !=
                                                        null) ||
                                                    (_model.confidenceSliderModel
                                                            .sliderValueX !=
                                                        null) ||
                                                    (_model.sleepSliderModel
                                                            .sliderValueX !=
                                                        null) ||
                                                    (_model.loveSliderModel
                                                            .sliderValueX !=
                                                        null) ||
                                                    (_model.funSliderModel
                                                            .sliderValueX !=
                                                        null))) {
                                                  await showDialog(
                                                    context: context,
                                                    builder:
                                                        (alertDialogContext) {
                                                      return AlertDialog(
                                                        title: Text('Моят ден'),
                                                        content: Text(
                                                            'Моля, отговори поне на един от въпросите, за да завършиш Моят ден!'),
                                                        actions: [
                                                          TextButton(
                                                            onPressed: () =>
                                                                Navigator.pop(
                                                                    alertDialogContext),
                                                            child: Text('Ok'),
                                                          ),
                                                        ],
                                                      );
                                                    },
                                                  );
                                                  if (_shouldSetState)
                                                    safeSetState(() {});
                                                  return;
                                                }
                                                for (int loop1Index = 0;
                                                    loop1Index <= 5;
                                                    loop1Index++) {
                                                  final currentLoop1Item =
                                                      _model
                                                          .answers[loop1Index];
                                                  if (currentLoop1Item.value >
                                                      0.0) {
                                                    await ChildReportsRecord
                                                        .collection
                                                        .doc()
                                                        .set(
                                                            createChildReportsRecordData(
                                                          dateCreated:
                                                              getCurrentTimestamp,
                                                          childRef:
                                                              currentUserReference,
                                                          type: currentLoop1Item
                                                              .type,
                                                          moodScore:
                                                              currentLoop1Item
                                                                  .value
                                                                  .toInt(),
                                                          subtype:
                                                              currentLoop1Item
                                                                  .subtype,
                                                        ));
                                                  }
                                                }
                                                if (functions.startOfDay(currentUserDocument
                                                                ?.childLastDayComplete !=
                                                            null
                                                        ? currentUserDocument!
                                                            .childLastDayComplete!
                                                        : getCurrentTimestamp) ==
                                                    functions.getYesterdayDate(
                                                        getCurrentTimestamp)) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...createUsersRecordData(
                                                      childDayStreakCount:
                                                          valueOrDefault(
                                                                  currentUserDocument
                                                                      ?.childDayStreakCount,
                                                                  0) +
                                                              1,
                                                      childLastDayComplete:
                                                          getCurrentTimestamp,
                                                    ),
                                                    ...mapToFirestore(
                                                      {
                                                        'child_dayTotalDays':
                                                            FieldValue
                                                                .increment(1),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  await currentUserReference!
                                                      .update(
                                                          createUsersRecordData(
                                                    childDayStreakCount: 1,
                                                    childLastDayComplete:
                                                        getCurrentTimestamp,
                                                    childDayTotalDays: 1,
                                                  ));
                                                }

                                                _model.queryBadgeDefs =
                                                    await queryBadgeDefinitionsRecordOnce(
                                                  queryBuilder:
                                                      (badgeDefinitionsRecord) =>
                                                          badgeDefinitionsRecord
                                                              .where(
                                                    'category',
                                                    isEqualTo: 'day',
                                                  ),
                                                );
                                                _shouldSetState = true;
                                                _model.claimedBadges =
                                                    await queryClaimedBadgesRecordOnce(
                                                  parent: currentUserReference,
                                                  queryBuilder:
                                                      (claimedBadgesRecord) =>
                                                          claimedBadgesRecord.whereIn(
                                                              'badgeRef',
                                                              _model
                                                                  .queryBadgeDefs
                                                                  ?.map((e) => e
                                                                      .reference)
                                                                  .toList()),
                                                );
                                                _shouldSetState = true;
                                                if (_model.queryBadgeDefs
                                                        ?.length !=
                                                    valueOrDefault<int>(
                                                      _model.claimedBadges
                                                          ?.length,
                                                      0,
                                                    )) {
                                                  unawaited(
                                                    () async {
                                                      try {
                                                        final result =
                                                            await FirebaseFunctions
                                                                .instance
                                                                .httpsCallable(
                                                                    'claimDayBadges')
                                                                .call({
                                                          "userId":
                                                              currentUserReference!
                                                                  .id,
                                                        });
                                                        _model.cloudFunctionx4z =
                                                            ClaimDayBadgesCloudFunctionCallResponse(
                                                          succeeded: true,
                                                        );
                                                      } on FirebaseFunctionsException catch (error) {
                                                        _model.cloudFunctionx4z =
                                                            ClaimDayBadgesCloudFunctionCallResponse(
                                                          errorCode: error.code,
                                                          succeeded: false,
                                                        );
                                                      }
                                                    }(),
                                                  );
                                                  _shouldSetState = true;
                                                }

                                                await TransactionsRecord
                                                    .collection
                                                    .doc()
                                                    .set(
                                                        createTransactionsRecordData(
                                                      dateCreated:
                                                          getCurrentTimestamp,
                                                      userRef:
                                                          currentUserReference,
                                                      amount: 10,
                                                      transactionType: 'credit',
                                                      source: 'myDay',
                                                    ));

                                                await currentUserReference!
                                                    .update({
                                                  ...mapToFirestore(
                                                    {
                                                      'child_currentPoints':
                                                          FieldValue.increment(
                                                              10),
                                                    },
                                                  ),
                                                });

                                                context.goNamed(
                                                  ChildHomeWidget.routeName,
                                                  extra: <String, dynamic>{
                                                    kTransitionInfoKey:
                                                        TransitionInfo(
                                                      hasTransition: true,
                                                      transitionType:
                                                          PageTransitionType
                                                              .fade,
                                                      duration: Duration(
                                                          milliseconds: 0),
                                                    ),
                                                  },
                                                );

                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    content: Text(
                                                      'Благодаря, че сподели за своя ден! Спечели +10 точки',
                                                      style: TextStyle(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                      ),
                                                    ),
                                                    duration: Duration(
                                                        milliseconds: 2000),
                                                    backgroundColor:
                                                        valueOrDefault<Color>(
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
                                                padding: EdgeInsets.all(8.0),
                                                iconAlignment:
                                                    IconAlignment.end,
                                                iconPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(
                                                            0.0, 0.0, 0.0, 0.0),
                                                color: valueOrDefault<Color>(
                                                  currentUserDocument
                                                      ?.childAccentColor,
                                                  FlutterFlowTheme.of(context)
                                                      .childDefault,
                                                ),
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .interTight(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .secondaryBackground,
                                                          fontSize: 14.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                elevation: 0.0,
                                                borderRadius:
                                                    BorderRadius.circular(16.0),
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
