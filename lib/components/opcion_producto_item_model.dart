import '/flutter_flow/flutter_flow_util.dart';
import 'opcion_producto_item_widget.dart' show OpcionProductoItemWidget;
import 'package:flutter/material.dart';

class OpcionProductoItemModel
    extends FlutterFlowModel<OpcionProductoItemWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for Switch widget.
  bool? switchValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
