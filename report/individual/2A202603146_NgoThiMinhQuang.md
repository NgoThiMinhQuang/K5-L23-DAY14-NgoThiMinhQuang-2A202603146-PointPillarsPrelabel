# Báo cáo Day 14 — Ngô Thị Minh Quang — 2A202603146

> Trạng thái: đã sửa và xuất nhãn tập A; tập B chưa hoàn thành. Nhãn tham chiếu được sửa tay trên CVAT trước khi xuất và đo.

- Mã học viên dùng với `--student`: `146`
- `seed_tag` trong `frames_A.txt`: `393590736f`

## 1. Dự đoán trước sweep (bước 5b)

Giả thuyết ghi trước khi chạy `scripts/pp_sweep.py`. Giữ nguyên mục này sau khi có kết quả.

- Tham số dự kiến giảm công sửa nhiều nhất là `score_thr`; dự kiến tăng từ 0.1 lên khoảng 0.4. `min_points=5` là bộ lọc bổ sung cần kiểm chứng, không mặc định rằng càng nhiều điểm càng tốt.
- Cơ sở trước sweep: cấu hình gốc tạo 96 hộp trên A; cấu hình thử `score_thr=0.4, min_points=5` còn 57 hộp. Nhãn A do học viên sửa và xuất có 43 hộp (11, 20, 12 theo thứ tự s02f36, s04f25, s05f18). Ảnh chiếu camera/BEV còn cho thấy những hộp nghi vấn ở vùng cây và vật thể cần rà lại. Vì vậy giả thuyết là tăng ngưỡng sẽ giảm hộp thừa và giảm chi phí xóa. Chênh lệch số lượng không chứng minh tất cả hộp bị lọc là hộp thừa: vẫn có thể mất vật thật, nhất là người và xe hai bánh thưa điểm.
- Tiêu chí kiểm chứng: chi phí `0.3 × xóa + 1.0 × thêm + 0.5 × sửa` và leave-one-out. Một vật bị sót tốn hơn ba hộp thừa cần xóa, nên chỉ giảm số hộp chưa đủ để kết luận giảm công sửa.
- Bối cảnh thực nghiệm: trước sweep, task A đã được thay từ 96 hộp gốc sang 57 hộp đã lọc theo yêu cầu học viên, rồi học viên sửa tay trên bộ này. `pred_A.json` giữ nguyên bản gốc, `pred_A_filtered.json` giữ bản đã nạp CVAT. So sánh gốc/tuned vẫn dùng cùng `ref_A.json`, nhưng tham chiếu có thể chịu ảnh hưởng từ bộ pre-label đã lọc.

## 2. Tập A: sửa tay và tune

| Cấu hình | Xóa | Thêm | Sửa | Chi phí |
|---|---:|---:|---:|---:|
| Gốc | | | | |
| `best_config.json` | | | | |

- Tham số đã đổi trong `best_config.json`: ...
- Kết quả leave-one-out (dán các dòng `scripts/pp_sweep.py` in ra): ...
- Cấu hình có ổn định trên từng frame không? Vì sao tôi vẫn chọn (hoặc không chọn) nó: ...

## 3. Trước/sau (bước 8)

![so sánh](../../d14_146/compare/<frame>.jpg)

- `scripts/pp_compare.py` báo giảm (hoặc tăng) ...% công sửa trên tập A.
- Dự đoán ở mục 1 đúng hay sai? Giải thích bằng số box xóa/thêm/sửa: ...

## 4. Tập B

Số đo từ `scripts/pp_prelabel.py --frames d14_146/frames_B.txt --config d14_146/best_config.json --gt d14_146/ref_B.json`:

| Xóa | Thêm | Sửa | Chi phí |
|---:|---:|---:|---:|
| | | | |

- Loại box tốn công sửa nhất ở tập B: ...

## 5. Giới hạn

- Nêu ít nhất 2 giới hạn (ví dụ: chỉ 3 frame tune; model KITTI không có Truck/Bus; chi phí là công thức, chưa phải thời gian sửa thật): ...
