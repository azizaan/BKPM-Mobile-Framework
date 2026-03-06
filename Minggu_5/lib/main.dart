import 'package:flutter/material.dart';
import 'package:frontend_mob/routes.dart';
void main () {
runApp (MaterialApp (
onGenerateRoute: RouteGenerator.generateRoute,
));
}