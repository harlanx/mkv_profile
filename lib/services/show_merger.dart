import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:fluent_ui/fluent_ui.dart' show showDialog;

import 'package:async/async.dart';
import 'package:window_manager/window_manager.dart';
import 'package:path/path.dart' as path;

import '../data/app_data.dart';
import '../models/models.dart';
import '../utilities/utilities.dart';

class _OutputInfoBuilder {
  TaskStatus taskStatus = TaskStatus.canceled;
  String outputPath = '';
  String log = '';

  OutputInfo build() =>
      OutputInfo(taskStatus: taskStatus, outputPath: outputPath, log: log);
}

class ShowMerger {
  static CancelableCompleter? process;
  static double _localPercent = 0.0;
  static bool active = false;
  static final Set<Process> _runningProcesses = {};

  static Future<void> start(TaskListNotifier tasks) async {
    if (await AppData.checkMkvMerge()) {
      tasks.updateStatus(true);
      process = CancelableCompleter(
        onCancel: () {
          debugPrint('Task Canceled');
          tasks.updateStatus(false);
          for (final runningProcess in _runningProcesses) {
            runningProcess.kill();
          }
        },
      );
      process!.complete(
        // For debugging task process.
        //_debugProcessTask(tasks),
        _processTasks(tasks),
      );
    } else {
      await showDialog<void>(
        context: AppData.mainNavigatorKey.currentContext!,
        builder: (context) => const ToolNotExistDialog(
          toolName: 'mkvmerge',
          info: 'This app relies on mkvmerge to merge files or modify. Please configure the missing tool in Settings > Misc > mkvmerge then browse for the correct .exe file.',
        ),
      );
    }
  }

  /// For debugging task progress.
  // ignore: unused_element
  static Future<void> _debugProcessTask(TaskListNotifier tln) async {
    // Create copy so we don't get concurrent modification error.
    final selected = List<MapEntry<int, TaskNotifier>>.from(
      tln.items.entries.where((e) => tln.selected.contains(e.key)).toList(),
    ).iterator;
    while (selected.moveNext()) {
      if (!tln.active) continue;

      final tn = selected.current.value;
      // Do fake process here
      for (var progress = 0.0; progress <= 100.0; progress += 2) {
        await windowManager.setProgressBar(progress / 100);
        if (!tln.active) break;
        await Future.delayed(const Duration(milliseconds: 100), () {
          tn.updateProgress(progress);
        });
      }

      if (tn.progress >= 100.0) {
        // Output logging
        AppData.outputs.add([
          OutputBasic(
            title: tn.show.title,
            path: tn.show.directory.path,
            profile: tn.profile.name,
            info: OutputInfo(
              taskStatus: TaskStatus.completed,
              outputPath: tn.show.directory.path,
              log: 'Successfully merged files.',
            ),
            dateTime: DateTime.now(),
            duration: const Duration(seconds: 10),
          ),
        ]);
        // Update list
        tln.remove([selected.current.key]);
        // Force notify table listeners (Because TrinaGrid has it's own state management)
        AppData.taskStateKey.currentState?.fetchData();
        AppData.outputStateKey.currentState?.fetchData();
        await _debugProcessTask(tln);
        return;
      } else {
        selected.current.value.updateProgress(0.0);
        await windowManager.setProgressBar(0.0);
      }
    }
    await windowManager.setProgressBar(0.0);
    tln.updateStatus(false);
  }

  // Processing using recursion.
  static Future<void> _processTasks(TaskListNotifier tln) async {
    final selected = List<MapEntry<int, TaskNotifier>>.from(
      tln.items.entries.where((e) => tln.selected.contains(e.key)).toList(),
    ).iterator;
    while (selected.moveNext()) {
      if (!tln.active) continue;

      final tn = selected.current.value;
      // Do mkvmerge processes here
      // Both method uses concurrency + parallelism
      // However methodA is the probably the most commonly used.
      final result = await _mergeMethodA(tln, tn);
      //final result = await _mergeMethodB(tasks, task);

      if (result.taskStatus == TaskStatus.completed ||
          result.taskStatus == TaskStatus.error) {
        //Output logging
        final resultModified = result.copyWith(
          log: result.log.removeLinesWith('Progress:'),
        );
        AppData.outputs.add([
          OutputBasic(
            title: tn.show.title,
            path: result.outputPath,
            profile: tn.profile.name,
            info: resultModified,
            dateTime: DateTime.now(),
            duration: DurationExtension.parseMultiple(
              resultModified.log.linesWith('Multiplexing took'),
            ),
          ),
        ]);
        // Update list
        tln.remove([selected.current.key]);
        // Force notify table listeners (Because TrinaGrid has it's own state management)
        AppData.taskStateKey.currentState?.fetchData();
        AppData.outputStateKey.currentState?.fetchData();
        await _processTasks(tln);
        return;
      } else {
        selected.current.value.updateProgress(0.0);
        await windowManager.setProgressBar(0.0);
      }
    }
    await windowManager.setProgressBar(0.0);
    tln.updateStatus(false);
  }

  /// Processes within max process limit
  // ignore: unused_element
  static Future<OutputInfo> _mergeMethodA(
    TaskListNotifier tln,
    TaskNotifier tn,
  ) async {
    final result = _OutputInfoBuilder();

    if (!(await tn.show.directory.exists())) {
      result.taskStatus = TaskStatus.error;
      result.outputPath = tn.show.directory.path;
      result.log = 'Source directory no longer exists. Cannot process non-existent files.';
      return result.build();
    }

    final folder = path.join(
      tn.show.directory.parent.path,
      tn.show.directory.parent.nameSafe(tn.show.title, '(d)', true),
    );
    result.outputPath = folder;

    final videos = tn.show is Movie
        ? [(tn.show as Movie).video]
        : (tn.show as Series).allVideos;
    final Map<String, double> videoPercents = {};
    final Map<String, TaskStatus> videoStatuses = {};
    var nextVideoIndex = 0;

    Future<void> processNextVideos() async {
      while (tln.active) {
        final videoIndex = nextVideoIndex++;
        if (videoIndex >= videos.length) return;

        final video = videos[videoIndex];
        videoPercents[video.mainFile.path] = 0.0;
        debugPrint('Processing Item:${video.fileTitle}');
        await _processVideo(
          video,
          folder,
          tln,
          tn,
          result,
          videoPercents,
          videoStatuses,
        );
      }
    }

    final maxProcesses = AppData.appSettings.maximumProcess.clamp(
      1,
      videos.length,
    );
    await Future.wait(List.generate(maxProcesses, (_) => processNextVideos()));

    result.taskStatus = !tln.active
        ? TaskStatus.canceled
        : videoStatuses.length == videos.length &&
              videoStatuses.values.every(
                (status) => status == TaskStatus.completed,
              )
        ? TaskStatus.completed
        : TaskStatus.error;
    return result.build();
  }

  /// Processes by splitting into batches based on max process limit
  // ignore: unused_element
  static Future<OutputInfo> _mergeMethodB(
    TaskListNotifier tln,
    TaskNotifier tn,
  ) async {
    final result = _OutputInfoBuilder();
    if (!(await tn.show.directory.exists())) {
      result.taskStatus = TaskStatus.error;
      result.outputPath = tn.show.directory.path;
      result.log = 'Source directory no longer exists. Cannot process non-existent files.';
      return result.build();
    }

    final folder = path.join(
      tn.show.directory.parent.path,
      tn.show.directory.parent.nameSafe(tn.show.title, '(d)', true),
    );
    result.outputPath = folder;
    final List<Video> videos = [];
    if (tn.show is Movie) {
      videos.add((tn.show as Movie).video);
    } else {
      videos.addAll((tn.show as Series).allVideos);
    }

    // Number of videos to process in parallel
    final videoBatches = videos.slices(AppData.appSettings.maximumProcess);

    final mainCompleter = Completer<OutputInfo>();

    final Map<String, double> videoPercents = {};
    final Map<String, TaskStatus> videoStatuses = {};

    Future<void> processBatch(List<Video> batch) async {
      debugPrint(
        'Processing Batch Items: [${batch.map((e) => e.fileTitle).join(', ')}]',
      );
      videoPercents.clear();
      videoPercents.addAll({for (var v in batch) v.mainFile.path: 0.0});
      final List<Future<void>> processingTasks = [];
      for (var v in batch) {
        if (!tln.active) break;
        processingTasks.add(
          _processVideo(
            v,
            folder,
            tln,
            tn,
            result,
            videoPercents,
            videoStatuses,
          ),
        );
      }

      await Future.wait(processingTasks).then((value) {
        if (tn.completed == tn.total) {
          // Process completed, fulfill the completer with the info
          if (videoStatuses.values.every(
            (status) => status == TaskStatus.completed,
          )) {
            result.taskStatus = TaskStatus.completed;
          } else {
            result.taskStatus = TaskStatus.error;
          }
          mainCompleter.complete(result.build());
        }
      });
    }

    // Wait for all tasks to complete
    for (var batch in videoBatches) {
      if (!tln.active) break;
      await processBatch(batch);
    }

    // This is for when it is canceled
    if (!tln.active) {
      mainCompleter.complete(result.build());
    }

    return mainCompleter.future;
  }

  // MKVMerge process
  static Future<void> _processVideo(
    Video video,
    String folder,
    TaskListNotifier tln,
    TaskNotifier tn,
    _OutputInfoBuilder result,
    Map<String, double> videoPercents,
    Map<String, TaskStatus> videoStatuses,
  ) async {
    videoStatuses.addAll({video.mainFile.path: TaskStatus.processing});
    Process? childProcess;
    var sawError = false;

    Future<void> consumeOutput(Stream<List<int>> stream) async {
      await for (final line
          in stream.transform(utf8.decoder).transform(const LineSplitter())) {
        result.log += '$line\n';
        if (_identifyVerbose(line) == TaskStatus.error) {
          sawError = true;
        }
        if (!tln.active) childProcess?.kill();
        final verbosePercent = await _parseProgress(tn, line);
        if (verbosePercent != null && tln.active) {
          debugPrint('${video.fileTitle}: {$verbosePercent}');
          videoPercents[video.mainFile.path] = verbosePercent;
          _localPercent = videoPercents.values.sum / videoPercents.length;
          tn.updateProgress(_localPercent);
          await windowManager.setProgressBar(tn.progress / 100);
        }
      }
    }

    try {
      childProcess = await Process.start(
        AppData.appSettings.mkvMergePath,
        video.command(tn.show, folder),
      );
      _runningProcesses.add(childProcess);
      if (!tln.active) childProcess.kill();

      final stdoutFuture = consumeOutput(childProcess.stdout);
      final stderrFuture = consumeOutput(childProcess.stderr);
      final exitCodeFuture = childProcess.exitCode;
      await Future.wait([stdoutFuture, stderrFuture]);
      final exitCode = await exitCodeFuture;

      if (!tln.active) {
        videoStatuses[video.mainFile.path] = TaskStatus.canceled;
        result.taskStatus = TaskStatus.canceled;
      } else {
        final status = exitCode == 0 && !sawError
            ? TaskStatus.completed
            : TaskStatus.error;
        videoStatuses[video.mainFile.path] = status;
        if (status == TaskStatus.error) {
          result.log +=
              'mkvmerge exited with code $exitCode for ${video.fileTitle}.\n';
          debugPrint('${video.fileTitle} Has Error (exit code $exitCode)');
        } else {
          debugPrint('${video.fileTitle} Completed');
        }
        tn.increaseCompleted();
        tn.updateProgress(0);
      }
    } catch (error) {
      videoStatuses[video.mainFile.path] = TaskStatus.error;
      result.log += 'Failed to process ${video.fileTitle}: $error\n';
      if (tln.active) {
        tn.increaseCompleted();
        tn.updateProgress(0);
      }
    } finally {
      if (childProcess != null) _runningProcesses.remove(childProcess);
      videoPercents.remove(video.mainFile.path);
    }
  }

  // Miscs

  static Future<double?> _parseProgress(TaskNotifier tn, String verbose) async {
    double? percent;

    final progressText = RegExp(r'Progress: \d*\.?\d*%');
    if (progressText.hasMatch(verbose)) {
      final value = progressText.firstMatch(verbose)![0]!;
      percent = double.parse(
        value.substring('Progress: '.length).replaceAll('%', ''),
      );
    }
    return percent;
  }

  static TaskStatus _identifyVerbose(String verbose) {
    if (verbose.contains('Error:')) {
      return TaskStatus.error;
    }
    if (verbose.contains('Multiplexing took')) {
      return TaskStatus.completed;
    }
    return TaskStatus.processing;
  }
}
