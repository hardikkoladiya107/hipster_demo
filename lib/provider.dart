
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hipster_demo/ui/home/user/home_cubit.dart';


var blocProvider = [
  BlocProvider<HomeCubit>(create: (BuildContext context) => HomeCubit()),

];
