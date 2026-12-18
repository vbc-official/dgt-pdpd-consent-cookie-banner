#!/usr/bin/env python3
"""Python runner and input validator for dgt-pdpd-consent-cookie-banner."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
