<?php
// เปลี่ยน parameter ตัวสุดท้ายจาก mydatafp เป็น word
$connect = mysqli_connect("localhost", "root", "", "word");

// ตรวจสอบว่าเชื่อมต่อสำเร็จไหม
if (!$connect) {
    die("เชื่อมต่อฐานข้อมูลล้มเหลว: " . mysqli_connect_error());
}

// ถ้าเชื่อมต่อสำเร็จ จะไม่มีข้อความอะไรขึ้น (เพื่อให้หน้าเว็บสะอาด)
?>