import 'package:flutter/material.dart';
import "package:dio/dio.dart";


final Dio request = Dio(
  BaseOptions(
    baseUrl: "http://10.10.3.210:8888/api/v1/",
  ),
);