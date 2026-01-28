library presensi;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:absensi_penabur_2025/core/core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../core/services/security_check_service.dart';
import '../../core/constants/api_config.dart';

part 'data/datasources/presensi_remote_datasource.dart';
part 'data/datasources/location_datasource.dart';
part 'data/models/attendance_model.dart';
part 'data/models/office_location_model.dart';
part 'data/repositories/presensi_repository_impl.dart';

part 'domain/entities/attendance_entity.dart';
part 'domain/entities/office_location_entity.dart';
part 'domain/repositories/presensi_repository.dart';

part 'presentation/bindings/presensi_binding.dart';

part 'presentation/controllers/presensi_controller.dart';

part 'presentation/pages/presensi_page.dart';
part 'presentation/pages/attendance_history_page.dart';

part 'presentation/widgets/time_display_widget.dart';
part 'presentation/widgets/qr_scanner_widget.dart';
part 'presentation/widgets/fake_gps_blocker_widget.dart';
part 'presentation/widgets/attendance_status_card.dart';