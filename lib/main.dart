import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/home/home_screen.dart';
import 'package:todoapp/pendingdata/pendingcubit.dart';
import 'package:todoapp/services/auth_services.dart';
import 'package:todoapp/services/database_services.dart';
import 'auth/auth_cubit.dart';
import 'completeddata/completedcubit.dart';
import 'firebase_options.dart';
import 'login/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
final FirebaseAuth _auth= FirebaseAuth.instance;


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final database=DatabaseServices();
    return MultiBlocProvider(providers:
        [
        BlocProvider(create: (_) =>  AuthCubit(AuthServices())),
        BlocProvider(create: (_) => PendingCubit(database)),
        BlocProvider(create: (_) => CompletedCubit(database)),

        ]
        , child: MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Todo App',
    theme: ThemeData(
    primarySwatch: Colors.indigo,
    primaryColor: Colors.indigo,
    ),
    home:_auth.currentUser != null ? HomeScreen() :LoginScreen(),
    ),);

  }
}
