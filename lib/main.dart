import 'package:expense_tracker/models/expense_model.dart';
import 'package:expense_tracker/screens/add_expense_screen.dart';
import 'package:expense_tracker/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:expense_tracker/models/expense_model.dart';
import 'package:path_provider/path_provider.dart';
void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  final appDocDir = await getApplicationDocumentsDirectory();
  Hive.init(appDocDir.path);
  Hive.registerAdapter(ExpenseModelAdapter());
  await Hive.openBox<ExpenseModel>("expenses");
  runApp(const ExpenseApp());
}

class ExpenseApp extends StatelessWidget{
  const ExpenseApp ({super.key});
 @override
 Widget build(context){
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    routes: {
      "/" : (context)=> HomeScreen(),
      "/add-expense" :(context) => AddExpenseScreen()

    },
  );
 } 
}


