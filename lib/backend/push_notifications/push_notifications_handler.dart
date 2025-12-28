import 'dart:async';

import 'serialization_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          child: Center(
            child: Image.asset(
              'assets/images/Untitled_(1024_x_1024_px)_(2).png',
              width: 200.0,
              fit: BoxFit.fitWidth,
            ),
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'HomePage': ParameterData.none(),
  'onboardingNotificationSettings': ParameterData.none(),
  'childMyCircle': ParameterData.none(),
  'parentHome': ParameterData.none(),
  'childMyRewards': ParameterData.none(),
  'Authorization': (data) async => ParameterData(
        allParams: {
          'isLoginParam': getParameter<bool>(data, 'isLoginParam'),
        },
      ),
  'parentOnboarding': ParameterData.none(),
  'childActivities': ParameterData.none(),
  'routerPage': ParameterData.none(),
  'childMoodCheckin': (data) async => ParameterData(
        allParams: {
          'passedDate': getParameter<DateTime>(data, 'passedDate'),
        },
      ),
  'childRouter': (data) async => ParameterData(
        allParams: {
          'ref': getParameter<String>(data, 'ref'),
          'code': getParameter<String>(data, 'code'),
        },
      ),
  'childLogin': ParameterData.none(),
  'addChild': ParameterData.none(),
  'childHome': (data) async => ParameterData(
        allParams: {
          'moodCompletedDate':
              getParameter<DateTime>(data, 'moodCompletedDate'),
        },
      ),
  'childOnboarding': ParameterData.none(),
  'childMyDay': ParameterData.none(),
  'parentDashboard': (data) async => ParameterData(
        allParams: {
          'childRef': getParameter<DocumentReference>(data, 'childRef'),
          'childName': getParameter<String>(data, 'childName'),
          'childOnboardingDone':
              getParameter<bool>(data, 'childOnboardingDone'),
        },
      ),
  'parentRewards': ParameterData.none(),
  'childAllRewards': (data) async => ParameterData(
        allParams: {
          'showClaimed': getParameter<bool>(data, 'showClaimed'),
        },
      ),
  'parentAllRewards': (data) async => ParameterData(
        allParams: {
          'childRef': getParameter<DocumentReference>(data, 'childRef'),
          'showClaimed': getParameter<bool>(data, 'showClaimed'),
        },
      ),
  'parentProfile': ParameterData.none(),
  'childProfile': ParameterData.none(),
  'admin_ArticlesMainPage': ParameterData.none(),
  'parent_ArticlePage': ParameterData.none(),
  'admin_AddArticlePage': ParameterData.none(),
  'admin_EditArticlePage': (data) async => ParameterData(
        allParams: {
          'articleRef': getParameter<DocumentReference>(data, 'articleRef'),
        },
      ),
  'parent_ViewSingleArticlePage': (data) async => ParameterData(
        allParams: {
          'article': await getDocumentParameter<ArticlesRecord>(
              data, 'article', ArticlesRecord.fromSnapshot),
        },
      ),
  'child_ArticlePage': ParameterData.none(),
  'child_ViewSingleArticlePage': (data) async => ParameterData(
        allParams: {
          'article': await getDocumentParameter<ArticlesRecord>(
              data, 'article', ArticlesRecord.fromSnapshot),
        },
      ),
  'paywallNew': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
