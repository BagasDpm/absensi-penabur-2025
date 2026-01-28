library profile;

import 'package:absensi_penabur_2025/app/app.dart';
import 'package:absensi_penabur_2025/core/core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

part 'domain/entities/profile_menu_entity.dart';
part 'domain/repositories/profile_repository.dart';

part 'data/models/profile_menu_model.dart';
part 'data/repositories/profile_repository_impl.dart';
part 'data/datasources/profile_local_datasource.dart';

part 'presentation/controllers/profile_controller.dart';
part 'presentation/bindings/profile_binding.dart';

part 'presentation/widgets/profile_header_widget.dart';
part 'presentation/widgets/profile_menu_item_widget.dart';
part 'presentation/widgets/profile_section_widget.dart';

part 'presentation/pages/profile_page.dart';
part 'presentation/pages/personal_info_page.dart';
part 'presentation/pages/help_page.dart';
part 'presentation/pages/about_sas_page.dart';
part 'presentation/pages/about_app_page.dart';