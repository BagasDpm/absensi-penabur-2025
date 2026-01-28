library menu;

import 'package:absensi_penabur_2025/app/app.dart';
import 'package:absensi_penabur_2025/core/core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

part 'domain/entities/menu_entity.dart';
part 'domain/repositories/menu_repository.dart';
part 'domain/entities/lembur_entity.dart';
part 'domain/repositories/lembur_repository.dart';

part 'data/models/menu_model.dart';
part 'data/repositories/menu_repository_impl.dart';
part 'data/datasources/menu_remote_datasource.dart';
part 'data/models/lembur model.dart';
part 'data/repositories/lembur_repository_impl.dart';
part 'data/datasources/lembur_remote_datasource.dart';

part 'presentation/pages/payroll_page.dart';
part 'presentation/pages/cuti_page.dart';
part 'presentation/pages/ticketing_page.dart';
part 'presentation/pages/lembur_page.dart';

part 'presentation/controllers/payroll_controller.dart';
part 'presentation/controllers/cuti_controller.dart';
part 'presentation/controllers/ticketing_controller.dart';
part 'presentation/controllers/lembur_controller.dart';

part 'presentation/widgets/payroll_card_widget.dart';
part 'presentation/widgets/cuti_form_widget.dart';
part 'presentation/widgets/ticket_item_widget.dart';

part 'presentation/bindings/payroll_binding.dart';
part 'presentation/bindings/cuti_binding.dart';
part 'presentation/bindings/ticketing_binding.dart';
part 'presentation/bindings/lembur_binding.dart';