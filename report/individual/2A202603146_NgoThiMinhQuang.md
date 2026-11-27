# Báo cáo Day 14 — Ngô Thị Minh Quang — 2A202603146

> Trạng thái: đã sửa, Save và xuất đủ tập A và B. Nhãn tham chiếu được sửa tay trên CVAT trước khi xuất và đo.

- Mã học viên dùng với `--student`: `146`
- `seed_tag` trong `frames_A.txt`: `393590736f`
- Tập A: 3 frame, 43 hộp tham chiếu. Tập B: 12 frame, 130 hộp tham chiếu; 129 hộp nằm trong phạm vi chấm 50 m.
- Bằng chứng dự đoán trước sweep: [commit 326c292](https://github.com/NgoThiMinhQuang/K5-L23-DAY14-NgoThiMinhQuang-2A202603146-PointPillarsPrelabel/commit/326c2923b37b053827567ad4a251cfc31d093d70).

## 1. Dự đoán trước sweep (bước 5b)

Giả thuyết ghi trước khi chạy `scripts/pp_sweep.py`. Giữ nguyên mục này sau khi có kết quả.

- Tham số dự kiến giảm công sửa nhiều nhất là `score_thr`; dự kiến tăng từ 0.1 lên khoảng 0.4. `min_points=5` là bộ lọc bổ sung cần kiểm chứng, không mặc định rằng càng nhiều điểm càng tốt.
- Cơ sở trước sweep: cấu hình gốc tạo 96 hộp trên A; cấu hình thử `score_thr=0.4, min_points=5` còn 57 hộp. Nhãn A do học viên sửa và xuất có 43 hộp (11, 20, 12 theo thứ tự s02f36, s04f25, s05f18). Ảnh chiếu camera/BEV còn cho thấy những hộp nghi vấn ở vùng cây và vật thể cần rà lại. Vì vậy giả thuyết là tăng ngưỡng sẽ giảm hộp thừa và giảm chi phí xóa. Chênh lệch số lượng không chứng minh tất cả hộp bị lọc là hộp thừa: vẫn có thể mất vật thật, nhất là người và xe hai bánh thưa điểm.
- Tiêu chí kiểm chứng: chi phí `0.3 × xóa + 1.0 × thêm + 0.5 × sửa` và leave-one-out. Một vật bị sót tốn hơn ba hộp thừa cần xóa, nên chỉ giảm số hộp chưa đủ để kết luận giảm công sửa.
- Bối cảnh thực nghiệm: trước sweep, task A đã được thay từ 96 hộp gốc sang 57 hộp đã lọc theo yêu cầu học viên, rồi học viên sửa tay trên bộ này. `pred_A.json` giữ nguyên bản gốc, `pred_A_filtered.json` giữ bản đã nạp CVAT. So sánh gốc/tuned vẫn dùng cùng `ref_A.json`, nhưng tham chiếu có thể chịu ảnh hưởng từ bộ pre-label đã lọc.

## 2. Tập A: sửa tay và tune

Nhãn tham chiếu được sửa trên CVAT rồi Save trước khi xuất. Việc kiểm cuboid dựa trên point cloud, ảnh camera và ba view Top/Side/Front; vật có người lái xe hai bánh được gán Cyclist với một hộp bao cả người và phương tiện.

Phép đo chỉ xét hộp có tâm cách LiDAR tối đa 50 m trên mặt phẳng ngang. Ghép dự đoán và tham chiếu với BEV IoU ít nhất 0.3. Hộp đã ghép được tính cần sửa khi sai lớp, lệch tâm ngang quá 0.3 m, lệch một kích thước quá 0.2 m hoặc lệch phương trục dài quá 10° (góc xét theo chu kỳ 180°). Chi phí là `0.3 × xóa + 1.0 × thêm + 0.5 × sửa`. Hướng đầu xe và độ cao đáy hộp vẫn cần kiểm trên CVAT; không coi công thức này là kiểm tra đầy đủ mọi lỗi 3D.

| Cấu hình | Xóa | Thêm | Sửa | Chi phí |
|---|---:|---:|---:|---:|
| Gốc | 57 | 4 | 5 | 23.6 |
| `best_config.json` | 7 | 7 | 4 | 11.1 |

- Tham số thay đổi: `score_thr` từ 0.1 lên 0.5. Giữ `min_points=0`, `passes=4`, `range_m=50` và các tham số còn lại ở mặc định. Lưới gồm 15 cấu hình: `score_thr=0.1,0.2,0.3,0.4,0.5` kết hợp `min_points=0,5,10`; xem [bảng sweep](../../d14_146/sweep.csv), [cấu hình đã chọn](../../d14_146/best_config.json) và [log sweep](../../d14_146/sweep_log.txt).
- `score_thr=0.5, min_points=0` và `score_thr=0.5, min_points=5` cùng chi phí 11.1 và cùng số xóa/thêm/sửa. Chọn cấu hình đầu tiên do script xếp hạng, không thêm bộ lọc điểm khi chưa có cải thiện đo được. `min_points=10` làm chi phí tăng lên 11.6 ở ngưỡng 0.5.
- Kết quả leave-one-out nguyên văn:

```text
s02f36: cấu hình chọn {'score_thr': '0.5', 'min_points': '0'} → 4.9 (tốt nhất có thể 4.9)
s04f25: cấu hình chọn {'score_thr': '0.5', 'min_points': '0'} → 1.6 (tốt nhất có thể 1.6)
s05f18: cấu hình chọn {'score_thr': '0.5', 'min_points': '0'} → 4.6 (tốt nhất có thể 4.5)
```

- Cấu hình được chọn giống nhau ở cả ba lượt giữ lại một frame để kiểm tra. Hai frame đạt mức tốt nhất trong lưới; s05f18 cao hơn mức tốt nhất 0.1 điểm. Kết quả cho thấy lựa chọn tương đối ổn định trong tập A, nhưng chỉ có 3 frame nên chưa đủ khẳng định tổng quát tốt trên B. Tổng chi phí leave-one-out là 11.1.

## 3. Trước/sau (bước 8)

![So sánh BEV cấu hình gốc bên trái và tuned bên phải trên s02f36](../../d14_146/compare/s02f36.jpg)

- `scripts/pp_compare.py` báo giảm **53%** chi phí sửa trên A. Tính từ chi phí tổng: `(23.6 - 11.1) / 23.6 × 100 = 52.97%`, làm tròn đến hai chữ số thập phân. Đây là mức giảm theo công thức chi phí, không phải phần trăm thời gian lao động thực tế.
- Dự đoán mục 1 đúng về chiều tác động của `score_thr`: tăng ngưỡng làm giảm chi phí. Tuy nhiên mức tốt nhất trong lưới là **0.5**, cao hơn mức dự kiến 0.4. Tại 0.4 và `min_points=5`, chi phí là 13.2; tại 0.5 và `min_points=0`, chi phí là 11.1. Bộ lọc `min_points=5` không tạo cải thiện bổ sung ở cấu hình thắng.
- Số hộp cần xóa giảm từ 57 xuống 7, giúp giảm 15.0 điểm chi phí. Số cần thêm tăng từ 4 lên 7, làm tăng 3.0 điểm; số cần sửa giảm từ 5 xuống 4, giảm 0.5 điểm. Tổng cộng giảm `15.0 - 3.0 + 0.5 = 12.5` điểm. Vì vậy không thể nói mọi hộp bị loại đều là hộp thừa hoặc khẳng định ngưỡng cao không gây bỏ sót.

| Frame A | Chi phí gốc | Chi phí tuned | Mức giảm |
|---|---:|---:|---:|
| s02f36 | 10.9 | 4.9 | 6.0 |
| s04f25 | 2.2 | 1.6 | 0.6 |
| s05f18 | 10.5 | 4.6 | 5.9 |
| Tổng | 23.6 | 11.1 | 12.5 |

Màu ảnh compare: xanh lá là hộp khớp, vàng cần chỉnh, đỏ cần xóa, xanh dương là vật trong tham chiếu bị dự đoán bỏ sót. Hai ảnh còn lại: [s04f25](../../d14_146/compare/s04f25.jpg), [s05f18](../../d14_146/compare/s05f18.jpg). Xem [log so sánh](../../d14_146/compare_log.txt).

## 4. Tập B

Đã tạo pre-label bằng `best_config.json` (`score_thr=0.5, min_points=0`) và nạp lên task D14-146-B số 41, Job 41 trên CVAT cá nhân. Dự đoán gồm đủ 12 frame và 159 cuboid dạng Shape; xem [pred_B.json](../../d14_146/pred_B.json). Sau khi sửa và Save, nhãn được xuất thành [ref_B.json](../../d14_146/ref_B.json). File trong repo là bằng chứng để chấm; CVAT local chỉ truy cập trên máy chạy dịch vụ. Có 12 ảnh kiểm tra được tạo tại máy trong `d14_146/png_B/`; thư mục này được `.gitignore` loại khỏi bài nộp theo đề.

| Frame B | Hộp dự đoán trước sửa | Hộp tham chiếu đã Save |
|---|---:|---:|
| s01f11 | 14 | 11 |
| s01f43 | 12 | 15 |
| s01f59 | 19 | 16 |
| s03f04 | 14 | 12 |
| s03f31 | 7 | 4 |
| s03f58 | 13 | 8 |
| s04f00 | 15 | 13 |
| s04f16 | 16 | 16 |
| s04f37 | 12 | 12 |
| s05f00 | 15 | 8 |
| s05f24 | 14 | 12 |
| s05f48 | 8 | 3 |
| Tổng | 159 | 130 |

Lệnh đo chạy từ gốc repo trong PowerShell, với `$DataVF` là đường dẫn đến thư mục chứa trực tiếp `sequence_01` đến `sequence_05`:

```powershell
$DataVF = Read-Host 'Nhap duong dan Data-VF chua sequence_01 den sequence_05'
.\.venv\Scripts\python.exe scripts/pp_prelabel.py --data "$DataVF" --frames d14_146/frames_B.txt --config d14_146/best_config.json --gt d14_146/ref_B.json
```

Kết quả:

| Xóa | Thêm | Sửa | Chi phí |
|---:|---:|---:|---:|
| 45 | 15 | 10 | 33.5 |

- `ref_B.json` được xuất trực tiếp từ nhãn đã Save của task 41, đủ 12 frame và 130 cuboid dạng Shape, không có Track. Toàn bộ 12 frame có khác biệt về lớp hoặc hình học so với `pred_B.json`; không dùng dự đoán thay tham chiếu.
- Lệnh đo tính 129 hộp tham chiếu trong phạm vi ngang 50 m, 159 hộp dự đoán và 114 cặp ghép. Một hộp tham chiếu nằm ngoài phạm vi đo nên tổng hộp trong file là 130, khác GT 129 trong log. Kết quả: `0.3 × 45 + 1.0 × 15 + 0.5 × 10 = 33.5`. Xem [log đo chính thức](../../d14_146/measure_B_log.txt) và [số liệu từng frame](../../d14_146/metrics_B.json).
- Theo tổng chi phí quy ước, Car đóng góp nhiều nhất: 28 hộp xóa, 4 hộp thêm và 6 hộp sửa, tương đương 15.4 điểm. Cyclist đứng sau với 17 xóa, 6 thêm, 2 sửa, tương đương 12.1 điểm. Trong nhóm vật bị bỏ sót cần thêm, Cyclist nhiều nhất (6 hộp); cần bao cả phương tiện và người lái trong một cuboid.

| Lớp | Xóa | Thêm | Sửa | Chi phí quy ước |
|---|---:|---:|---:|---:|
| Car | 28 | 4 | 6 | 15.4 |
| Cyclist | 17 | 6 | 2 | 12.1 |
| Pedestrian | 0 | 1 | 1 | 1.5 |
| Truck | 0 | 1 | 1 | 1.5 |
| Bus | 0 | 3 | 0 | 3.0 |
| Tổng | 45 | 15 | 10 | 33.5 |

Các thao tác trên được suy ra từ phép ghép giữa dự đoán và tham chiếu, không phải log số lần nhấp chuột. Khi cặp ghép sai lớp, thao tác sửa được phân theo lớp tham chiếu. Chưa đo thời gian thực tế và chưa chạy cấu hình gốc trên B, nên không khẳng định phần trăm tiết kiệm công sửa trên B.

## 5. Giới hạn

- Tập tune chỉ có 3 frame; kết quả leave-one-out chưa đủ đại diện cho các cảnh và loại vật thể khác trên B.
- Mô hình học trên KITTI, chỉ có Car/Cyclist/Pedestrian. Truck/Bus được suy ra bằng luật kích thước nên có thể sai lớp, sai kích thước hoặc bị chia thành nhiều hộp.
- Tham chiếu A do người sửa từ pre-label đã lọc (0.4, 5 điểm). Quy trình này có thể gây thiên lệch: vật đã bị lọc mất có thể không được bổ sung đầy đủ. Chất lượng tham chiếu cần kiểm camera và point cloud, không suy ra chỉ từ tổng số hộp.
- Chi phí là tổng trọng số quy ước, chỉ tính trong bán kính ngang 50 m; không phải phép đo thời gian sửa thật. Ghép hộp theo BEV IoU và các ngưỡng sai số cũng không thay thế việc rà 3D.
- Ngưỡng 0.5 là mức cao nhất đã thử; kết quả chỉ nói đây là mức tốt nhất trong lưới đã chạy. Không kết luận đây là tối ưu toàn cục hoặc có thể tiếp tục tăng ngưỡng mà không tăng bỏ sót.
