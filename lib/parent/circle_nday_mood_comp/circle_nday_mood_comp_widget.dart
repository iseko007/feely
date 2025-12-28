import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'circle_nday_mood_comp_model.dart';
export 'circle_nday_mood_comp_model.dart';

class CircleNdayMoodCompWidget extends StatefulWidget {
  const CircleNdayMoodCompWidget({
    super.key,
    required this.name,
    required this.score,
  });

  final String? name;
  final int? score;

  @override
  State<CircleNdayMoodCompWidget> createState() =>
      _CircleNdayMoodCompWidgetState();
}

class _CircleNdayMoodCompWidgetState extends State<CircleNdayMoodCompWidget> {
  late CircleNdayMoodCompModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CircleNdayMoodCompModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 8.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            valueOrDefault<String>(
              widget.name,
              'N/A',
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  fontSize: 16.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w600,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              if (widget.score! > 0)
                Text(
                  valueOrDefault<String>(
                    widget.score?.toString(),
                    '0',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: () {
                          if (widget.score! > 5) {
                            return Color(0xFF58C460);
                          } else if (widget.score! < 3) {
                            return Color(0xFFF04544);
                          } else {
                            return Color(0xFFF59E0B);
                          }
                        }(),
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              if (widget.score == 0)
                Text(
                  valueOrDefault<String>(
                    widget.score?.toString(),
                    '0',
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).secondaryText,
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              if (widget.score! > 0)
                Builder(
                  builder: (context) {
                    if (widget.score! > 5) {
                      return FaIcon(
                        FontAwesomeIcons.smile,
                        color: Color(0xFF58C460),
                        size: 20.0,
                      );
                    } else if (widget.score! < 3) {
                      return FaIcon(
                        FontAwesomeIcons.frown,
                        color: FlutterFlowTheme.of(context).error,
                        size: 20.0,
                      );
                    } else {
                      return FaIcon(
                        FontAwesomeIcons.meh,
                        color: Color(0xFFF59E0B),
                        size: 20.0,
                      );
                    }
                  },
                ),
              if (widget.score == 0)
                Container(
                  width: 25.0,
                  height: 25.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).alternate,
                      width: 2.0,
                    ),
                  ),
                  child: Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Icon(
                      Icons.question_mark,
                      color: FlutterFlowTheme.of(context).secondaryText,
                      size: 14.0,
                    ),
                  ),
                ),
            ].divide(SizedBox(width: 4.0)),
          ),
        ],
      ),
    );
  }
}
