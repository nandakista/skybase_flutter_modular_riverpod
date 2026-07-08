/// Re-exports data layer packages
///
/// Includes Drift, Dio, Dartz, and code generation annotations.
///
/// Note: JsonKey from drift is hidden to avoid conflict with
/// json_annotation's JsonKey
library third_parties.data;

// Functional programming (Either, Option, etc.)
export 'package:dartz/dartz.dart' hide id;
// HTTP client
export 'package:dio/dio.dart';
// Database (hide JsonKey to avoid conflict with json_annotation)
export 'package:drift/drift.dart' hide JsonKey;
export 'package:drift_db_viewer/drift_db_viewer.dart';
export 'package:drift_flutter/drift_flutter.dart';
// Equatable
export 'package:equatable/equatable.dart';
// Secure storage
export 'package:flutter_secure_storage/flutter_secure_storage.dart';
// Code generation annotations
export 'package:freezed_annotation/freezed_annotation.dart';
export 'package:json_annotation/json_annotation.dart';
export 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';
