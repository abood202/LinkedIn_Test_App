import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:linked_in_test/featuers/cubit/cubit.dart';
import 'package:linked_in_test/featuers/data/repo.dart';
import 'featuers/pages/profile_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (context) => ProfileCubit(ProfileRepository()),
        child: ProfilePageView(),
      ),
    );
  }
}
