import 'package:flutter/material.dart';
import 'package:learnapp1/App_router.dart';
import 'package:learnapp1/constants/string.dart';
import 'package:learnapp1/presentation/screens/characterdetails.dart';

void main() {
  runApp(BreakingBad(appRouter: AppRouter(),));
}

class BreakingBad extends StatelessWidget {

  const BreakingBad({super.key, required this.appRouter});
  final AppRouter appRouter;
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        initialRoute: characterscreen,
        onGenerateRoute: appRouter.generateRoute
   // home: Characterdetails(),
      
    );
  }
}






