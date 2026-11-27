# Làm bài Day 14 — Ngô Thị Minh Quang — 2A202603146

## Tiến độ hiện tại

- A đã sửa và xuất đủ 3 frame: 11, 20, 12 hộp.
- Dự đoán 5b đã commit/push trước sweep: `326c2923b37b053827567ad4a251cfc31d093d70`. Giữ nguyên mục 1 báo cáo.
- Sweep 15 cấu hình đã xong. Chọn `score_thr=0.5, min_points=0`; chi phí A 23.6 → 11.1 (giảm 52.97%). Báo cáo đã có leave-one-out và ảnh compare.
- B đã nạp đủ 12 frame, 159 hộp lên **http://localhost:8080/tasks/41/jobs/41**.
- **Việc cần làm tiếp:** sửa tay đủ 12 frame B (chỉ số 0–11), thêm hộp sót bằng Shape, kiểm camera và Top/Side/Front, Save. Sau đó báo đã xong để xuất `ref_B.json`, đo B và hoàn tất báo cáo.
- Không cần chạy lại các bước tạo A/sweep/B bên dưới. Chưa có `ref_B.json`, bài chưa sẵn sàng nộp.

Mã dùng trong lệnh: **146**. Sản phẩm: `d14_146/`, task `D14-146-A` và `D14-146-B`.
Báo cáo: `report/individual/2A202603146_NgoThiMinhQuang.md`.
Các mục chưa có kết quả trong báo cáo được để trống; không coi đây là bài đã hoàn thành.

## 1. Chuẩn bị PowerShell

Mở terminal ở gốc repo. Chạy lại các biến này nếu mở terminal mới. Dùng trực tiếp Python trong `.venv` để không cần đổi execution policy.

```powershell
$env:PYTHONUTF8 = '1'
$Python = '.\.venv\Scripts\python.exe'
$DataVF = 'D:\K5-L23-DAY13-NgoThiMinhQuang-2A202603146-PointCloud-Cuboid-Lab\data\Data-VF\Data-VF'
$CvatHost = 'http://localhost:8080'
$CvatUser = 'Ngngothiminhquang'
```

Tên đăng nhập lấy từ cấu hình Day 13; nếu bạn đã đổi tài khoản, sửa `$CvatUser` cho đúng. Mật khẩu chỉ nhập ở lời nhắc của script, không ghi vào báo cáo hay Git.

```powershell
& $Python scripts/pp_selftest.py --data "$DataVF"
```

Chỉ tiếp tục khi in `TẤT CẢ OK`.

## 2. Chạy thử 6 frame chung

```powershell
& $Python scripts/pp_prelabel.py --data "$DataVF" --frames demo/frames_lec.txt --out out/lec.json --plot out/lec_png
& $Python scripts/pp_prelabel.py --data "$DataVF" --frames demo/frames_lec.txt --set score_thr=0.4 --set min_points=5 --out out/lec_filtered.json --plot out/lec_filtered_png
```

Mở cùng một frame trong hai thư mục ảnh để tự xem hộp nào bị lọc, vật thể thật nào bị sót.

## 3. Sinh frame riêng và pre-label A

**Cần bạn cung cấp:** SEED đúng do coach công bố cho buổi Day 14. Không dùng mã 146 làm SEED, trừ khi coach công bố đúng giá trị đó. Không sửa tay file frame. Không đưa SEED vào file commit.

```powershell
$LabSeed = Read-Host 'Nhap SEED Day 14 do coach cong bo'
& $Python scripts/vf_cvat.py day14 --student "146" --seed "$LabSeed" --data "$DataVF"
Remove-Variable LabSeed
& $Python scripts/pp_prelabel.py --data "$DataVF" --frames d14_146/frames_A.txt --out d14_146/pred_A.json --plot d14_146/png_A
```

Kiểm A có 3 frame, B có 12 frame và cả hai có `seed_tag=`.

## 4. Đưa A lên CVAT và sửa tay

Môi trường và pre-label A đã được chuẩn bị. Để nạp A bằng một lệnh, mở PowerShell tại gốc repo và chạy:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\tao_task_A_146.ps1
```

Nhập mật khẩu CVAT ở lời nhắc; ký tự không hiện là bình thường. Lệnh này chỉ nạp A, không sửa nhãn thay bạn và không xóa task cũ. Hoặc dùng lệnh đầy đủ bên dưới.

Môi trường và pre-label A đã được chuẩn bị. Để nạp A bằng một lệnh, mở PowerShell tại gốc repo và chạy:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\tao_task_A_146.ps1
```

Nhập mật khẩu CVAT ở lời nhắc; ký tự không hiện là bình thường. Lệnh này chỉ nạp A, không sửa nhãn thay bạn và không xóa task cũ. Hoặc dùng lệnh đầy đủ bên dưới.

**Cần bạn mở:** CVAT đã dùng Day 13. Nếu chạy qua Docker, mở Docker Desktop và khởi động bộ dịch vụ CVAT theo cấu hình Day 13. Đợi truy cập được http://localhost:8080 rồi tiếp tục. Không tạo lại hoặc xóa dữ liệu CVAT cũ.

```powershell
& $Python scripts/vf_cvat.py prelabel --student "146" --task A --data "$DataVF" --boxes d14_146/pred_A.json --host "$CvatHost" --user "$CvatUser"
```

**Dừng để bạn sửa tay:** mở Tasks → `D14-146-A` → job, kiểm đủ 3 frame.

1. Xem camera và point cloud, kiểm vật có tâm trong bán kính 50 m.
2. Xóa hộp thừa/trùng; thêm vật bị sót bằng **Cuboid → Shape**, không chọn Track.
3. Chọn đúng Car, Truck, Bus, Pedestrian, Cyclist. Xe bán tải là Truck; người đang lái xe máy là Cyclist; người dắt xe là Pedestrian.
4. Ở Top chỉnh tâm, dài/rộng và yaw; Side/Front chỉnh cao và đáy sát mặt đường. Căn hướng hộp theo đầu xe, đối chiếu camera.
5. Bấm **Save**, ghi số Items mỗi frame. Xem thêm `docs/GUIDELINE.md`.

Sau khi Save:

```powershell
& $Python scripts/vf_cvat.py reference --student "146" --task A --host "$CvatHost" --user "$CvatUser"
```

Chỉ tiếp tục khi xuất thành công `ref_A.json`; đối chiếu số hộp với Items.

## 5. Bạn viết dự đoán 5b, commit và push trước sweep

Mở báo cáo cá nhân, điền `seed_tag` lấy từ file frame. **Bạn tự viết mục 1** dựa trên ảnh BEV tập A: tham số muốn đổi và lý do. Theo `RULES.md`, đây là nội dung được chấm mà AI không viết thay. Mình có thể giải thích tham số và hỗ trợ diễn đạt ý bạn đã viết.

```powershell
git add report/individual/2A202603146_NgoThiMinhQuang.md
git commit -m "5b: dự đoán"
git push -u origin main
```

Kiểm commit đã lên GitHub thành công rồi mới chạy bước 6. Remote hiện đã trỏ repo cá nhân của bạn; không cần đổi origin.

## 6. Sweep và compare

```powershell
& $Python scripts/pp_sweep.py --data "$DataVF" --frames d14_146/frames_A.txt --gt d14_146/ref_A.json --grid score_thr=0.1,0.2,0.3,0.4,0.5 --grid min_points=0,5,10 --out d14_146/sweep.csv
& $Python scripts/pp_compare.py --data "$DataVF" --frames d14_146/frames_A.txt --gt d14_146/ref_A.json --tuned d14_146/best_config.json --out d14_146/compare
```

Lưu kết quả leave-one-out vào mục 2, điền số xóa/thêm/sửa và chi phí thực tế. **Bạn tự viết kết luận đối chiếu mục 3**, thêm ảnh thật từ `d14_146/compare/`. Không sửa dự đoán mục 1 sau sweep.

## 7. Tạo B và sửa tay 12 frame

```powershell
& $Python scripts/pp_prelabel.py --data "$DataVF" --frames d14_146/frames_B.txt --config d14_146/best_config.json --out d14_146/pred_B.json
& $Python scripts/vf_cvat.py prelabel --student "146" --task B --data "$DataVF" --boxes d14_146/pred_B.json --host "$CvatHost" --user "$CvatUser"
```

**Dừng để bạn sửa tay:** mở `D14-146-B`, kiểm đủ 12 frame như A rồi Save. Không dùng `--replace` vì sẽ mất nhãn đã sửa. Không chép `pred_B.json` thành `ref_B.json`.

## 8. Xuất B, đo và hoàn thiện báo cáo

```powershell
& $Python scripts/vf_cvat.py reference --student "146" --task B --host "$CvatHost" --user "$CvatUser"
```

Đợi lệnh in **Đã ghi**, kiểm đủ 12 frame rồi mới chạy:

```powershell
& $Python scripts/pp_prelabel.py --data "$DataVF" --frames d14_146/frames_B.txt --config d14_146/best_config.json --gt d14_146/ref_B.json
```

Điền số đo vào mục 4 và nêu giới hạn ở mục 5. Chi phí là `0.3 × xóa + 1.0 × thêm + 0.5 × sửa`, không phải giờ công đo thực tế.

## 9. Nộp bài

Kiểm toàn bộ danh sách trong `SUBMISSION.md`. Tên repo theo đề dùng đuôi `PointPillarsPrelabel`; remote hiện dùng `PointPillars-Prelabel`, nên kiểm và chỉnh tên repo trên GitHub theo yêu cầu trước khi nộp, rồi cập nhật remote theo URL mới. Không cần đổi tên thư mục máy.

```powershell
git status --short
git add d14_146 report
git commit -m "Day 14: bài nộp"
git push -u origin main
git rev-parse HEAD
```

Bạn nộp link **commit có SHA** lên LMS, hạn theo ngày lab thực tế: 12:00 trưa hôm sau (GMT+7). Không commit dữ liệu gốc, `.venv`, `third_party`, SEED hoặc mật khẩu. Nếu repo private, mời coach theo hướng dẫn lớp.
