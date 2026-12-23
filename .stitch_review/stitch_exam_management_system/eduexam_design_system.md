---
name: "EduExam — Academic Editorial"
description: "Hệ thống thiết kế sắc nét, độ tương phản cao dành cho nền tảng quản lý và khảo thí trực tuyến của giảng viên."
---

## Overview

**EduExam** mang phong cách **Editorial Sharp** kết hợp giữa sự rõ ràng của giấy thi học thuật và cấu trúc kỹ thuật chính xác. Giao diện ưu tiên nền giấy sáng (`#FFFFFF` và `#F9F9F9`), viền mảnh 1px sắc nét, không đổ bóng rườm rà, giúp giảng viên tập trung tuyệt đối vào việc rà soát nội dung câu hỏi, phát hiện lỗi định dạng file `.docx` và đọc hiểu dữ liệu thống kê sau kỳ thi.

Đối tượng sử dụng là giảng viên đại học và cao đẳng cần thao tác nhanh, chính xác trên máy tính (1280px+) với mật độ thông tin thoáng, khoảng trắng rộng rãi và phân cấp chữ rõ ràng cho tiếng Việt.

## Colors

Bảng màu sử dụng **Cobalt** làm màu chủ đạo cho các hành động chính (Import, Xuất bản đề thi), **Emerald** cho trạng thái hợp lệ và đã xuất bản, **Crimson** cho lỗi định dạng `.docx` cần hủy bỏ, và **Terracotta** cho cảnh báo rà soát chính tả.

- **Primary (Cobalt):** Đại diện cho sự tin cậy học thuật và các thao tác điều hướng, xuất bản chính.
- **Secondary (Emerald):** Biểu thị trạng thái kiểm tra hợp lệ, đáp án đúng, và đề thi đang mở cho sinh viên.
- **Tertiary (Terracotta):** Cảnh báo nhẹ cho từ nghi ngờ sai chính tả hoặc lưu ý cần kiểm tra.
- **Error (Crimson):** Báo lỗi nghiêm trọng khi đọc file `.docx` (thiếu tag, sai thứ tự câu, trùng lặp nội dung).

```yaml
colors:
  light:
    primary: "#0037B0"
    on-primary: "#FFFFFF"
    primary-container: "#1D4ED8"
    on-primary-container: "#FFFFFF"
    secondary: "#006C4A"
    on-secondary: "#FFFFFF"
    secondary-container: "#82F5C1"
    on-secondary-container: "#002114"
    tertiary: "#7F2500"
    on-tertiary: "#FFFFFF"
    tertiary-container: "#FFDBCF"
    on-tertiary-container: "#390C00"
    error: "#BA1A1A"
    on-error: "#FFFFFF"
    error-container: "#FFDAD6"
    on-error-container: "#410002"
    background: "#F9F9F9"
    on-background: "#1A1C1C"
    surface: "#F9F9F9"
    surface-dim: "#DADADA"
    surface-bright: "#FFFFFF"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#F3F3F4"
    surface-container: "#EEEEEE"
    surface-container-high: "#E8E8E8"
    surface-container-highest: "#E2E2E2"
    on-surface: "#1A1C1C"
    surface-variant: "#E0E1F4"
    on-surface-variant: "#434655"
    outline: "#747686"
    outline-variant: "#C4C5D7"
    inverse-surface: "#2F3131"
    inverse-on-surface: "#F0F1F1"
    inverse-primary: "#B7C4FF"
  dark:
    primary: "#B7C4FF"
    on-primary: "#002682"
    primary-container: "#1D4ED8"
    on-primary-container: "#FFFFFF"
    secondary: "#68DBA9"
    on-secondary: "#003825"
    secondary-container: "#25A475"
    on-secondary-container: "#002114"
    tertiary: "#FFB59C"
    on-tertiary: "#5C1900"
    tertiary-container: "#A73400"
    on-tertiary-container: "#FFC9B7"
    error: "#FFB4AB"
    on-error: "#690005"
    error-container: "#93000A"
    on-error-container: "#FFDAD6"
    background: "#121414"
    on-background: "#E2E2E2"
    surface: "#121414"
    surface-dim: "#121414"
    surface-bright: "#37393A"
    surface-container-lowest: "#0C0F0F"
    surface-container-low: "#1A1C1C"
    surface-container: "#1E2020"
    surface-container-high: "#282A2B"
    surface-container-highest: "#333535"
    on-surface: "#E2E2E2"
    surface-variant: "#434655"
    on-surface-variant: "#C4C5D7"
    outline: "#8E90A0"
    outline-variant: "#434655"
    inverse-surface: "#E2E2E2"
    inverse-on-surface: "#2F3131"
    inverse-primary: "#2151DA"
```

## Typography

Hệ thống sử dụng bộ ba **Space Grotesk** (tiêu đề kỹ thuật rõ nét), **Geist** (nội dung tiếng Việt dễ đọc, thoáng mắt khi rà soát đề thi dài) và **Geist Mono** (mã đề, tag định dạng `[Q1]`, số thứ tự, số liệu thống kê `tabular-nums`).

```yaml
typography:
  display-lg:
    fontFamily: "Space Grotesk"
    fontSize: 40px
    fontWeight: 700
    lineHeight: 48px
    letterSpacing: -0.75px
  display-lg-mobile:
    fontFamily: "Space Grotesk"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.5px
  headline-lg:
    fontFamily: "Space Grotesk"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 36px
    letterSpacing: -0.5px
  headline-md:
    fontFamily: "Space Grotesk"
    fontSize: 22px
    fontWeight: 600
    lineHeight: 28px
    letterSpacing: -0.25px
  title-lg:
    fontFamily: "Space Grotesk"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  title-md:
    fontFamily: "Geist"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Geist"
    fontSize: 16px
    fontWeight: 400
    lineHeight: 24px
    letterSpacing: 0px
  body-md:
    fontFamily: "Geist"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Geist"
    fontSize: 14px
    fontWeight: 500
    lineHeight: 20px
    letterSpacing: 0px
  label-md:
    fontFamily: "Geist"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0.25px
  label-sm:
    fontFamily: "Geist"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 14px
    letterSpacing: 0.4px
  mono-md:
    fontFamily: "Geist Mono"
    fontSize: 13px
    fontWeight: 500
    lineHeight: 18px
    letterSpacing: 0px
  mono-sm:
    fontFamily: "Geist Mono"
    fontSize: 12px
    fontWeight: 400
    lineHeight: 16px
    letterSpacing: 0px
```

## Layout & Spacing

Giao diện máy tính sử dụng thanh điều hướng bên trái cố định rộng `220px` (Left Compact Sidebar) kết hợp vùng nội dung chính thoáng đãng theo nhịp **Editorial Airy** (khoảng cách giữa các khối lớn `32px`–`40px`, lề trang `32px`). Trên màn hình nhỏ hơn `1024px`, thanh bên thu gọn hoặc chuyển thành menu kéo.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 16px
  gutter-lg: 24px
  gutter-xl: 32px
  section: 40px
  page-margin: 32px
```

## Elevation & Depth

Hệ thống áp dụng chiến lược **Editorial Sharp**: không sử dụng đổ bóng (zero shadows). Phân tầng chiều sâu được tạo hoàn toàn bằng **đường viền mảnh 1px** (`border-light-outline-variant`) kết hợp phân lớp màu nền (`surface` -> `surface-container-lowest` cho thẻ nội dung chính -> `surface-container-low` cho thanh bên và vùng phụ).

## Shapes

Các góc bo vuông vức, sắc nét (`4px`) cho thẻ, nút bấm, ô nhập liệu và bảng biểu nhằm nhấn mạnh tính nghiêm túc, chính xác của môi trường học thuật. Nhãn trạng thái (badge/chip) dùng bo nhẹ `4px` hoặc `9999px` cho chỉ báo đếm số.

```yaml
rounded:
  none: 0px
  sm: 2px
  DEFAULT: 4px
  md: 6px
  lg: 8px
  full: 9999px
```

## Motion & Micro-interaction

Chuyển động nhanh, dứt khoát và tiết chế. Chỉ áp dụng chuyển đổi màu sắc và độ mờ (`opacity`, `color`, `background-color`, `border-color`) khi hover hoặc chuyển tab; không sử dụng hiệu ứng phóng to hay nảy gây mất tập trung khi đọc đề thi.

```yaml
motion:
  state-change:
    duration: 120ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 200ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  surface-exit:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.3, 0, 1, 1)
```

## Voice & Content Strategy

- **Giọng văn:** Rõ ràng, chuyên nghiệp, trực diện bằng tiếng Việt học thuật. Không dùng từ ngữ sáo rỗng hay khẩu hiệu tiếp thị.
- **Viết hoa:** Viết hoa đầu câu (Sentence case) cho tiêu đề, nút bấm và nhãn điều hướng (ví dụ: `Tải lên file .docx`, `Xuất bản đề thi`, `Kiểm tra chính tả`).
- **Nhãn hành động:** Luôn dùng động từ cụ thể gắn với kết quả (`Tải đề thi lên`, `Lưu chỉnh sửa`, `Bắt đầu cho phép thi`), tránh từ chung chung như `OK` hay `Xác nhận`.
- **Thông báo lỗi:** Chỉ rõ vị trí dòng/câu, nguyên nhân định dạng (`Thiếu tag [ANS] ở Câu 14`, `Trùng nội dung với Câu 03`) và hướng dẫn giảng viên sửa file `.docx` trước khi tải lại.
- **Số liệu:** Dùng `tabular-nums` cho điểm trung bình (`7.42`), số lượt làm bài (`148 lượt`), tỷ lệ sai (`68.5%`).

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Table** → `@components/table.html` — `table-standard`, `table-interactive`, `table-selectable`
- **Toggle** → `@components/toggle.html` — `toggle-standard`, `toggle-label`, `toggle-description`
