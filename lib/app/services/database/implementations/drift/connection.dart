import 'dart:developer';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class DatabaseInfo {
  final String dbName;
  final String dbPath;
  final bool logStatements;

  const DatabaseInfo({
    required this.dbName,
    this.logStatements = true,
    this.dbPath = '',
  });
}

class ConnectionDatabase {
  static getDatabasePath(DatabaseInfo databaseInfo) async {
    final dbFolder = databaseInfo.dbPath.isEmpty
        ? await getApplicationDocumentsDirectory()
        : Directory(databaseInfo.dbPath);
    return p.join(dbFolder.path, databaseInfo.dbName);
  }

  static LazyDatabase open(DatabaseInfo databaseInfo) {
    return LazyDatabase(() async {
      final databasePath = await getDatabasePath(databaseInfo);
      log('databasePath: $databasePath');
      final file = File(databasePath);
      return NativeDatabase.createInBackground(file,
          logStatements: databaseInfo.logStatements);
    });
  }
}
