import 'package:attendance_app_using_provider/model/model1.dart';
import 'package:flutter/material.dart';

class atprovider extends ChangeNotifier{
  List<Attendance>_studentdata=[];
  List<Attendance>get studentdata=>_studentdata;
  void markattendance(String atdata){
    _studentdata .add(Attendance(attendancedata: atdata));
    notifyListeners();
  }
  void mark(int index){
    _studentdata[index].present=!_studentdata[index].present;
    notifyListeners();

  }

}