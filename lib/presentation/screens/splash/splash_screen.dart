import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
class SplashScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold
      (
body: Stack
  (fit: StackFit.expand,
  children:
  [
Gdradient(),
  ],
),
    );
    throw UnimplementedError();
  }
}
class Gdradient extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      decoration: BoxDecoration
        (
        gradient: LinearGradient(
          begin:Alignment.topLeft ,
        end: Alignment.bottomRight,
        colors:
        [
          AppColors.primary,
          AppColors.secondary,
          AppColors.background,
          // Color(0xff1A0B2E),
          // Color(0xff3E1A78),
          // Color(0xff7B2CBF),
        ])
      ),
    );
    throw UnimplementedError();
  }

}