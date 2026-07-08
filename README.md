import 'package:flutter/material.dart';

เป็นการเรียกใช้ Material Design ของ Flutter เพื่อใช้งาน Widget ต่าง ๆ เช่น Scaffold, Text, Column, Image และอื่น ๆ สำหรับสร้างหน้าจอแอป

import '../models/gunpla.dart';
นำ Model Gunpla ที่สร้างไว้มาใช้งาน เพื่อรับข้อมูลของกันพลาที่ต้องการแสดง เช่น ชื่อ ราคา รูปภาพ และวันที่ต่าง ๆ

import 'package:intl/intl.dart';
เรียกใช้ Package intl สำหรับจัดรูปแบบวันที่ให้อ่านง่าย เช่น เปลี่ยนจากรูปแบบ DateTime ให้เป็น 2023-01-15

class GunplaDetailScreen extends StatelessWidget
สร้างหน้าแสดงรายละเอียด Gunpla โดยใช้ StatelessWidget เพราะหน้านี้เป็นหน้าที่แสดงข้อมูลอย่างเดียว ไม่มีการเปลี่ยนแปลงข้อมูลภายในหน้า

final Gunpla gunpla;
สร้างตัวแปรสำหรับเก็บข้อมูลของกันพลาที่ต้องการแสดง

ตัวอย่างข้อมูลที่รับมา:

ชื่อ Gunpla
Grade
ราคา
สถานะ
รูปภาพ
วันที่ซื้อ

const GunplaDetailScreen({
  super.key,
  required this.gunpla
});

เป็น Constructor สำหรับรับข้อมูล Gunpla จากหน้าก่อนหน้า

โดยใช้ required หมายถึง ต้องส่งข้อมูล Gunpla เข้ามา ไม่สามารถปล่อยว่างได้

void _showFullImage(BuildContext context,String imagePath)

เป็นฟังก์ชันที่สร้างขึ้นเพื่อเปิดรูปภาพแบบเต็มหน้าจอเมื่อผู้ใช้กดที่รูป

Navigator.push(
    ใช้สำหรับเปลี่ยนหน้าใน Flutter

เมื่อกดรูป จะเปิดหน้าใหม่ขึ้นมา

InteractiveViewer(
    child:Image.asset(imagePath),
)
ใช้สำหรับทำให้รูปสามารถ:

ซูมเข้า
ซูมออก
เลื่อนดูรูป

ได้เหมือนการดูรูปในมือถือทั่วไป

Widget build(BuildContext context)   
เป็นส่วนที่ใช้สร้างหน้าตาของหน้า Gunpla Detail

final dateFormat = DateFormat('yyyy-MM-dd');
กำหนดรูปแบบวันที่ให้แสดงเป็น:

ปี-เดือน-วัน

ตัวอย่าง:
2023-02-10

return Scaffold(
    สร้างโครงสร้างพื้นฐานของหน้า เช่น

AppBar
Body

appBar:AppBar(
 title:Text(
  "${gunpla.id}-${gunpla.name}"
 ),
)
สร้างแถบด้านบนของหน้า

โดยแสดง:

ตัวอย่าง:

3-Wing Gundam Ver.Ka

Padding(
 padding:const EdgeInsets.all(16),

 เพิ่มระยะห่างรอบข้อมูล เพื่อให้หน้าจอดูไม่ติดขอบเกินไป


 Column(
    ใช้จัดเรียงข้อมูลจากบนลงล่าง

    Text(
"ID : ${gunpla.id}"
)
แสดงรหัสของ Gunpla

Text(
"Grade : ${gunpla.grade}"
)

แสดงระดับของโมเดล

Text(
"Status : ${gunpla.status}"
)

เเสดงสถานะ

Text(
"Price : ${gunpla.price} บาท"
)

เเสดงราคา

dateFormat.format(gunpla.purchaseDate)
เเสดงวันซื้อ

gunpla.assembledDate != null
เเสดงวันประกอบ

ListView.builder(
    ส่วนแสดงรูปภาพหลายรูป

    scrollDirection: Axis.horizontal
    กำหนดให้เลื่อนรูปภาพในแนวนอน

    itemCount: gunpla.imagePaths.length

    กำหนดจำนวนรูปที่จะสร้างจากจำนวนรูปที่มีใน List

    GestureDetector(
        ใช้ตรวจจับการสัมผัสของผู้ใช้

        onTap:()=>_showFullImage()
        เมื่อผู้ใช้กดรูป จะเรียกฟังก์ชันเปิดรูปเต็มหน้าจอ

        Image.asset(
 gunpla.imagePaths[index],
 fit:BoxFit.cover,
)
นำรูปจากโฟลเดอร์ assets มาแสดงบนหน้าจอ

BoxFit.cover

ช่วยให้รูปเต็มพื้นที่และไม่เสียสัดส่วน