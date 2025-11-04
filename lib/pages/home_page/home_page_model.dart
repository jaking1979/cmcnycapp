import '/components/dashboard_card_admin_widget.dart';
import '/components/dashboard_card_coping_widget.dart';
import '/components/dashboard_card_journal_widget.dart';
import '/components/dashboard_card_meetings_widget.dart';
import '/components/dashboard_card_mindfulness_widget.dart';
import '/components/dashboard_card_therapist_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for DashboardCard_mindfulness component.
  late DashboardCardMindfulnessModel dashboardCardMindfulnessModel;
  // Model for DashboardCard_coping component.
  late DashboardCardCopingModel dashboardCardCopingModel;
  // Model for DashboardCard_journal component.
  late DashboardCardJournalModel dashboardCardJournalModel;
  // Model for DashboardCard_meetings component.
  late DashboardCardMeetingsModel dashboardCardMeetingsModel;
  // Model for DashboardCard_therapist component.
  late DashboardCardTherapistModel dashboardCardTherapistModel;
  // Model for DashboardCard_admin component.
  late DashboardCardAdminModel dashboardCardAdminModel;

  @override
  void initState(BuildContext context) {
    dashboardCardMindfulnessModel =
        createModel(context, () => DashboardCardMindfulnessModel());
    dashboardCardCopingModel =
        createModel(context, () => DashboardCardCopingModel());
    dashboardCardJournalModel =
        createModel(context, () => DashboardCardJournalModel());
    dashboardCardMeetingsModel =
        createModel(context, () => DashboardCardMeetingsModel());
    dashboardCardTherapistModel =
        createModel(context, () => DashboardCardTherapistModel());
    dashboardCardAdminModel =
        createModel(context, () => DashboardCardAdminModel());
  }

  @override
  void dispose() {
    dashboardCardMindfulnessModel.dispose();
    dashboardCardCopingModel.dispose();
    dashboardCardJournalModel.dispose();
    dashboardCardMeetingsModel.dispose();
    dashboardCardTherapistModel.dispose();
    dashboardCardAdminModel.dispose();
  }
}
