import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart' show Material;
import 'package:fluent_ui/fluent_ui.dart';

import 'package:multi_split_view/multi_split_view.dart';
import 'package:trina_grid/trina_grid.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/app_data.dart';
import '../../models/models.dart';
import '../../utilities/utilities.dart';

class OutputsScreen extends ConsumerStatefulWidget {
  const OutputsScreen({super.key});

  @override
  ConsumerState<OutputsScreen> createState() => OutputsScreenState();
}

class OutputsScreenState extends ConsumerState<OutputsScreen>
    with WidgetsBindingObserver {
  late final outputs = AppData.outputs;
  late final TrinaGridStateManager _manager;
  final List<TrinaColumn> _columns = [];
  final List<TrinaRow> _rows = [];
  final _verticalCtrl = ScrollController(),
      _horizontalCtrl = ScrollController();
  final _selectedOutput = ValueNotifier<OutputBasic?>(null);

  late final _splitViewCtrl = MultiSplitViewController(
    areas: [
      Area(
        flex: 3,
        builder: (context, area) {
          return SizedBox.expand(
            child: Material(
              color: Colors.transparent,
              child: TrinaGrid(
                mode: TrinaGridMode.selectWithOneTap,
                configuration: _trinaConfig(
                  context,
                  AppData.appSettings.themeMode,
                ),
                onLoaded: (event) {
                  _manager = event.stateManager;
                },
                onSelected: (event) {
                  _selectedOutput.value =
                      outputs.items[event.cell?.row.cells.values.first.value];
                },
                onRowChecked: (event) {
                  if (event.row != null && event.rowIdx != null) {
                    if (event.isChecked!) {
                      outputs.addSelected({event.row!.cells['id']!.value});
                    } else {
                      outputs.removeSelected({event.row!.cells['id']!.value});
                    }
                  } else {
                    if (event.isChecked!) {
                      outputs.addSelected(outputs.items.keys.toSet());
                    } else {
                      outputs.removeSelected(outputs.items.keys.toSet());
                    }
                  }
                },
                columns: _columns,
                rows: _rows,
              ),
            ),
          );
        },
      ),
      _outputLogArea,
    ],
  );

  late final _outputLogArea = Area(
    flex: 2,
    builder: (context, area) {
      return ValueListenableBuilder(
        valueListenable: _selectedOutput,
        builder: (context, output, child) {
          if (output == null) return const SizedBox.shrink();
          return Container(
            width: double.infinity,
            margin: const EdgeInsets.all(5.0),
            padding: const EdgeInsets.all(5.0),
            decoration: BoxDecoration(
              color: FluentTheme.of(context).micaBackgroundColor,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Scrollbar(
              controller: _verticalCtrl,
              thumbVisibility: true,
              child: Scrollbar(
                controller: _horizontalCtrl,
                thumbVisibility: true,
                notificationPredicate: (notification) =>
                    notification.depth == 1,
                child: SingleChildScrollView(
                  controller: _verticalCtrl,
                  child: SingleChildScrollView(
                    controller: _horizontalCtrl,
                    scrollDirection: Axis.horizontal,
                    child: SelectableText(output.info.log),
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.delayed(Duration.zero, () {
      if (mounted) fetchData();
    });
    if (_selectedOutput.value == null) {
      _splitViewCtrl.removeAreaAt(1);
    }
    _selectedOutput.addListener(() {
      if (_selectedOutput.value == null) {
        _splitViewCtrl.removeAreaAt(1);
      } else {
        if (_splitViewCtrl.areasCount != 2) {
          _splitViewCtrl.addArea(_outputLogArea);
        }
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangePlatformBrightness() {
    _manager.setConfiguration(
      _trinaConfig(context, AppData.appSettings.themeMode),
    );
    _manager.notifyListeners();
    super.didChangePlatformBrightness();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(outputProvider);
    final theme = FluentTheme.of(context);
    final l10n = AppLocalizations.of(context);

    return ScaffoldPage(
      header: CommandBarCard(
        child: Row(
          children: [
            Flexible(
              child: CommandBar(
                overflowBehavior: CommandBarOverflowBehavior.scrolling,
                overflowItemAlignment: MainAxisAlignment.end,
                primaryItems: [
                  CommandBarButton(
                    icon: const Icon(FluentIcons.delete),
                    label: Text(l10n.remove),
                    onPressed: outputs.selected.isEmpty
                        ? null
                        : () {
                            _selectedOutput.value = null;
                            outputs.remove(_selectedIds);
                            outputs.removeSelected(_selectedIds);
                            _manager.removeRows(_manager.checkedRows);
                          },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      padding: EdgeInsets.zero,
      content: MultiSplitViewTheme(
        data: MultiSplitViewThemeData(dividerThickness: 3),
        child: MultiSplitView(
          controller: _splitViewCtrl,
          antiAliasingWorkaround: true,
          axis: Axis.vertical,
          dividerBuilder: (p0, p1, p2, p3, p4, p5) {
            return Divider(
              direction: Axis.horizontal,
              style: DividerThemeData(
                decoration: BoxDecoration(color: theme.cardColor),
              ),
            );
          },
        ),
      ),
    );
  }

  Set<int> get _selectedIds =>
      _manager.checkedRows.map<int>((e) => e.cells.values.first.value).toSet();

  void fetchData() {
    final l10n = AppLocalizations.of(context);
    _manager.removeAllRows();
    _manager.removeColumns(_manager.columns);
    _manager.insertColumns(0, [
      TrinaColumn(
        title: 'ID',
        field: 'id',
        type: TrinaColumnType.text(),
        hide: true,
      ),
      TrinaColumn(
        title: l10n.info,
        field: 'info',
        type: TrinaColumnType.text(),
        enableRowChecked: outputs.items.isNotEmpty,
        readOnly: true,
        enableSorting: false,
        enableColumnDrag: false,
        enableEditingMode: false,
        enableFilterMenuItem: false,
        enableSetColumnsMenuItem: false,
        enableHideColumnMenuItem: false,
        enableContextMenu: false,
        renderer: (rendererContext) {
          final output = rendererContext.cell.value as OutputBasic;
          final theme = FluentTheme.of(context);
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: Text(
                  output.title,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.fade,
                ),
              ),
              Flexible(
                child: SelectableText.rich(
                  TextSpan(
                    text: output.path.noBreakHyphen,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () async {
                        await Directory(output.path).revealInExplorer();
                      },
                  ),
                  maxLines: 1,
                  style: theme.typography.bodyStrong?.copyWith(
                    color: theme.accentColor.defaultBrushFor(
                      theme.brightness,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      TrinaColumn(
        title: l10n.profile,
        field: 'profile',
        type: TrinaColumnType.text(),
        readOnly: true,
        enableSorting: true,
        enableColumnDrag: false,
        enableEditingMode: false,
        enableFilterMenuItem: false,
        enableSetColumnsMenuItem: false,
        enableHideColumnMenuItem: false,
        enableContextMenu: false,
      ),
      TrinaColumn(
        title: l10n.date,
        field: 'date',
        type: TrinaColumnType.date(format: 'MM/dd/yyyy HH:mm:ss'),
        readOnly: true,
        enableSorting: true,
        enableColumnDrag: false,
        enableEditingMode: false,
        enableFilterMenuItem: false,
        enableSetColumnsMenuItem: false,
        enableHideColumnMenuItem: false,
        enableContextMenu: false,
      ),
      TrinaColumn(
        title: l10n.duration,
        field: 'duration',
        type: TrinaColumnType.number(),
        readOnly: true,
        enableSorting: true,
        enableColumnDrag: false,
        enableEditingMode: false,
        enableFilterMenuItem: false,
        enableSetColumnsMenuItem: false,
        enableHideColumnMenuItem: false,
        enableContextMenu: false,
        formatter: (value) {
          final duration = Duration(seconds: value);
          return duration.format(includeMillisecond: false);
        },
      ),
      TrinaColumn(
        title: l10n.status,
        field: 'status',
        type: TrinaColumnType.text(),
        readOnly: true,
        enableSorting: true,
        enableColumnDrag: false,
        enableEditingMode: false,
        enableFilterMenuItem: false,
        enableSetColumnsMenuItem: false,
        enableHideColumnMenuItem: false,
        enableContextMenu: false,
        formatter: (value) => (value as String).capitalized,
      ),
    ]);
    // Initially sorted by added sequence.
    // final sorted = Map.fromEntries(outputs.items.entries.sorted((a, b) => b.key.compareTo(a.key)));
    // Just reverse the list for better speed.
    final sorted = Map.fromEntries(outputs.items.entries.toList().reversed);
    _manager.appendRows(
      List.from(
        sorted.entries.map((e) {
          final int id = e.key;
          final output = outputs.items[id]!;
          return TrinaRow(
            checked: outputs.selected.contains(e.key),
            cells: {
              'id': TrinaCell(value: e.key),
              'info': TrinaCell(value: output),
              'profile': TrinaCell(value: output.profile),
              'date': TrinaCell(value: output.dateTime),
              'duration': TrinaCell(value: output.duration.inSeconds),
              'status': TrinaCell(value: output.info.taskStatus.name),
            },
          );
        }),
      ),
    );
  }

  // Theme styling
  TrinaGridConfiguration _trinaConfig(
    BuildContext context,
    ThemeMode themeMode,
  ) {
    final theme = FluentTheme.of(context);

    if (themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            WidgetsBinding
                .instance
                .platformDispatcher
                .platformBrightness
                .isDark)) {
      return TrinaGridConfiguration.dark(
        enableMoveHorizontalInEditing: false,
        style: TrinaGridStyleConfig.dark(
          rowColor: Colors.transparent,
          activatedColor: theme.resources.cardStrokeColorDefaultSolid,
          activatedBorderColor: theme.accentColor.defaultBrushFor(
            theme.brightness,
          ),
          gridBackgroundColor: Colors.transparent,
          gridBorderColor: Colors.transparent,
        ),
      );
    }
    return TrinaGridConfiguration(
      enableMoveHorizontalInEditing: false,
      style: TrinaGridStyleConfig(
        rowColor: Colors.transparent,
        activatedColor: theme.resources.cardStrokeColorDefault,
        activatedBorderColor: theme.accentColor.defaultBrushFor(
          theme.brightness,
        ),
        gridBackgroundColor: Colors.transparent,
        gridBorderColor: Colors.transparent,
      ),
    );
  }
}
