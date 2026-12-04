# Thailand PM2.5 Data ELT Pipeline (GISTDA API to SQL Server)

โปรเจกต์ระบบดึงข้อมูลค่าฝุ่น PM2.5 รายจังหวัดทั่วประเทศแบบอัตโนมัติจาก GISTDA Open API และนำเข้าสู่ฐานข้อมูล SQL Server เพื่อทำความสะอาดและจัดระเบียบข้อมูลให้พร้อมสำหรับการวิเคราะห์และนำไปใช้ต่อไป

## เครื่องมือที่ใช้
- **Python (`requests`, `pandas`)**: ดึงข้อมูล JSON จาก REST API และส่งออกเป็นไฟล์ CSV
- **Microsoft SQL Server**: นำเข้าข้อมูลไฟล์ CSV ผ่าน `BULK INSERT` และทำ Data Transformation

## ขั้นตอนการทำงาน Pipeline (ELT Workflow)
1. **Extract (`gistda_pm2.5.py`)**: เชื่อมต่อ GISTDA API (`getPm25byProvince`) แปลงข้อมูล JSON เป็นตารางและบันทึกเป็นไฟล์ CSV
2. **Load (`elt_pm2.5.sql`)**: นำเข้าข้อมูลดิบลงตาราง Staging (`raw_pm25`)
3. **Transform (`elt_pm2.5.sql`)**: สร้างตาราง (`clean_pm25`) โดยปรับปรุงข้อมูลดังนี้:
   - แยกคอลัมน์วันที่ (`Local_date`) และเวลา (`Local_time`) ออกจากกัน
   - จัดรูปแบบค่า PM2.5 รายชั่วโมงและเฉลี่ย 24 ชั่วโมง เป็นทศนิยม 1 ตำแหน่ง
   - จัดระดับคุณภาพอากาศ (`air_quality_level`) ตามเกณฑ์มาตรฐานของกรมควบคุมมลพิษ (ดีมาก ถึง มีผลกระทบต่อสุขภาพ)


แหล่งข้อมูล: สำนักงานพัฒนาเทคโนโลยีอวกาศและภูมิสารสนเทศ (องค์การมหาชน) - GISTDA Open Data
