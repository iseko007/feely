import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'child_router_model.dart';
export 'child_router_model.dart';

class ChildRouterWidget extends StatefulWidget {
  const ChildRouterWidget({
    super.key,
    this.ref,
    this.code,
  });

  final String? ref;
  final String? code;

  static String routeName = 'childRouter';
  static String routePath = '/childRouter';

  @override
  State<ChildRouterWidget> createState() => _ChildRouterWidgetState();
}

class _ChildRouterWidgetState extends State<ChildRouterWidget> {
  late ChildRouterModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChildRouterModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if ((widget.ref != null && widget.ref != '') &&
          (widget.code != null && widget.code != '')) {
        GoRouter.of(context).prepareAuthEvent();

        final user = await authManager.signInWithEmail(
          context,
          '${widget.ref}@kids.erap',
          widget.code!,
        );
        if (user == null) {
          return;
        }

        if ((valueOrDefault<bool>(
                    currentUserDocument?.childOnboardingDone, false) ==
                null) ||
            (valueOrDefault<bool>(
                    currentUserDocument?.childOnboardingDone, false) ==
                false)) {
          context.goNamedAuth(
            ChildOnboardingWidget.routeName,
            context.mounted,
            extra: <String, dynamic>{
              kTransitionInfoKey: TransitionInfo(
                hasTransition: true,
                transitionType: PageTransitionType.fade,
                duration: Duration(milliseconds: 0),
              ),
            },
          );
        } else {
          context.goNamedAuth(
            ChildHomeWidget.routeName,
            context.mounted,
            extra: <String, dynamic>{
              kTransitionInfoKey: TransitionInfo(
                hasTransition: true,
                transitionType: PageTransitionType.fade,
                duration: Duration(milliseconds: 0),
              ),
            },
          );
        }
      } else {
        await showDialog(
          context: context,
          builder: (alertDialogContext) {
            return AlertDialog(
              title: Text('Невалидни данни за вход'),
              content: Text(
                  'Въведени са невалидни данни за вход, моля свържете се с info@myfeely.com'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(alertDialogContext),
                  child: Text('Ok'),
                ),
              ],
            );
          },
        );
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
        body: Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          height: MediaQuery.sizeOf(context).height * 1.0,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFDE1D3), Color(0xFFE5DEFF), Color(0xFFD3E4FD)],
              stops: [0.0, 0.6, 1.0],
              begin: AlignmentDirectional(-1.0, -0.34),
              end: AlignmentDirectional(1.0, 0.34),
            ),
          ),
        ),
      ),
    );
  }
}
