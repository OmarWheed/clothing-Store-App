import 'package:clothing_store/clothing_store_app.dart';
import 'package:clothing_store/core/di/di.dart';
import 'package:clothing_store/core/state_box/my_bloc_observer.dart';
import 'package:clothing_store/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  configureDependencies();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ClothingStoreApp());
}
