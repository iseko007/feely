import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'daily_checkins_mood_container_component_model.dart';
export 'daily_checkins_mood_container_component_model.dart';

class DailyCheckinsMoodContainerComponentWidget extends StatefulWidget {
  const DailyCheckinsMoodContainerComponentWidget({
    super.key,
    this.date,
    this.moodScore,
  });

  final DateTime? date;
  final int? moodScore;

  @override
  State<DailyCheckinsMoodContainerComponentWidget> createState() =>
      _DailyCheckinsMoodContainerComponentWidgetState();
}

class _DailyCheckinsMoodContainerComponentWidgetState
    extends State<DailyCheckinsMoodContainerComponentWidget> {
  late DailyCheckinsMoodContainerComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model =
        createModel(context, () => DailyCheckinsMoodContainerComponentModel());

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
      height: 85.0,
      decoration: BoxDecoration(
        color: Color(0x4DE0E3E7),
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              valueOrDefault<String>(
                dateTimeFormat(
                  "Hm",
                  widget.date,
                  locale: FFLocalizations.of(context).languageCode,
                ),
                'N/A',
              ),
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
            Builder(
              builder: (context) {
                if (widget.moodScore! > 5) {
                  return FaIcon(
                    FontAwesomeIcons.smile,
                    color: Color(0xFF58C460),
                    size: 18.0,
                  );
                } else if (widget.moodScore! < 3) {
                  return FaIcon(
                    FontAwesomeIcons.frown,
                    color: FlutterFlowTheme.of(context).error,
                    size: 18.0,
                  );
                } else {
                  return FaIcon(
                    FontAwesomeIcons.meh,
                    color: Color(0xFFF59E0B),
                    size: 18.0,
                  );
                }
              },
            ),
            Text(
              '${valueOrDefault<String>(
                widget.moodScore?.toString(),
                '0',
              )}/7',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w600,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
          ].divide(SizedBox(height: 4.0)),
        ),
      ),
    );
  }
}
