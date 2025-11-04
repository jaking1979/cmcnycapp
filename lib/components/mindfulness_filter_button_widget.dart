import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'mindfulness_filter_button_model.dart';
export 'mindfulness_filter_button_model.dart';

class MindfulnessFilterButtonWidget extends StatefulWidget {
  const MindfulnessFilterButtonWidget({super.key});

  @override
  State<MindfulnessFilterButtonWidget> createState() =>
      _MindfulnessFilterButtonWidgetState();
}

class _MindfulnessFilterButtonWidgetState
    extends State<MindfulnessFilterButtonWidget> {
  late MindfulnessFilterButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MindfulnessFilterButtonModel());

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
      width: 100.0,
      height: 100.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
    );
  }
}
