import 'package:flutter/material.dart';
import 'package:asher_app_customer/custom_widgets/custom_show_dialog.dart';
import 'package:asher_app_customer/generated/l10n.dart';

void showNetworkErrorDialog(
  BuildContext context,
  void Function() onPressedDialogButton,
) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => CustomShowDialog(
      title: S.of(context).no_internet_connection,
      subTitle: S.of(context).please_check_your_connection,
      type: DialogType.error,
      primaryButtonText: "S.of(context).try_again",
      singleButton: true,
      onPressedDialogButton: onPressedDialogButton,
    ),
  );
}
