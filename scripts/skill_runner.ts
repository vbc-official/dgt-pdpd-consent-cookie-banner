import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "085",
  "slug": "dgt-pdpd-consent-cookie-banner",
  "title": "Thiết kế cơ chế xin sự đồng ý tách bạch, Cookie Banner và quyền xóa dữ liệu",
  "description": "Thiết kế luồng thu thập sự đồng ý (Consent) đúng chuẩn tự nguyện, tách bạch theo từng mục đích, xây dựng Cookie Banner không ép buộc và quy trình thực hiện quyền rút lại sự đồng ý, xóa dữ liệu trong 72 giờ.",
  "category": "TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Danh sách điểm thu thập dữ liệu",
      "detail": "Các form đăng ký, checkout, chatbox, form tuyển dụng, landing page và SDK theo dõi trên web/app."
    },
    {
      "field": "Danh mục Cookie & Tracker",
      "detail": "Phân loại Cookie thiết yếu (Essential), Phân tích (Analytics) và Tiếp thị/Quảng cáo (Marketing)."
    },
    {
      "field": "Kênh tiếp nhận yêu cầu quyền",
      "detail": "Email DPO, form yêu cầu trực tuyến hoặc nút Xóa tài khoản trong ứng dụng."
    },
    {
      "field": "Kiến trúc lưu trữ Consent Log",
      "detail": "Cách ghi nhận timestamp, IP/UserID, phiên bản chính sách và lựa chọn cụ thể của từng người dùng."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm toán toàn bộ điểm thu thập dữ liệu và Cookie/SDK",
      "actions": [
        "Quét toàn bộ cookie, pixel (Meta Pixel, Google Ads, TikTok Pixel) và SDK bên thứ ba đang chạy trước khi người dùng bấm đồng ý.",
        "Phân loại mục đích xử lý dữ liệu: Mục đích cốt lõi thực hiện hợp đồng vs. Mục đích tiếp thị, cá nhân hóa, chia sẻ bên thứ ba."
      ]
    },
    {
      "stepTitle": "Thiết kế Thông báo xử lý dữ liệu và Checkbox đồng ý tách bạch",
      "actions": [
        "Hiển thị thông báo rõ: loại dữ liệu thu thập, mục đích, tổ chức xử lý, bên thứ ba liên quan và quyền của chủ thể dữ liệu.",
        "Tạo các checkbox riêng biệt cho từng mục đích (đặc biệt tách riêng mục đích tiếp thị/quảng cáo và xử lý dữ liệu nhạy cảm), tuyệt đối không tích sẵn."
      ]
    },
    {
      "stepTitle": "Xây dựng Cookie Banner chuẩn pháp lý",
      "actions": [
        "Thiết kế Cookie Banner có 3 lựa chọn rõ ràng: Chấp nhận tất cả, Từ chối tất cả (trừ cookie thiết yếu) và Tùy chỉnh chi tiết.",
        "Cấu hình kỹ thuật chặn kích hoạt các script Analytics/Marketing cho đến khi người dùng chủ động bấm đồng ý."
      ]
    },
    {
      "stepTitle": "Thiết lập cơ chế lưu trữ bằng chứng đồng ý (Consent Log)",
      "actions": [
        "Ghi log bất biến mỗi lần người dùng cấp hoặc rút lại sự đồng ý: UserID, thời gian, phiên bản Chính sách bảo mật, trạng thái từng mục đích.",
        "Đảm bảo có thể trích xuất bằng chứng đồng ý trong vòng vài phút khi có tranh chấp hoặc thanh tra."
      ]
    },
    {
      "stepTitle": "Xây dựng luồng thực thi quyền rút lại đồng ý và xóa dữ liệu (SLA 72h)",
      "actions": [
        "Cung cấp nút Rút lại đồng ý / Yêu cầu xóa dữ liệu dễ tiếp cận tương đương lúc cấp đồng ý.",
        "Thiết lập quy trình tự động hoặc bán tự động xác minh chủ thể và xóa/ẩn danh dữ liệu trên cả hệ thống chính lẫn bên thứ ba trong vòng 72 giờ."
      ]
    }
  ],
  "rules": [
    "Quy tắc Im lặng != Đồng ý: Không có hành động tích chọn chủ động đồng nghĩa với việc KHÔNG được phép xử lý dữ liệu ngoài phạm vi miễn trừ luật định.",
    "SLA thực thi quyền: Phản hồi và thực hiện yêu cầu cung cấp, chỉnh sửa, hạn chế hoặc xóa dữ liệu trong vòng 72 giờ kể từ khi nhận yêu cầu hợp lệ.",
    "Quy tắc Cookie: Cookie thiết yếu (duy trì giỏ hàng, đăng nhập) được phép chạy mặc định; Cookie quảng cáo/phân tích chỉ chạy khi có Opt-in."
  ],
  "pitfalls": [
    "Gắn Cookie Banner chỉ có mỗi nút Đã hiểu hoặc Tôi đồng ý mà không có nút Từ chối hay Tùy chỉnh.",
    "Vẫn bắn dữ liệu sang Meta Pixel / Google Analytics ngay khi trang vừa tải xong trước khi người dùng bấm nút trên Cookie Banner.",
    "Xóa tài khoản trên giao diện nhưng không xóa hoặc ẩn danh dữ liệu trong CRM, email marketing hoặc bản sao lưu (backup) theo quy trình."
  ],
  "checklist": [
    "Thông báo xử lý dữ liệu cá nhân (Privacy Notice) chuẩn ngôn ngữ dễ hiểu, đầy đủ thành phần luật định.",
    "Đặc tả UI/UX Cookie Banner và bộ Checkbox đồng ý tách bạch cho Web/App.",
    "Cơ chế kỹ thuật lưu Consent Log và chặn script tracking trước khi Opt-in.",
    "Quy trình SOP xử lý yêu cầu xóa/trích xuất/rút lại đồng ý trong SLA 72 giờ."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
