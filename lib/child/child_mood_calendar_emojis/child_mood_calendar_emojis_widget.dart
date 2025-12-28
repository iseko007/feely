import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'child_mood_calendar_emojis_model.dart';
export 'child_mood_calendar_emojis_model.dart';

class ChildMoodCalendarEmojisWidget extends StatefulWidget {
  const ChildMoodCalendarEmojisWidget({
    super.key,
    required this.scores,
  });

  final List<int>? scores;

  @override
  State<ChildMoodCalendarEmojisWidget> createState() =>
      _ChildMoodCalendarEmojisWidgetState();
}

class _ChildMoodCalendarEmojisWidgetState
    extends State<ChildMoodCalendarEmojisWidget> {
  late ChildMoodCalendarEmojisModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChildMoodCalendarEmojisModel());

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
        color: FlutterFlowTheme.of(context).secondaryBackground,
        shape: BoxShape.circle,
      ),
      child: Stack(
        alignment: AlignmentDirectional(0.0, 0.0),
        children: [
          AuthUserStreamWidget(
            builder: (context) => CircularPercentIndicator(
              percent:
                  (widget.scores != null && (widget.scores)!.isNotEmpty) !=
                          null
                      ? valueOrDefault<double>(
                          functions.calculateMoodScoreProgress(
                              widget.scores?.toList(), widget.scores!.length),
                          0.0,
                        )
                      : 0.0,
              radius: 20.0,
              lineWidth: 2.5,
              animation: true,
              animateFromLastPercent: true,
              progressColor: currentUserDocument?.childAccentColor,
              backgroundColor: FlutterFlowTheme.of(context).alternate,
            ),
          ),
          Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Builder(
              builder: (context) {
                if (functions.calculateMoodScore(widget.scores?.toList()) <
                    1.0) {
                  return Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Text(
                      '?',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            fontSize: 22.0,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  );
                } else if ((functions
                            .calculateMoodScore(widget.scores?.toList()) <
                        3.5) &&
                    (functions.calculateMoodScore(widget.scores?.toList()) >=
                        1.0)) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(48.0),
                    child: Image.asset(
                      'assets/images/49svh_2.png',
                      width: 25.0,
                      height: 25.0,
                      fit: BoxFit.cover,
                    ),
                  );
                } else if ((functions
                            .calculateMoodScore(widget.scores?.toList()) <
                        4.5) &&
                    (functions.calculateMoodScore(widget.scores?.toList()) >=
                        3.5)) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(48.0),
                    child: Image.asset(
                      'assets/images/fijek_4.png',
                      width: 25.0,
                      height: 25.0,
                      fit: BoxFit.cover,
                    ),
                  );
                } else {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(48.0),
                    child: Image.asset(
                      'assets/images/dfjsb_6.png',
                      width: 25.0,
                      height: 25.0,
                      fit: BoxFit.cover,
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
