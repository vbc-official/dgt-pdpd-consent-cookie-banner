#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="085"
SKILL_SLUG="dgt-pdpd-consent-cookie-banner"
REPO_URL="https://github.com/vbc-official/dgt-pdpd-consent-cookie-banner.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Danh sách điểm thu thập dữ liệu" "Các form đăng ký, checkout, chatbox, form tuyển dụng, landing page và SDK theo dõi trên web/app."
  printf '  - %s: %s\n' "Danh mục Cookie & Tracker" "Phân loại Cookie thiết yếu (Essential), Phân tích (Analytics) và Tiếp thị/Quảng cáo (Marketing)."
  printf '  - %s: %s\n' "Kênh tiếp nhận yêu cầu quyền" "Email DPO, form yêu cầu trực tuyến hoặc nút Xóa tài khoản trong ứng dụng."
  printf '  - %s: %s\n' "Kiến trúc lưu trữ Consent Log" "Cách ghi nhận timestamp, IP/UserID, phiên bản chính sách và lựa chọn cụ thể của từng người dùng."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Thông báo xử lý dữ liệu cá nhân (Privacy Notice) chuẩn ngôn ngữ dễ hiểu, đầy đủ thành phần luật định."
  printf '%s\n' "2. [ ] Đặc tả UI/UX Cookie Banner và bộ Checkbox đồng ý tách bạch cho Web/App."
  printf '%s\n' "3. [ ] Cơ chế kỹ thuật lưu Consent Log và chặn script tracking trước khi Opt-in."
  printf '%s\n' "4. [ ] Quy trình SOP xử lý yêu cầu xóa/trích xuất/rút lại đồng ý trong SLA 72 giờ."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
