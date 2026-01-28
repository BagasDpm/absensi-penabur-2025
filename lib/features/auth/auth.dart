library auth;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:absensi_penabur_2025/app/app.dart';
import 'package:absensi_penabur_2025/core/core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';

part 'domain/entities/user_entity.dart';
part 'domain/repositories/auth_repository.dart';

part 'data/models/user_model.dart';
part 'data/repositories/auth_repository_impl.dart';
part 'data/datasources/auth_remote_datasource.dart';

part 'presentation/pages/login_page.dart';
part 'presentation/controllers/auth_controller.dart';
part 'presentation/widgets/login_header_widget.dart';
part 'presentation/widgets/login_carousel_widget.dart';
part 'presentation/bindings/auth_binding.dart';