<?php
require('dbconnect.php');

echo "<h1>Assignment 5: SQL Database Query</h1>";
echo "<b>จัดทำโดย:</b> Pannathon Phetthong | <b>รหัส:</b> 68105308<br><hr>";

// ฟังก์ชันแสดงตารางอัตโนมัติ (เวอร์ชันเพิ่มลูกน้ำและหน่วย)
function showTable($title, $conn, $query) {
    echo "<h3>$title</h3>";
    $result = mysqli_query($conn, $query);
    
    if ($result && mysqli_num_rows($result) > 0) {
        echo "<table border='1' style='border-collapse: collapse; width: 100%;'>";
        $fields = mysqli_fetch_fields($result);
        
        // แสดงหัวตาราง
        echo "<tr style='background: #f2f2f2;'>";
        foreach ($fields as $f) {
            echo "<th style='padding: 8px;'>$f->name</th>";
        }
        echo "</tr>";
        
        // แสดงข้อมูลในแถว
        while($row = mysqli_fetch_assoc($result)) {
            echo "<tr>";
            foreach ($row as $key => $data) {
                echo "<td style='padding: 8px;'>";
                
                // เช็คว่าเป็นตัวเลข และไม่ใช่คอลัมน์ที่เป็น ID หรือ ปี
                if (is_numeric($data) && $key != "ID" && $key != "IndepYear" && $key != "Code") {
                    echo number_format($data); // ใส่ลูกน้ำ
                    
                    // ใส่หน่วยต่อท้าย
                    if ($key == "Population") echo " คน";
                    if ($key == "Percentage") echo " %";
                    if ($key == "GNP" || $key == "GNPOld") echo " ล้าน USD";
                } else {
                    echo $data;
                }
                
                echo "</td>";
            }
            echo "</tr>";
        }
        echo "</table>";
    } else { 
        echo "<p style='color: red;'>ไม่พบข้อมูลสำหรับคำสั่งนี้ หรือ ตารางยังไม่มีข้อมูล</p>"; 
    }
    echo "<br><hr>";
}

// --- รันโจทย์ 15 ข้อ ---
showTable("ข้อ 1: ข้อมูลทั้งหมดจากตาราง city", $connect, "SELECT * FROM city");
showTable("ข้อ 2: ชื่อเมืองและเขต", $connect, "SELECT Name, District FROM city");
showTable("ข้อ 3: เมืองในประเทศไทย (THA)", $connect, "SELECT * FROM city WHERE CountryCode = 'THA'");
showTable("ข้อ 4: เมืองที่ประชากร > 1 ล้าน", $connect, "SELECT * FROM city WHERE Population > 1000000");
showTable("ข้อ 5: เมืองใน BEL ที่ประชากร > 2 ล้าน", $connect, "SELECT * FROM city WHERE CountryCode = 'BEL' AND Population > 2000000");
showTable("ข้อ 6: ชื่อประเทศและทวีป", $connect, "SELECT Name, Continent FROM country");
showTable("ข้อ 7: ประเทศในทวีป Asia", $connect, "SELECT * FROM country WHERE Continent = 'Asia'");
showTable("ข้อ 8: ภูมิภาค SE Asia และประชากร > 50 ล้าน", $connect, "SELECT * FROM country WHERE Region = 'Southeast Asia' AND Population > 50000000");
showTable("ข้อ 9: อายุขัยเฉลี่ย > 80 ปี", $connect, "SELECT * FROM country WHERE LifeExpectancy > 80");
showTable("ข้อ 10: ประเทศที่ไม่มีปีเอกราช", $connect, "SELECT * FROM country WHERE IndepYear IS NULL");
showTable("ข้อ 11: GNP ปัจจุบัน > GNP เก่า", $connect, "SELECT * FROM country WHERE GNP > GNPOld");
showTable("ข้อ 12: ภาษาที่ใช้ใน USA", $connect, "SELECT * FROM countrylanguage WHERE CountryCode = 'USA'");
showTable("ข้อ 13: ภาษาที่เป็นภาษาทางการ", $connect, "SELECT * FROM countrylanguage WHERE IsOfficial = 'T'");
showTable("ข้อ 14: ภาษาที่มีคนใช้ > 50%", $connect, "SELECT * FROM countrylanguage WHERE Percentage > 50");
showTable("ข้อ 15: ภาษาไม่ทางการที่มีคนใช้ > 30%", $connect, "SELECT * FROM countrylanguage WHERE IsOfficial = 'F' AND Percentage > 30");

?>
