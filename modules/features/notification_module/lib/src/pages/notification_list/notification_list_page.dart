import 'dart:developer';

import 'package:commons/commons.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:notification_module/src/locale/notification_module_resolver.dart';
import 'package:resources/resources.dart';
import 'package:third_parties/riverpod.dart';
import 'package:third_parties/routing.dart';

class NotificationListPage extends StatefulHookConsumerWidget {
  const NotificationListPage({super.key});

  @override
  ConsumerState<NotificationListPage> createState() =>
      _NotificationListPageState();
}

class _NotificationListPageState extends ConsumerState<NotificationListPage> {
  DateTime? _singleDate;
  DateTime? _startDate;
  DateTime? _endDate;
  bool switchValue = false;

  List<int> radioData = [1, 2, 3];
  int radioValue = 1;

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(notificationModuleResolverProvider);

    return KeyboardDismisser(
      child: SkyScaffold(
        appBar: SkyAppBar(
          title: locale.translations.screenTitle,
          horizontalPadding: 12,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            spacing: 16,
            children: [
              const SizedBox(width: double.infinity),
              Text("Buttons", style: context.appTypography.h4Bold),
              const SizedBox(height: 4),
              CircleIconButton(
                icon: Icons.chat,
                onTap: () {
                  DialogHelper.failed(context: context, message: 'Failed');
                },
              ),
              SkyButton.primary(
                text: 'Base Bottom Sheet',
                onPressed: () {
                  BottomSheetHelper.adaptive(
                    context: context,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const HeaderBottomSheet(
                          title: 'Title',
                          subtitle: 'subtitle',
                        ),
                        const Divider(),
                        Flexible(
                          child: ListView.separated(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            physics: const ClampingScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: 20,
                            itemBuilder: (context, index) {
                              return Text('Index: $index');
                            },
                            separatorBuilder: (context, index) {
                              return const SizedBox(height: 32);
                            },
                          ),
                        ),
                        BottomButtonScaffold(
                          child: SkyButton.primary(
                            text: 'Submit',
                            onPressed: () {
                              context.pop();
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
                size: SkyButtonSize.large,
              ),
              SkyButton.secondary(
                text: 'Base bottom sheet',
                onPressed: () {
                  BottomSheetHelper.adaptive(
                    context: context,
                    child: BaseBottomSheet(
                      title: 'Base bottom sheet',
                      imagePath: Assets.images.baseEmpty.path,
                      imgTitle: 'Image title',
                      imgSubtitle: 'Base bottom sheet with Image',
                    ),
                  );
                },
                prefix: const Icon(Icons.send),
              ),
              SkyButton.text(
                text: 'Select attachments',
                onPressed: () {
                  BottomSheetHelper.adaptive(
                    context: context,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 14),
                        const HeaderBottomSheet(title: 'Select Attachment'),
                        const Divider(),
                        AttachmentsSourceBottomSheet(
                          allowMultiple: false,
                          context: context,
                          onAttachmentsSelected: (file) {
                            log("Selected attachment: $file");
                          },
                          onMultipleAttachmentsSelected: (files) {
                            log("Selected attachments: $files");
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
              SkyActionChip(
                label: 'Confirm Dialog',
                onTap: () {
                  DialogHelper.show(
                    context: context,
                    child: const SkyConfirmationDialog(
                      title: 'Confirmation',
                      message: 'Are you sure',
                    ),
                  );
                },
                icon: Icons.mark_unread_chat_alt_outlined,
                showChevronDown: true,
                isActive: true,
                size: SkyActionChipSize.small,
                width: 120,
              ),
              SkyActionChips.filter(
                label: 'Date Picker',
                onTap: () {
                  DialogHelper.show<DateTime>(
                    context: context,
                    child: SkyDatePickerDialog(
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 7)),
                    ),
                  ).then((date) {
                    if (date != null) {
                      setState(() {
                        _singleDate = date;
                      });
                    }
                  });
                },
                isActive: true,
              ),
              SkyFormField(
                label: 'Custom Form Field',
                hint: 'Name',
                isRequired: true,
                initialValue: 'teas',
                readOnly: true,
                suffix: SkyFormField.suffixIcon(
                  Icons.keyboard_arrow_down_outlined,
                ),
                prefix: SkyFormField.prefixText("asd"),
              ),
              SkyDatePickerField(
                label: 'DatePicker',
                selectedDate: _singleDate,
                pickerMode: SkyDatePickerMode.dateTime,
                onDateSelected: (DateTime? value) {
                  setState(() {
                    _singleDate = value;
                  });
                },
              ),
              SkyDatePickerDropdown(
                selectedDate: _singleDate,
                onDateSelected: (date) {
                  setState(() {
                    _singleDate = date;
                  });
                },
              ),
              SkyDateRangePicker(
                startDate: _startDate,
                endDate: _endDate,
                onStartDateChanged: (date) {
                  setState(() {
                    _startDate = date;
                  });
                },
                onEndDateChanged: (date) {
                  setState(() {
                    _endDate = date;
                  });
                },
              ),
              SkySwitch(
                value: switchValue,
                onChanged: (value) {
                  setState(() {
                    switchValue = value;
                  });
                  if (switchValue) {
                    SnackBarHelper.success(
                      context: context,
                      message: 'Sample success snackbar',
                    );
                  } else {
                    SnackBarHelper.error(
                      context: context,
                      message: 'Sample error snackbar',
                    );
                  }
                },
              ),
              SkyRadioButtonGroup<int>(
                label: 'Radio Group',
                options: radioData,
                selectedValue: radioValue,
                onChanged: (value) {
                  setState(() {
                    radioValue = value;
                  });
                },
              ),
              SkyTooltip(
                position: TooltipPosition.topStart,
                trigger: SkyTooltipTrigger.longTap,
                content: const Text(
                  'Tooltip message',
                  style: TextStyle(color: Colors.white),
                ),
                child: SkyRichText.withCommon(
                  text: "//Long tap// to show **tooltip**",
                ),
              ),
              SkyDataTableExamples.styledTable(context),
              SkyDataTableExamples.customCellTable(context),
              SkyDataTableExamples.customHeaderTable(context),
              SkyDataTableExamples.emptyTable(context),
              SkyDataTableExamples.noBorderTable(context),
              SkyDataTableExamples.scrollableTable(context),
              SkyDataTableExamples.simpleTable(context),
              SkyDataTableExamples.fixedColumnRowTable(context),
              SkyDataTableExamples.verticalTable(context),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
