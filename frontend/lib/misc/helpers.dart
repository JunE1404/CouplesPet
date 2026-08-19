import 'package:flutter/material.dart';
import 'dart:math';

double euclDist(Offset p1, Offset p2) {
  return sqrt(pow(p1.dx - p2.dx, 2) + pow(p1.dy - p2.dy, 2));
}
