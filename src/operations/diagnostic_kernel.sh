# shellcheck shell=bash
# 职责: 只读收集 Linux 内核与 MPTCP 证据；不以通用版本号推断厂商补丁状态。

is_valid_linux_kernel_release() {
    [[ ${#1} -le 128 && "$1" =~ ^[0-9][a-zA-Z0-9._+~-]*$ ]]
}

get_running_kernel_package() {
    local kernel_release="$1" package package_output package_version
    is_valid_linux_kernel_release "${kernel_release}" || return 1
    if command -v dpkg-query >/dev/null 2>&1; then
        # 只查询 uname -r 对应的已安装映像，不能用“最新已安装内核”冒充正在运行的内核。
        for package in "linux-image-${kernel_release}" "linux-image-unsigned-${kernel_release}"; do
            package_output="$(dpkg-query -W -f='${db:Status-Status} ${Package} ${Version}' "${package}" 2>/dev/null)" || continue
            if [[ "${package_output}" =~ ^installed[[:blank:]]+([^[:space:]]+)[[:blank:]]+([0-9][a-zA-Z0-9.+:~_-]*)$ && "${BASH_REMATCH[1]}" == "${package}" ]]; then
                package_version="${BASH_REMATCH[2]}"
                printf '%s %s\n' "${package}" "${package_version}"
                return 0
            fi
        done
    elif command -v rpm >/dev/null 2>&1; then
        package_output="$(rpm -qf --qf '%{NAME} %{VERSION}-%{RELEASE}' "/boot/vmlinuz-${kernel_release}" 2>/dev/null)" || return 1
        if [[ "${package_output}" =~ ^[a-zA-Z0-9][a-zA-Z0-9._+-]*[[:blank:]]+[0-9][a-zA-Z0-9.+:~_-]*$ ]]; then
            printf '%s\n' "${package_output}"
            return 0
        fi
    fi
    return 1
}

get_linux_mptcp_state() {
    local state_file="${HY2_MPTCP_ENABLED_FILE:-/proc/sys/net/mptcp/enabled}" state
    [[ -f "${state_file}" && -r "${state_file}" ]] || return 1
    state="$(cat -- "${state_file}" 2>/dev/null)" || return 1
    case "${state}" in
        0|1) printf '%s\n' "${state}" ;;
        *) return 1 ;;
    esac
}

get_ubuntu_kernel_patch_baseline() {
    local os_id="$1" os_version="$2" kernel_release="$3" package_info="$4"
    local abi flavor package_version
    # USN-9018-1: https://ubuntu.com/security/notices/USN-9018-1
    [[ "${os_id}" == ubuntu && "${os_version}" == 26.04 ]] || return 1
    [[ "${kernel_release}" =~ ^7\.0\.0-([0-9]+)-(generic|oracle)(-64k)?$ ]] || return 1
    abi="${BASH_REMATCH[1]}"
    flavor="${BASH_REMATCH[2]}"
    [[ "${package_info}" == "linux-image-${kernel_release} "* ]] || return 1
    package_version="${package_info#* }"
    [[ "${package_version}" =~ ^7\.0\.0-${abi}\.[0-9]+$ ]] || return 1
    case "${flavor}" in
        generic) printf '%s\n' '7.0.0-43.43' ;;
        oracle) printf '%s\n' '7.0.0-1016.18' ;;
    esac
}

# 按 Ubuntu 26.04 实际内核分支核对 2026-12-23 安全公告；不同发行版与内核分支不可混用基线。
diagnostic_check_ubuntu_kernel_update() {
    local flavor="$1" package_info="$2" notice baseline status="无法核验"
    case "${flavor}" in
        generic) notice="USN-9895-1"; baseline="7.0.0-56.56" ;;
        oracle)  notice="USN-9897-1"; baseline="7.0.0-1021.25" ;;
        *) return 0 ;;
    esac
    if [[ -n "${package_info}" ]] && command -v dpkg >/dev/null 2>&1; then
        if dpkg --compare-versions "${package_info#* }" ge "${baseline}" 2>/dev/null; then
            diagnostic_print_result "OK" "运行内核映像包达到 ${notice} 基线 ${baseline}。"
            return 0
        elif [[ $? -eq 1 ]]; then
            status="低于"
        fi
    fi
    diagnostic_print_result "WARN" "运行内核映像包${status} ${notice} 基线 ${baseline}。"
    diagnostic_add_item \
        "请核对 Ubuntu 26.04 ${flavor} 系列内核安全更新。" \
        "核对运行内核对应的正式映像包。更新系统内核后按公告重启并复查，菜单 (11) 不更新 Linux 系统内核。" \
        "uname -r；https://ubuntu.com/security/notices/${notice}"
}

diagnostic_check_kernel_security() {
    local system kernel_release os_id os_version package_info mptcp_state command_hint
    local patch_level=WARN patch_message baseline mptcp_message
    if ! system="$(uname -s 2>/dev/null)" || [[ "${system}" != Linux ]]; then
        diagnostic_print_result "WARN" "当前环境非 Linux 或系统类型未知，无法核验 CVE-2026-98432 系统内核修复状态。"
        diagnostic_add_item \
            "系统内核安全状态未知。" \
            "请在实际 Linux VPS 上核对运行内核与发行版安全公告。" \
            "uname -s && uname -r"
        return 0
    fi

    os_id="$(diagnostic_os_release_field ID)" || os_id=unknown
    os_version="$(diagnostic_os_release_field VERSION_ID)" || os_version=unknown
    if kernel_release="$(uname -r 2>/dev/null)" && is_valid_linux_kernel_release "${kernel_release}"; then
        patch_message="运行中的 Linux 内核: ${kernel_release}（${os_id} ${os_version}）。CVE-2026-98432 修复状态需按发行版公告核验。"
        package_info="$(get_running_kernel_package "${kernel_release}")" || package_info="运行内核包未知（工具缺失、容器或自编译内核等需人工核对）"
        if baseline="$(get_ubuntu_kernel_patch_baseline "${os_id}" "${os_version}" "${kernel_release}" "${package_info}")" &&
            command -v dpkg >/dev/null 2>&1; then
            if dpkg --compare-versions "${package_info#* }" ge "${baseline}" 2>/dev/null; then
                patch_level=OK
                patch_message="运行中的 Linux 内核: ${kernel_release}（${os_id} ${os_version}）。映像包达到 CVE-2026-98432 修复基线 ${baseline}（USN-9018-1，按包版本核对）。"
            elif [[ $? -eq 1 ]]; then
                patch_message="运行中的 Linux 内核: ${kernel_release}（${os_id} ${os_version}）。映像包低于 CVE-2026-98432 修复基线 ${baseline}（USN-9018-1）。"
            fi
        fi
    else
        kernel_release=""
        patch_message="运行中的 Linux 内核版本未知（${os_id} ${os_version}），无法确认 CVE-2026-98432 修复状态。"
        package_info="运行内核包未知"
    fi
    diagnostic_print_result "${patch_level}" "${patch_message}"
    printf '  对应运行内核包: %s\n' "${package_info}"
    diagnostic_log "running_kernel_package=${package_info}"

    if [[ "${os_id}" == ubuntu && "${os_version}" == 26.04 && "${kernel_release}" =~ ^7\.0\.0-[0-9]+-(generic|oracle)(-64k)?$ ]]; then
        # 复用上方运行内核与映像包的匹配结果。无法验证包身份时禁止比较。
        diagnostic_check_ubuntu_kernel_update "${BASH_REMATCH[1]}" "${baseline:+${package_info}}"
    fi

    if ! mptcp_state="$(get_linux_mptcp_state)"; then
        diagnostic_print_result "WARN" "MPTCP 状态未知（接口缺失、不可读或内容异常）；不能据此判定系统内核已修复。"
    else
        if [[ "${mptcp_state}" == 0 ]]; then
            mptcp_message="内核 MPTCP 开关: 0（已关闭）。关闭 MPTCP 仅是缓解措施，补丁由内核检查单独核验。"
        else
            mptcp_message="内核 MPTCP 开关: 1（已启用）。实际 MPTCP 监听与公网暴露需分别核对。"
        fi
        printf '  %s\n' "${mptcp_message}"
        diagnostic_log "${mptcp_message}"
    fi

    [[ "${patch_level}" == OK ]] && return 0

    command_hint="uname -r；按 ${os_id} 官方公告核对 CVE-2026-98432 与实际内核分支"
    if [[ "${os_id}" == ubuntu ]]; then
        command_hint="uname -r；Ubuntu 公告 https://ubuntu.com/security/CVE-2026-98432（generic / oracle 等分支分别核验）"
    fi
    diagnostic_add_item \
        "Linux IPv4 TCP 系统内核补丁需要人工核验。" \
        "按发行版及内核分支核对正式安全更新，安装修复后重启并复查正在运行的内核；仅已安装新包不代表补丁已生效。关闭 MPTCP 仅缓解风险，不能代替系统内核补丁。不自动启用 -proposed 源或修改防火墙；菜单 (11) 不更新 Linux 系统内核。" \
        "${command_hint}"
}
