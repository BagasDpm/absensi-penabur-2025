library calendar;

import 'package:absensi_penabur_2025/app/app.dart';
import 'package:absensi_penabur_2025/core/core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

part 'domain/entities/holiday_entity.dart';
part 'domain/entities/company_event_entity.dart';
part 'domain/repositories/calendar_repository.dart';

part 'data/models/holiday_model.dart';
part 'data/models/company_event_model.dart';
part 'data/repositories/calendar_repository_impl.dart';
part 'data/datasources/calendar_remote_datasource.dart';

part 'presentation/pages/calendar_page.dart';
part 'presentation/controllers/calendar_controller.dart';
part 'presentation/bindings/calendar_binding.dart';
part 'presentation/widgets/calendar_event_card.dart';
part 'presentation/widgets/calendar_loading_widget.dart';
part 'presentation/widgets/event_detail_dialog.dart';