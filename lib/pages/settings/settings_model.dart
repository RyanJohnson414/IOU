import '/components/section_header/section_header_widget.dart';
import '/components/settings_item/settings_item_widget.dart';
import '/components/switch_component/switch_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'settings_widget.dart' show SettingsWidget;
import 'package:flutter/material.dart';

class SettingsModel extends FlutterFlowModel<SettingsWidget> {
  ///  Local state fields for this page.

  String? profilePicture;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_profilePicture = false;
  FFUploadedFile uploadedLocalFile_profilePicture =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_profilePicture = '';

  // Model for SectionHeader.
  late SectionHeaderModel sectionHeaderModel1;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel1;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel2;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel3;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel4;
  // Model for SectionHeader.
  late SectionHeaderModel sectionHeaderModel2;
  // Model for Switch.
  late SwitchComponentModel switchModel;
  // Model for SectionHeader.
  late SectionHeaderModel sectionHeaderModel3;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel5;

  @override
  void initState(BuildContext context) {
    sectionHeaderModel1 = createModel(context, () => SectionHeaderModel());
    settingsItemModel1 = createModel(context, () => SettingsItemModel());
    settingsItemModel2 = createModel(context, () => SettingsItemModel());
    settingsItemModel3 = createModel(context, () => SettingsItemModel());
    settingsItemModel4 = createModel(context, () => SettingsItemModel());
    sectionHeaderModel2 = createModel(context, () => SectionHeaderModel());
    switchModel = createModel(context, () => SwitchComponentModel());
    sectionHeaderModel3 = createModel(context, () => SectionHeaderModel());
    settingsItemModel5 = createModel(context, () => SettingsItemModel());
  }

  @override
  void dispose() {
    sectionHeaderModel1.dispose();
    settingsItemModel1.dispose();
    settingsItemModel2.dispose();
    settingsItemModel3.dispose();
    settingsItemModel4.dispose();
    sectionHeaderModel2.dispose();
    switchModel.dispose();
    sectionHeaderModel3.dispose();
    settingsItemModel5.dispose();
  }
}
