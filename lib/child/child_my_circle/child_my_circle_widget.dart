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
import 'child_my_circle_model.dart';
export 'child_my_circle_model.dart';

class ChildMyCircleWidget extends StatefulWidget {
  const ChildMyCircleWidget({super.key});

  static String routeName = 'childMyCircle';
  static String routePath = '/childMyCircle';

  @override
  State<ChildMyCircleWidget> createState() => _ChildMyCircleWidgetState();
}

class _ChildMyCircleWidgetState extends State<ChildMyCircleWidget> {
  late ChildMyCircleModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChildMyCircleModel());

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
                                  'Моят кръг',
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
                                              'Използвай плъзгачите, за да покажеш как се чувстваш спрямо хората и местата в живота си.',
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
                                                          'Как се чувстваш спрямо приятелите си?',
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
                                                            .friendsSliderModel,
                                                        updateCallback: () =>
                                                            safeSetState(() {}),
                                                        child:
                                                            ChildSliderMyCircleWidget(
                                                          type: 'circle',
                                                          index: 1,
                                                          subtype: CircleTypes
                                                              .friends.name,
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
                                                          'Как се чувстваш спрямо учителите си?',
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
                                                            .schoolSliderModel,
                                                        updateCallback: () =>
                                                            safeSetState(() {}),
                                                        child:
                                                            ChildSliderMyCircleWidget(
                                                          type: 'circle',
                                                          index: 2,
                                                          subtype: CircleTypes
                                                              .teachers.name,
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
                                                          'Как се чувстваш спрямо съучениците си?',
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
                                                            .teachersSliderModel,
                                                        updateCallback: () =>
                                                            safeSetState(() {}),
                                                        child:
                                                            ChildSliderMyCircleWidget(
                                                          type: 'circle',
                                                          index: 3,
                                                          subtype: CircleTypes
                                                              .classmates.name,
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
                                                          'Как се чувстваш спрямо семейството си?',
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
                                                            .familySliderModel,
                                                        updateCallback: () =>
                                                            safeSetState(() {}),
                                                        child:
                                                            ChildSliderMyCircleWidget(
                                                          type: 'circle',
                                                          index: 0,
                                                          subtype: CircleTypes
                                                              .family.name,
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
                                                if (!((_model.familySliderModel
                                                            .sliderValueX !=
                                                        null) ||
                                                    (_model.friendsSliderModel
                                                            .sliderValueX !=
                                                        null) ||
                                                    (_model.schoolSliderModel
                                                            .sliderValueX !=
                                                        null) ||
                                                    (_model.teachersSliderModel
                                                            .sliderValueX !=
                                                        null))) {
                                                  await showDialog(
                                                    context: context,
                                                    builder:
                                                        (alertDialogContext) {
                                                      return AlertDialog(
                                                        title:
                                                            Text('Моят кръг'),
                                                        content: Text(
                                                            'Моля, отговори поне на един от въпросите, за да завършиш Моят кръг!'),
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
                                                    loop1Index <= 3;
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
                                                                ?.childLastCircleComplete !=
                                                            null
                                                        ? currentUserDocument!
                                                            .childLastCircleComplete!
                                                        : getCurrentTimestamp) ==
                                                    functions.getYesterdayDate(
                                                        getCurrentTimestamp)) {
                                                  await currentUserReference!
                                                      .update({
                                                    ...createUsersRecordData(
                                                      childCircleStreakCount:
                                                          valueOrDefault(
                                                                  currentUserDocument
                                                                      ?.childCircleStreakCount,
                                                                  0) +
                                                              1,
                                                      childLastCircleComplete:
                                                          getCurrentTimestamp,
                                                    ),
                                                    ...mapToFirestore(
                                                      {
                                                        'child_circleTotalDays':
                                                            FieldValue
                                                                .increment(1),
                                                      },
                                                    ),
                                                  });
                                                } else {
                                                  await currentUserReference!
                                                      .update(
                                                          createUsersRecordData(
                                                    childCircleStreakCount: 1,
                                                    childLastCircleComplete:
                                                        getCurrentTimestamp,
                                                    childCircleTotalDays: 1,
                                                  ));
                                                }

                                                _model.queryBadgeDefs =
                                                    await queryBadgeDefinitionsRecordOnce(
                                                  queryBuilder:
                                                      (badgeDefinitionsRecord) =>
                                                          badgeDefinitionsRecord
                                                              .where(
                                                    'category',
                                                    isEqualTo: 'circle',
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
                                                                    'claimCircleBadges')
                                                                .call({
                                                          "userId":
                                                              currentUserReference!
                                                                  .id,
                                                        });
                                                        _model.cloudFunctionx4z =
                                                            ClaimCircleBadgesCloudFunctionCallResponse(
                                                          succeeded: true,
                                                        );
                                                      } on FirebaseFunctionsException catch (error) {
                                                        _model.cloudFunctionx4z =
                                                            ClaimCircleBadgesCloudFunctionCallResponse(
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
                                                      source: 'myCircle',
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
                                                      'Благодаря, че сподели за своя кръг! Спечели +10 точки',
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
