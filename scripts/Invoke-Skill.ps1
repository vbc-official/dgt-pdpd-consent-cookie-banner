<#
.SYNOPSIS
PowerShell runner for standalone skill repository dgt-pdpd-consent-cookie-banner.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/dgt-pdpd-consent-cookie-banner'
)

$ErrorActionPreference = 'Stop'
$SkillId = '085'
$SkillSlug = 'dgt-pdpd-consent-cookie-banner'
$RepoUrl = 'https://github.com/vbc-official/dgt-pdpd-consent-cookie-banner.git'

$RequiredInputs = @(
    @{ Field = 'Danh sách điểm thu thập dữ liệu'; Detail = 'Các form đăng ký, checkout, chatbox, form tuyển dụng, landing page và SDK theo dõi trên web/app.' },
    @{ Field = 'Danh mục Cookie & Tracker'; Detail = 'Phân loại Cookie thiết yếu (Essential), Phân tích (Analytics) và Tiếp thị/Quảng cáo (Marketing).' },
    @{ Field = 'Kênh tiếp nhận yêu cầu quyền'; Detail = 'Email DPO, form yêu cầu trực tuyến hoặc nút Xóa tài khoản trong ứng dụng.' },
    @{ Field = 'Kiến trúc lưu trữ Consent Log'; Detail = 'Cách ghi nhận timestamp, IP/UserID, phiên bản chính sách và lựa chọn cụ thể của từng người dùng.' }
)
$Checklist = @(
    'Thông báo xử lý dữ liệu cá nhân (Privacy Notice) chuẩn ngôn ngữ dễ hiểu, đầy đủ thành phần luật định.',
    'Đặc tả UI/UX Cookie Banner và bộ Checkbox đồng ý tách bạch cho Web/App.',
    'Cơ chế kỹ thuật lưu Consent Log và chặn script tracking trước khi Opt-in.',
    'Quy trình SOP xử lý yêu cầu xóa/trích xuất/rút lại đồng ý trong SLA 72 giờ.'
)

$WorkflowSteps = @(
    @{ Step = 'Kiểm toán toàn bộ điểm thu thập dữ liệu và Cookie/SDK'; Actions = @('Quét toàn bộ cookie, pixel (Meta Pixel, Google Ads, TikTok Pixel) và SDK bên thứ ba đang chạy trước khi người dùng bấm đồng ý.', 'Phân loại mục đích xử lý dữ liệu: Mục đích cốt lõi thực hiện hợp đồng vs. Mục đích tiếp thị, cá nhân hóa, chia sẻ bên thứ ba.') },
    @{ Step = 'Thiết kế Thông báo xử lý dữ liệu và Checkbox đồng ý tách bạch'; Actions = @('Hiển thị thông báo rõ: loại dữ liệu thu thập, mục đích, tổ chức xử lý, bên thứ ba liên quan và quyền của chủ thể dữ liệu.', 'Tạo các checkbox riêng biệt cho từng mục đích (đặc biệt tách riêng mục đích tiếp thị/quảng cáo và xử lý dữ liệu nhạy cảm), tuyệt đối không tích sẵn.') },
    @{ Step = 'Xây dựng Cookie Banner chuẩn pháp lý'; Actions = @('Thiết kế Cookie Banner có 3 lựa chọn rõ ràng: Chấp nhận tất cả, Từ chối tất cả (trừ cookie thiết yếu) và Tùy chỉnh chi tiết.', 'Cấu hình kỹ thuật chặn kích hoạt các script Analytics/Marketing cho đến khi người dùng chủ động bấm đồng ý.') },
    @{ Step = 'Thiết lập cơ chế lưu trữ bằng chứng đồng ý (Consent Log)'; Actions = @('Ghi log bất biến mỗi lần người dùng cấp hoặc rút lại sự đồng ý: UserID, thời gian, phiên bản Chính sách bảo mật, trạng thái từng mục đích.', 'Đảm bảo có thể trích xuất bằng chứng đồng ý trong vòng vài phút khi có tranh chấp hoặc thanh tra.') },
    @{ Step = 'Xây dựng luồng thực thi quyền rút lại đồng ý và xóa dữ liệu (SLA 72h)'; Actions = @('Cung cấp nút Rút lại đồng ý / Yêu cầu xóa dữ liệu dễ tiếp cận tương đương lúc cấp đồng ý.', 'Thiết lập quy trình tự động hoặc bán tự động xác minh chủ thể và xóa/ẩn danh dữ liệu trên cả hệ thống chính lẫn bên thứ ba trong vòng 72 giờ.') }
)
$Rules = @(
    'Quy tắc Im lặng != Đồng ý: Không có hành động tích chọn chủ động đồng nghĩa với việc KHÔNG được phép xử lý dữ liệu ngoài phạm vi miễn trừ luật định.',
    'SLA thực thi quyền: Phản hồi và thực hiện yêu cầu cung cấp, chỉnh sửa, hạn chế hoặc xóa dữ liệu trong vòng 72 giờ kể từ khi nhận yêu cầu hợp lệ.',
    'Quy tắc Cookie: Cookie thiết yếu (duy trì giỏ hàng, đăng nhập) được phép chạy mặc định; Cookie quảng cáo/phân tích chỉ chạy khi có Opt-in.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thiết kế cơ chế xin sự đồng ý tách bạch, Cookie Banner và quyền xóa dữ liệu'
            Category = 'TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
