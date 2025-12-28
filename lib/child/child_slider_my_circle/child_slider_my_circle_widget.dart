import '/auth/firebase_auth/auth_util.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'child_slider_my_circle_model.dart';
export 'child_slider_my_circle_model.dart';

class ChildSliderMyCircleWidget extends StatefulWidget {
  const ChildSliderMyCircleWidget({
    super.key,
    required this.type,
    required this.updateAction,
    required this.index,
    required this.subtype,
  });

  final String? type;
  final Future Function(VoteResponseStruct? item, int? index)? updateAction;
  final int? index;
  final String? subtype;

  @override
  State<ChildSliderMyCircleWidget> createState() =>
      _ChildSliderMyCircleWidgetState();
}

class _ChildSliderMyCircleWidgetState extends State<ChildSliderMyCircleWidget> {
  late ChildSliderMyCircleModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChildSliderMyCircleModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional(-1.0, 0.0),
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              width: 28.0,
              height: 28.0,
              child: Stack(
                alignment: AlignmentDirectional(0.0, 0.0),
                children: [
                  Container(
                    width: 28.0,
                    height: 28.0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    alignment: AlignmentDirectional(0.0, 0.0),
                  ),
                  Builder(
                    builder: (context) {
                      if (_model.sliderValue == 1.0) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(24.0),
                          child: Image.asset(
                            'assets/images/vnimc_1.png',
                            fit: BoxFit.cover,
                          ),
                        );
                      } else if (_model.sliderValue == 2.0) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(24.0),
                          child: Image.asset(
                            'assets/images/49svh_2.png',
                            fit: BoxFit.cover,
                          ),
                        );
                      } else if (_model.sliderValue == 3.0) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(24.0),
                          child: Image.asset(
                            'assets/images/3a9k2_3.png',
                            fit: BoxFit.cover,
                          ),
                        );
                      } else if (_model.sliderValue == 4.0) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(24.0),
                          child: Image.asset(
                            'assets/images/fijek_4.png',
                            fit: BoxFit.cover,
                          ),
                        );
                      } else if (_model.sliderValue == 5.0) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(24.0),
                          child: Image.asset(
                            'assets/images/2emqy_5.png',
                            fit: BoxFit.cover,
                          ),
                        );
                      } else if (_model.sliderValue == 6.0) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(24.0),
                          child: Image.asset(
                            'assets/images/dfjsb_6.png',
                            fit: BoxFit.cover,
                          ),
                        );
                      } else {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(24.0),
                          child: Image.asset(
                            'assets/images/x7hc1_7.png',
                            fit: BoxFit.cover,
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
          child: Stack(
            alignment: AlignmentDirectional(0.0, 1.0),
            children: [
              AuthUserStreamWidget(
                builder: (context) => Container(
                  width: double.infinity,
                  child: Slider(
                    activeColor: _model.sliderValueX == null
                        ? FlutterFlowTheme.of(context).alternate
                        : valueOrDefault<Color>(
                            currentUserDocument?.childAccentColor,
                            FlutterFlowTheme.of(context).childDefault,
                          ),
                    inactiveColor: FlutterFlowTheme.of(context).alternate,
                    min: 1.0,
                    max: 7.0,
                    value: _model.sliderValue ??= 4.0,
                    onChanged: (newValue) async {
                      newValue = double.parse(newValue.toStringAsFixed(0));
                      safeSetState(() => _model.sliderValue = newValue);
                      _model.sliderValueX = _model.sliderValue;
                      safeSetState(() {});
                      await widget.updateAction?.call(
                        VoteResponseStruct(
                          type: widget.type,
                          value: _model.sliderValueX,
                          subtype: widget.subtype,
                        ),
                        widget.index,
                      );
                    },
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      valueOrDefault<String>(
                        (widget.subtype == DayTypes.energy.name) ||
                                (widget.subtype == DayTypes.confidence.name) ||
                                (widget.subtype == DayTypes.love.name) ||
                                (widget.subtype == DayTypes.fun.name)
                            ? 'Никак'
                            : 'Зле',
                        'Зле',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                    Text(
                      valueOrDefault<String>(
                        widget.subtype,
                        'NA',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                    Text(
                      valueOrDefault<String>(
                        () {
                          if ((widget.subtype == DayTypes.energy.name) ||
                              (widget.subtype == DayTypes.confidence.name) ||
                              (widget.subtype == DayTypes.love.name) ||
                              (widget.subtype == DayTypes.fun.name)) {
                            return 'Много';
                          } else if ((widget.subtype == DayTypes.tasks.name) ||
                              (widget.subtype == DayTypes.sleep.name)) {
                            return 'Супер';
                          } else {
                            return 'Отлично';
                          }
                        }(),
                        'Отлично',
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            fontSize: 12.0,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
