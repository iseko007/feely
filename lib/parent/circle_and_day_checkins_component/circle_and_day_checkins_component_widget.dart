import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/parent/circle_nday_mood_comp/circle_nday_mood_comp_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'circle_and_day_checkins_component_model.dart';
export 'circle_and_day_checkins_component_model.dart';

class CircleAndDayCheckinsComponentWidget extends StatefulWidget {
  const CircleAndDayCheckinsComponentWidget({
    super.key,
    required this.childRef,
    required this.childName,
  });

  final DocumentReference? childRef;
  final String? childName;

  @override
  State<CircleAndDayCheckinsComponentWidget> createState() =>
      _CircleAndDayCheckinsComponentWidgetState();
}

class _CircleAndDayCheckinsComponentWidgetState
    extends State<CircleAndDayCheckinsComponentWidget> {
  late CircleAndDayCheckinsComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CircleAndDayCheckinsComponentModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.date = getCurrentTimestamp;
      safeSetState(() {});
      _model.queryReports = await queryChildReportsRecordOnce(
        queryBuilder: (childReportsRecord) => childReportsRecord
            .where(
              'childRef',
              isEqualTo: widget.childRef,
            )
            .whereIn('type', _model.types)
            .where(
              'dateCreated',
              isGreaterThanOrEqualTo: functions.startOfDay(_model.date!),
            )
            .where(
              'dateCreated',
              isLessThan: functions.startOfNextDay(_model.date!),
            ),
      );
      _model.reportFirstThree = _model.queryReports!
          .sortedList(keyOf: (e) => e.moodScore, desc: true)
          .take(3)
          .toList()
          .toList()
          .cast<ChildReportsRecord>();
      _model.reportLastSeven = _model.queryReports!
          .where((e) =>
              (_model.queryReports!
                      .sortedList(keyOf: (e) => e.moodScore, desc: true)
                      .take(3)
                      .toList()
                      .map((e) => e.reference.id)
                      .toList()
                      .toList())
                  .contains(e.reference.id) ==
              false)
          .toList()
          .toList()
          .cast<ChildReportsRecord>();
      safeSetState(() {});
    });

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
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).alternate,
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Моят ден и Моят кръг',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        fontSize: 18.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
                FFButtonWidget(
                  onPressed: () async {
                    final _datePickedDate = await showDatePicker(
                      context: context,
                      barrierDismissible: false,
                      initialDate: (_model.date ?? DateTime.now()),
                      firstDate: DateTime(1900),
                      lastDate: (getCurrentTimestamp ?? DateTime(2050)),
                      builder: (context, child) {
                        return wrapInMaterialDatePickerTheme(
                          context,
                          child!,
                          headerBackgroundColor:
                              FlutterFlowTheme.of(context).primary,
                          headerForegroundColor:
                              FlutterFlowTheme.of(context).info,
                          headerTextStyle: FlutterFlowTheme.of(context)
                              .headlineLarge
                              .override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .fontStyle,
                                ),
                                fontSize: 32.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineLarge
                                    .fontStyle,
                              ),
                          pickerBackgroundColor:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          pickerForegroundColor:
                              FlutterFlowTheme.of(context).primaryText,
                          selectedDateTimeBackgroundColor:
                              FlutterFlowTheme.of(context).primary,
                          selectedDateTimeForegroundColor:
                              FlutterFlowTheme.of(context).info,
                          actionButtonForegroundColor:
                              FlutterFlowTheme.of(context).primaryText,
                          iconSize: 24.0,
                        );
                      },
                    );

                    if (_datePickedDate != null) {
                      safeSetState(() {
                        _model.datePicked = DateTime(
                          _datePickedDate.year,
                          _datePickedDate.month,
                          _datePickedDate.day,
                        );
                      });
                    } else if (_model.datePicked != null) {
                      safeSetState(() {
                        _model.datePicked = _model.date;
                      });
                    }
                    if (_model.datePicked == null) {
                      _model.date = getCurrentTimestamp;
                      safeSetState(() {});
                    } else {
                      _model.date = _model.datePicked;
                      safeSetState(() {});
                    }

                    _model.queryReportsUpdate =
                        await queryChildReportsRecordOnce(
                      queryBuilder: (childReportsRecord) => childReportsRecord
                          .where(
                            'childRef',
                            isEqualTo: widget.childRef,
                          )
                          .whereIn('type', _model.types)
                          .where(
                            'dateCreated',
                            isGreaterThanOrEqualTo:
                                functions.startOfDay(_model.date!),
                          )
                          .where(
                            'dateCreated',
                            isLessThan: functions.startOfNextDay(_model.date!),
                          ),
                    );
                    _model.reportFirstThree = _model.queryReportsUpdate!
                        .sortedList(keyOf: (e) => e.moodScore, desc: true)
                        .take(3)
                        .toList()
                        .cast<ChildReportsRecord>();
                    _model.reportLastSeven = _model.queryReportsUpdate!
                        .where((e) =>
                            (_model.queryReportsUpdate!
                                    .sortedList(
                                        keyOf: (e) => e.moodScore, desc: true)
                                    .take(3)
                                    .toList()
                                    .map((e) => e.reference.id)
                                    .toList())
                                .contains(e.reference.id) ==
                            false)
                        .toList()
                        .cast<ChildReportsRecord>();
                    _model.showAll = false;
                    safeSetState(() {});

                    safeSetState(() {});
                  },
                  text: dateTimeFormat(
                    "d/M",
                    _model.date,
                    locale: FFLocalizations.of(context).languageCode,
                  ),
                  icon: Icon(
                    Icons.calendar_today,
                    size: 14.0,
                  ),
                  options: FFButtonOptions(
                    height: 30.0,
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    iconColor: FlutterFlowTheme.of(context).secondaryText,
                    color: Color(0x004B39EF),
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          fontSize: 14.0,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    elevation: 0.0,
                    borderSide: BorderSide(
                      color: FlutterFlowTheme.of(context).alternate,
                    ),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
              ].divide(SizedBox(width: 16.0)),
            ),
            Text(
              '${valueOrDefault<String>(
                (valueOrDefault<int>(
                          _model.reportFirstThree.length,
                          0,
                        ) +
                        valueOrDefault<int>(
                          _model.reportLastSeven.length,
                          0,
                        ))
                    .toString(),
                '0',
              )}/10 завършени',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).secondaryText,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
            if (!(_model.reportFirstThree.isNotEmpty))
              Container(
                decoration: BoxDecoration(
                  color: Color(0x4DE0E3E7),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Icon(
                                Icons.edit_note_sharp,
                                color: FlutterFlowTheme.of(context).primaryText,
                                size: 36.0,
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 8.0, 0.0, 0.0),
                                child: Text(
                                  'Няма отговори за този ден',
                                  textAlign: TextAlign.center,
                                  style: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 4.0, 0.0, 0.0),
                                child: Text(
                                  '${valueOrDefault<String>(
                                    widget.childName,
                                    'Детето',
                                  )} не е отговорило на нито един въпрос този ден',
                                  textAlign: TextAlign.center,
                                  style: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .override(
                                        font: GoogleFonts.inter(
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
                                            .primaryText,
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            if (_model.reportFirstThree.isNotEmpty)
              Container(
                decoration: BoxDecoration(
                  color: Color(0x4DE0E3E7),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Builder(
                        builder: (context) {
                          final reportsFirstThree =
                              _model.reportFirstThree.toList();

                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(reportsFirstThree.length,
                                (reportsFirstThreeIndex) {
                              final reportsFirstThreeItem =
                                  reportsFirstThree[reportsFirstThreeIndex];
                              return Builder(
                                builder: (context) {
                                  final staticTypes = functions
                                      .appendListStrings(
                                          CircleTypes.values
                                              .map((e) => e.name)
                                              .toList(),
                                          DayTypes.values
                                              .map((e) => e.name)
                                              .toList())
                                      .toList();

                                  return Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: List.generate(staticTypes.length,
                                        (staticTypesIndex) {
                                      final staticTypesItem =
                                          staticTypes[staticTypesIndex];
                                      return Visibility(
                                        visible:
                                            reportsFirstThreeItem.subtype ==
                                                staticTypesItem,
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            wrapWithModel(
                                              model: _model
                                                  .circleNdayMoodCompModels1
                                                  .getModel(
                                                reportsFirstThreeItem
                                                    .reference.id,
                                                staticTypesIndex,
                                              ),
                                              updateCallback: () =>
                                                  safeSetState(() {}),
                                              child: CircleNdayMoodCompWidget(
                                                key: Key(
                                                  'Keyt6g_${reportsFirstThreeItem.reference.id}',
                                                ),
                                                name: functions
                                                    .getBulgarianSubtypeLabel(
                                                        staticTypesItem)!,
                                                score: reportsFirstThreeItem
                                                    .moodScore,
                                              ),
                                            ),
                                            if (((reportsFirstThreeIndex == 0) && (_model.reportFirstThree.length > 1)) ||
                                                ((reportsFirstThreeIndex ==
                                                        1) &&
                                                    (_model.reportFirstThree
                                                            .length >
                                                        2)) ||
                                                ((reportsFirstThreeIndex ==
                                                        2) &&
                                                    (_model.reportLastSeven
                                                        .isNotEmpty)))
                                              Divider(
                                                thickness: 1.0,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                              ),
                                          ],
                                        ),
                                      );
                                    }),
                                  );
                                },
                              );
                            }).divide(SizedBox(height: 4.0)),
                          );
                        },
                      ),
                      if ((_model.showAll == false) &&
                          (_model.reportLastSeven.length > 0))
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 8.0, 16.0, 0.0),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              _model.showAll = true;
                              safeSetState(() {});
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Покажи още ${valueOrDefault<String>(
                                    _model.reportLastSeven.length.toString(),
                                    '0',
                                  )}',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                                Icon(
                                  Icons.keyboard_arrow_down,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  size: 18.0,
                                ),
                              ].divide(SizedBox(width: 16.0)),
                            ),
                          ),
                        ),
                      if (_model.showAll)
                        Builder(
                          builder: (context) {
                            final reportsLastSix = _model.reportLastSeven
                                .sortedList(
                                    keyOf: (e) => e.moodScore, desc: true)
                                .toList();

                            return Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(reportsLastSix.length,
                                  (reportsLastSixIndex) {
                                final reportsLastSixItem =
                                    reportsLastSix[reportsLastSixIndex];
                                return Builder(
                                  builder: (context) {
                                    final staticTypes = functions
                                        .appendListStrings(
                                            CircleTypes.values
                                                .map((e) => e.name)
                                                .toList(),
                                            DayTypes.values
                                                .map((e) => e.name)
                                                .toList())
                                        .toList();

                                    return Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children:
                                          List.generate(staticTypes.length,
                                              (staticTypesIndex) {
                                        final staticTypesItem =
                                            staticTypes[staticTypesIndex];
                                        return Visibility(
                                          visible: reportsLastSixItem.subtype ==
                                              staticTypesItem,
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              wrapWithModel(
                                                model: _model
                                                    .circleNdayMoodCompModels2
                                                    .getModel(
                                                  reportsLastSixItem
                                                      .reference.id,
                                                  staticTypesIndex,
                                                ),
                                                updateCallback: () =>
                                                    safeSetState(() {}),
                                                child: CircleNdayMoodCompWidget(
                                                  key: Key(
                                                    'Keybnm_${reportsLastSixItem.reference.id}',
                                                  ),
                                                  name: functions
                                                      .getBulgarianSubtypeLabel(
                                                          staticTypesItem)!,
                                                  score: reportsLastSixItem
                                                      .moodScore,
                                                ),
                                              ),
                                              Divider(
                                                thickness: 1.0,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                              ),
                                            ],
                                          ),
                                        );
                                      }),
                                    );
                                  },
                                );
                              }).divide(SizedBox(height: 4.0)),
                            );
                          },
                        ),
                      if (_model.showAll)
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 8.0, 16.0, 0.0),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              _model.showAll = false;
                              safeSetState(() {});
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.keyboard_arrow_up,
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  size: 18.0,
                                ),
                                Text(
                                  'Покажи по-малко',
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(width: 4.0)),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
          ].divide(SizedBox(height: 8.0)),
        ),
      ),
    );
  }
}
