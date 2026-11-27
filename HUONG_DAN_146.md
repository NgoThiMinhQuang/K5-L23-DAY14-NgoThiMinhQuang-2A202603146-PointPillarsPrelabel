# Hồ sơ bài nộp Day 14 — Ngô Thị Minh Quang

- MSSV: **2A202603146**; mã chọn frame: **146**.
- Repo: [K5-L23-DAY14-NgoThiMinhQuang-2A202603146-PointPillarsPrelabel](https://github.com/NgoThiMinhQuang/K5-L23-DAY14-NgoThiMinhQuang-2A202603146-PointPillarsPrelabel).
- Báo cáo hoàn chỉnh: [2A202603146_NgoThiMinhQuang.md](report/individual/2A202603146_NgoThiMinhQuang.md).

## Kết quả đã lưu

| Nội dung | Kết quả | File bằng chứng |
|---|---|---|
| Chọn frame | A: 3; B: 12; seed_tag 393590736f | [frames_A.txt](d14_146/frames_A.txt), [frames_B.txt](d14_146/frames_B.txt) |
| Nhãn A đã sửa | 43 hộp | [ref_A.json](d14_146/ref_A.json) |
| Dự đoán trước sweep | Commit 326c292, giữ nguyên mục 1 báo cáo | [commit dự đoán](https://github.com/NgoThiMinhQuang/K5-L23-DAY14-NgoThiMinhQuang-2A202603146-PointPillarsPrelabel/commit/326c2923b37b053827567ad4a251cfc31d093d70) |
| Tune | 15 cấu hình; chọn score_thr=0.5, min_points=0 | [sweep.csv](d14_146/sweep.csv), [best_config.json](d14_146/best_config.json) |
| Chi phí trên A | 23.6 → 11.1, giảm 52.97% theo công thức | [compare_log.txt](d14_146/compare_log.txt), [ảnh so sánh](d14_146/compare/s02f36.jpg) |
| Pre-label B | 12 frame, 159 hộp | [pred_B.json](d14_146/pred_B.json) |
| Nhãn B đã sửa | 12 frame, 130 hộp; 129 hộp trong 50 m | [ref_B.json](d14_146/ref_B.json) |
| Chi phí trên B | Xóa 45, thêm 15, sửa 10; tổng 33.5 | [measure_B_log.txt](d14_146/measure_B_log.txt), [metrics_B.json](d14_146/metrics_B.json) |

Nhãn tham chiếu đã được xuất từ CVAT sau khi Save. Các số xóa/thêm/sửa là số suy ra từ phép ghép hộp, không phải số lần nhấp chuột hoặc thời gian sửa thật. Chỉ báo cáo mức giảm trên A; chưa đo mức giảm so với cấu hình gốc trên B.

`pred_A.json` là dự đoán gốc 96 hộp. `pred_A_filtered.json` là bản thử 57 hộp đã nạp vào task A trước khi sửa tay. Giữ cả hai để đối chiếu đúng quy trình. Ảnh `png_A/`, `png_A_filtered/`, `png_B/` chỉ nằm tại máy và được bỏ qua theo `.gitignore`; ba ảnh `compare/*.jpg` đã có trong repo.

## Nộp LMS

Các file bắt buộc theo [SUBMISSION.md](SUBMISSION.md) đã có trong repo. Lấy SHA của commit cuối đã push bằng:

```powershell
git rev-parse HEAD
```

Nộp link dạng `https://github.com/NgoThiMinhQuang/K5-L23-DAY14-NgoThiMinhQuang-2A202603146-PointPillarsPrelabel/commit/<SHA>` lên LMS. Nếu đã nộp link cũ, cập nhật thành link commit mới. Không dùng link nhánh main thay cho link commit.

Không cần tạo lại task, chạy lại sweep hoặc ghi đè nhãn đã sửa. Giữ nguyên danh sách frame và mục dự đoán 5b. Hướng dẫn thao tác gốc vẫn có trong [README.md](README.md) và [guideline cuboid](docs/GUIDELINE.md).
