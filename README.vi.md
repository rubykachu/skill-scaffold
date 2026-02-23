# skill-scaffold

Một meta-skill cho Cursor giúp tạo ra các skill AI chuyên biệt cho dự án của bạn từ codebase. Cài một lần, AI agent của bạn sẽ học được conventions, patterns và workflows của dự án.

## Đây là gì?

Hầu hết các AI coding agent đều bắt đầu từ con số không mỗi lần làm việc. Chúng không biết cấu trúc dự án, quy ước đặt tên, hay cách bạn thích viết test. **skill-scaffold** giải quyết vấn đề này.

Đây là một Cursor skill tạo ra các skill khác. Nó phân tích codebase và sinh ra một bộ skill được tùy chỉnh để dạy AI agent cách dự án của bạn hoạt động — stack bạn dùng gì, components được cấu trúc như thế nào, cách viết test, cách review code, và nhiều hơn nữa.

Sau khi setup xong, thay vì giải thích dự án mỗi phiên chat, bạn chỉ cần nói `/apply làm trang đăng nhập` và AI đã biết patterns của bạn.

## Cài đặt

Copy thư mục `skills/skill-scaffold` vào dự án của bạn:

```bash
cp -r skills/skill-scaffold /đường-dẫn-đến-dự-án/.cursor/skills/skill-scaffold
```

Sau khi cài đặt, skill sẽ nằm tại `.cursor/skills/skill-scaffold/` trong dự án của bạn.

## Bắt đầu nhanh

Mở Cursor trong dự án và chạy 3 lệnh này trong chat, từng lệnh một:

```
1. /skill-scaffold --init       ← thiết lập nền tảng
2. /agents-md-generator         ← tạo file quy ước
3. /skill-scaffold --start      ← sinh skill chuyên biệt cho dự án
```

### Bước 1 — Khởi tạo

```
/skill-scaffold --init
```

Thiết lập nền tảng:
- Tạo file `.cursorignore` để loại bỏ file nhạy cảm và nhiễu khỏi context của AI
- Deploy 3 prebuilt skill (brainstorming, multi-agent-brainstorming, AGENTS.md generator)

### Bước 2 — Tạo AGENTS.md

```
/agents-md-generator
```

Đây là bước AI đọc codebase và tạo các file quy ước `AGENTS.md` — một file root và các file theo từng module trong thư mục source. Những file này mô tả kiến trúc, quy ước và patterns của dự án ở định dạng mà AI agents có thể hiểu được.

Bước này quan trọng vì Bước 3 sử dụng những file này làm context để sinh các skill chính xác và phù hợp với dự án.

### Bước 3 — Sinh skills

```
/skill-scaffold --start
```

AI phát hiện stack của bạn, hỏi bạn muốn skill nào, rồi sinh chúng ra. Bạn sẽ có domain skills (frontend, backend, test, devops) và workflow skills (apply, reviewer, pr-description) — tất cả đều được tùy chỉnh cho dự án của bạn.

Vậy là xong. Dự án của bạn giờ đã sẵn sàng cho AI.

## Ví dụ Chat

Đây là một phiên setup điển hình:

### Khởi tạo dự án mới

> **Bạn:** `/skill-scaffold --init`
>
> **AI:** Bắt đầu init... Đã tạo `.cursorignore`. Deploy 3 prebuilt skill (brainstorming, multi-agent-brainstorming, agents-md-generator). Init hoàn tất.

> **Bạn:** `/agents-md-generator`
>
> **AI:** Đang phân tích codebase... Phát hiện Next.js frontend + Express backend. Đã tạo `AGENTS.md` ở root, `src/components/AGENTS.md`, `src/services/AGENTS.md`, `server/AGENTS.md`. Có đúng không?

> **Bạn:** Đúng rồi.

> **Bạn:** `/skill-scaffold --start`
>
> **AI:** Phát hiện: Fullstack (Next.js + Express + PostgreSQL). Đề xuất: frontend, backend, test, apply, reviewer, pr-description. Sinh tất cả?

> **Bạn:** Có, tất cả.
>
> **AI:** Đã sinh 6 skills. Tóm tắt: ...

### Sử dụng skills sau setup

> **Bạn:** `/apply thêm trang cài đặt người dùng với tùy chọn email`
>
> **AI:** *(route đến @frontend, tuân theo component patterns của bạn, dùng styling conventions của bạn)*

> **Bạn:** `/reviewer`
>
> **AI:** *(review thay đổi của bạn từ góc nhìn frontend, backend và test)*

> **Bạn:** `/pr-description`
>
> **AI:** *(sinh PR description từ git diff, điền vào PR template của bạn)*

### Cập nhật skill sau này

> **Bạn:** `/skill-scaffold --update frontend`
>
> **AI:** Đang phân tích lại frontend... Đã tái sinh `.cursor/skills/frontend/SKILL.md` với patterns đã cập nhật.

## Bạn nhận được gì

Sau khi hoàn thành 3 bước, dự án của bạn sẽ có:

**Prebuilt skills** — phổ quát, hoạt động trên mọi dự án:

| Skill | Công dụng | Kích hoạt |
|-------|-----------|-----------|
| brainstorming | Lên ý tưởng có cấu trúc trước khi bắt đầu code | `/brainstorming` |
| multi-agent-brainstorming | Thiết kế review đa góc nhìn cho quyết định phức tạp | *(leo thang từ brainstorming)* |
| agents-md-generator | Tạo và cập nhật các file quy ước AGENTS.md | `/agents-md-generator` |

**Domain skills** — được sinh từ codebase của bạn:

| Skill | Công dụng | Được sinh khi |
|-------|-----------|---------------|
| frontend | Patterns frontend, components, styling, routing của bạn | Dự án có frontend |
| backend | Patterns API, data layer, auth, xử lý lỗi của bạn | Dự án có backend |
| test | Framework test, cấu trúc file, patterns mock của bạn | Dự án có tests |
| devops | CI/CD, deployment, patterns infrastructure của bạn | Dự án có config DevOps |

**Workflow skills** — điều phối domain skills:

| Skill | Công dụng | Kích hoạt |
|-------|-----------|-----------|
| apply | Route các task triển khai đến đúng domain skill | `/apply` |
| reviewer | Code review đa góc nhìn sử dụng chuyên môn domain | `/reviewer` |
| pr-description | Sinh PR description từ git changes | `/pr-description` |

## Skills kết nối như thế nào

```
/brainstorming ──leo thang──→ /multi-agent-brainstorming

/apply ──route đến──→ /frontend, /backend, /test, /devops

/reviewer ──tham chiếu──→ /frontend, /backend, /test, /devops
/reviewer ──leo thang──→ /multi-agent-brainstorming (thay đổi rủi ro cao)
```

## Cập nhật Skills

### Khi skill-scaffold được cập nhật

Pull phiên bản mới nhất, rồi reload:

```
/skill-scaffold --update
```

Lệnh này đọc lại SKILL.md đã cập nhật để AI nhận các template mới, prebuilt skills mới, hoặc thay đổi workflow.

### Khi codebase của bạn thay đổi

Nếu bạn thêm module mới, refactor kiến trúc, hoặc cập nhật AGENTS.md, hãy tái sinh các skill cụ thể:

```
/skill-scaffold --update frontend
/skill-scaffold --update test
/skill-scaffold --update reviewer
```

Mỗi lệnh phân tích lại các phần liên quan của codebase và tái sinh skill đó. Không cần chạy lại toàn bộ setup.

### Khi nào nên cập nhật

- Bạn thêm module lớn mới hoặc thay đổi cấu trúc dự án
- Bạn cập nhật các file AGENTS.md
- Một domain skill cảm giác cũ hoặc không khớp với patterns hiện tại
- Bạn muốn sinh một skill bạn đã bỏ qua khi setup ban đầu (ví dụ: `test` hoặc `devops`)

## Theo dõi Tiến trình

Cả `--init` và `--start` đều tạo file plan trong `$HOME/.cursor/plans/` để theo dõi tiến trình. Nếu phiên AI của bạn bị gián đoạn giữa chừng setup, chỉ cần chạy lại lệnh đó — nó sẽ tiếp tục từ nơi đã dừng.

## Tham khảo Lệnh

| Lệnh | Công dụng |
|------|-----------|
| `/skill-scaffold --init` | Setup lần đầu: `.cursorignore` + prebuilt skills |
| `/skill-scaffold --start` | Phát hiện stack, sinh domain và workflow skills |
| `/skill-scaffold --update` | Reload skill-scaffold sau khi được cập nhật |
| `/skill-scaffold --update <skill>` | Tái sinh một skill cụ thể |
| `/agents-md-generator` | Tạo hoặc cập nhật các file quy ước AGENTS.md |
| `/brainstorming` | Lên ý tưởng có cấu trúc trước khi code |
| `/apply` | Route triển khai đến domain skills |
| `/reviewer` | Code review đa góc nhìn |
| `/pr-description` | Sinh PR description từ git diff |

## Giấy phép

MIT
