library home;

import 'package:absensi_penabur_2025/app/app.dart';
import 'package:absensi_penabur_2025/core/core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

part 'domain/entities/home_entity.dart';
part 'domain/repositories/home_repository.dart';

part 'data/models/home_model.dart';
part 'data/repositories/home_repository_impl.dart';
part 'data/datasources/home_remote_datasource.dart';

part 'presentation/pages/home_page.dart';
part 'presentation/controllers/home_controller.dart';
part 'presentation/bindings/home_binding.dart';

part 'presentation/widgets/carousel_widget.dart';
part 'presentation/widgets/event_card_widget.dart';
part 'presentation/widgets/header_widget.dart';
part 'presentation/widgets/main_menu_grid_widget.dart';
part 'presentation/widgets/news_card_widget.dart';
part 'presentation/widgets/user_info_card_widget.dart';