# Changelog

## Unreleased

## v26.12.31 - 2026-12-31

- Hysteria2 推荐版本更新至 `2.14.1`（包含 `#1723` UDP 分片崩溃修复、资源泄漏修复及官方 Go `1.27.5` 构建），`v2.14.0` 及更早版本并入分级升级提醒。
- 菜单 2 推荐 Xray-core 更新至 `26.12.22`（已包含 `#7591` Hysteria UDP 分片修复）；v2rayN 保持正式版 `7.25.6` 建议（`8.0.x` 仍为预发布版）。
- 菜单 2 / 7 与 CI 稳定版验证目标更新至 Sing-box `1.14.12`（固定官方 Linux amd64 SHA-256，保留 `1.14.0` 最低语法兼容性检查）。
- Ubuntu 26.04 菜单 8 / 9 按实际分支核对 2026-12-23 内核安全更新：`generic` / `generic-64k` 对照 `USN-9895-1`（`7.0.0-56.56`），`oracle` / `oracle-64k` 对照 `USN-9897-1`（`7.0.0-1021.25`），保留 `USN-9018-1` 检查。
- 更新 `softprops/action-gh-release` 至 `v3.1.1` 并固定完整提交 SHA。
- 增加 Xray `26.12.22` 的 `settings.vnext` / `settings.servers` 配置迁移提醒，要求升级前运行 `xray run -test`。
- 同步 Sing-box 1.14.12 的 TUN、嗅探、DNS 和 QUIC 稳定性说明、Windows TUN `#4602` 关闭状态及未在原场景复测边界，以及回归测试与独立 VPS 验收清单。

## v26.12.12 - 2026-12-12

- 菜单 8 / 9 提醒核对 Hysteria2 UDP 分片风险，菜单 2 补充 Xray-core 同类提醒。两个上游修复均待正式版交付。
- 按 Hysteria2 实际 Go 构建版本独立核对反向代理修复（1.26.12 / 1.27.5），保留原有证书检查。
- Ubuntu 26.04 generic / generic-64k 新增 USN-9766-1 运行映像包核验，保留 USN-9018-1 的分支基线。
- 菜单 2 / 7 和 CI 稳定版更新至 Sing-box 1.14.9，保留 1.14.0 最低语法检查。更新并固定 actions/checkout v7.0.1 与 softprops/action-gh-release v3.0.5 的提交 SHA。

## v26.12.8 - 2026-12-08

- 主菜单按功能重新分为“节点管理 / 服务控制 / 诊断工具 / 维护更新”四组，编号与功能不变；菜单名统一为六字左右，修正标题行多余空格。子菜单标题与主菜单名称一致并统一居中缩进。

## v26.12.1 - 2026-12-01

- 菜单 8 按 Ubuntu 26.04 generic / oracle 及各自 64k 分支核对运行内核映像包的 CVE-2026-98432 修复基线。其他分支与查询失败时提示人工核验。
- 将 Hysteria2 推荐版本提升到 `2.14.0`，按已安装版本提示对应修复，兼容带构建平台的官方 Go `Toolchain` 字段。
- 将菜单 2 / 7 的 Sing-box 推荐版本与 CI 稳定版验证目标更新到 `1.14.6`，固定官方 Linux amd64 附件摘要，同时验证 `1.14.0` 最低语法兼容性。

## v26.11.10 - 2026-11-10

- Xray 客户端建议更新到 `26.11.9`，提示 `26.10.29` 因 Linux MPTCP 风险撤版；区分 `26.10.21` 证书修复与 `26.10.31` MPTCP 缓解，明确系统内核补丁仍需独立核验。
- 菜单 8 增加 Linux 系统内核、对应运行映像包与 MPTCP 状态的只读诊断，结果随菜单 9 报告保存。CVE-2026-98432 修复状态需按发行版/内核分支核验，不因版本较新、MPTCP 关闭或接口缺失判为已修复，不自动更新系统或改写防火墙。
- 补充内核诊断失败/异常路径、CA/自签客户端安全提醒和报告集成回归测试，同步官方公告、诊断边界与独立 VPS 验收清单。

## v26.10.31 - 2026-10-31

- Sing-box 稳定版 CI 与发布验证目标更新到 `1.14.4`，固定官方 Linux amd64 附件 SHA-256，保留 `1.14.0` 最低语法兼容验证；最低兼容版本不作为安全推荐，不引入 `1.15` alpha。
- 菜单 2 / 7 同步 Sing-box `1.14.4` 稳定版建议；Xray 建议更新到 `26.10.29`，修正 `26.10.21` 已转正式版的状态，保留证书修复起点、撤版提醒与客户端单独更新说明。
- 同步客户端与测试依赖安装器的回归测试、官方证书安全来源和 Windows TUN 排障边界；上游 #4602 仍未确认解决，不自动关闭 IPv6 或调整节点配置。

## v26.10.22 - 2026-10-22

- 客户端配置在 CA / 自签模式下均显示通用安全提醒，区分 Xray 自签功能最低要求和 `26.10.21` 预发布安全修复；提示已撤回的内核版本，避免把 v2rayN 升级误当作内核修复。
- 菜单 8 新增只读证书信任诊断：记录 Hysteria2 Go 构建版本，分别核对 Go 1.26 / 1.27 分支的 CVE-2026-111943 修复；Ubuntu 按发行版核对 USN-8944-1 的 ca-certificates 包版本，缺失/未知/比较失败均告警，不自动更新软件包或绕过 TLS 校验。
- 增加证书诊断与 CA/自签提醒回归测试，保留现有证书固定参数、Hysteria2 推荐版本及 Sing-box 稳定版验证目标；同步官方公告与独立 VPS 验收说明。
- 修复一键安装器在基础依赖齐全时仍强制刷新/安装软件包，导致甲骨文云 Ubuntu 的坏安全源误阻断部署；仅安装缺失的 curl/openssl，wget 改为可选下载回退。
- APT/DNF/YUM 保留原始错误，安装后重新确认命令可用；APT 增加有限 dpkg 锁等待、非交互安装和下载重试/超时，不改写源、不删除锁、不绕过签名验证。
- 新增无特权安装器回归测试，覆盖现有依赖、缺失依赖、错误软件源、锁错误及 RPM 分支；补充 Ubuntu Ports 安全源排障与独立 VPS 验收项。

## v26.10.10 - 2026-10-10

- Hysteria2 诊断推荐版本更新到 `2.13.0`，保留 `2.9.2` 安全基线；按已安装版本区分 HTTP/UDP 旧问题和分包 QUIC 嗅探、域名 ACL、Chrome 指纹模仿更新，不自动启用 sniff/ACL 或改写节点配置。
- Sing-box 稳定版 CI 与发布验证目标更新到 `1.14.3`，固定官方 Linux amd64 附件 SHA-256，继续验证最低兼容版 `1.14.0`；补充新版边界、未审核版本拒绝及摘要失败回归断言。
- 补充 Windows TUN 高 CPU / Winsock `10055` 排障说明，明确 Teredo 相关报告尚未确认根因，不自动关闭 IPv6，也不宣称新版已修复该报告；继续保留公钥固定与 Sing-box `1.14` 模板，不引入 `1.15` alpha 依赖。

## v26.10.1 - 2026-10-01

- 自动快照先写入私有独立目录，完整校验后原子切换 `runtime.current`；复制或发布失败保留旧快照，兼容恢复旧版平铺 `.bak` / `.bak.absent`，不清理手动备份。
- 配置启用和手动恢复共用重启后的两秒服务状态检查；服务立即退出会恢复四文件，回滚后服务仍退出时不再提示回滚成功，并显示故障建议与日志。
- 公网 IP 探测增加纯 Bash IPv4/IPv6 校验、特殊用途地址筛选和有界请求；拒绝错误页面/失败请求的部分响应，本机地址回退优先选择公网候选并明确提示未确认公网可达。
- 自动快照恢复先检查四文件状态完整且互斥，拒绝损坏快照，避免未检查完就部分覆盖当前配置。
- 诊断报告改为独占随机文件、仅运行用户可读写；最新报告原子替换并正确提示导出失败。通用原子写入拒绝目录目标，避免误报成功。
- Hysteria2 推荐版本更新到 `2.12.3`，补充 HTTP 代理 10 秒断开与 Linux 端口跳跃 UDP 修复提醒；补充 v2rayN `7.25.4+` 与 Sing-box `1.14` 的兼容说明。
- Sing-box CI 同时验证最低版本 `1.14.0` 与稳定版本 `1.14.2`，固定审核过的 SHA-256；限制下载超时、Lint 权限与运行时长，并取消过期检查。
- Hysteria2 内核诊断增加安全基线分级：低于 v2.9.2 明确提示高危安全风险并要求立即更新，较新但低于推荐版本的内核继续显示兼容性与稳定性建议。
- 整理仓库职责：四文件快照迁入 Hysteria 模块，服务和备份菜单归入 panel，保留单文件安装与旧冒烟检查入口。
- 按职责拆分 Bats 测试，共用断言、临时环境、模拟命令与测试样例；增加独立 VPS 验收清单。
- 构建和发布共用有序模块清单，Shell/Bats 检查递归发现文件，发布检查覆盖工程辅助文件。
- README 保留用户入口，架构、开发测试和发布指南分离到 docs。

## v26.9.9 - 2026-09-09

- 标准化运行时边界：主菜单分离显示、分派与循环；统一交互输入，EOF 取消操作，导航状态局部化。
- 元数据改为局部解析、完整校验后发布，失败清空旧节点信息，兼容末行无换行和旧带宽默认值。
- 减少版本探测、配置写入、Sing-box 模板组合及模块构建的重复子进程；新增无网络性能对比入口。
- JSON 编码覆盖所有 Bash 可保存的控制字符，模板组合显式传播各段失败，脚本下载统一超时与重试。
- 修复多文件语法检查只检查首文件的问题；所有 CI 任务统一完整验证，新增输入中断、状态隔离、失败传播回归测试。

## v26.9.7 - 2026-09-07

- v2rayN 安全建议更新到 `7.24.9+`，提醒用户规避旧版内置下载器的中间人攻击风险。
- Sing-box 完整模板升级到 `1.14+`，远程规则集改用 `http_clients` 与 `route.default_http_client`，移除已弃用的 `download_detour`。
- Release 发布依赖更新到 `softprops/action-gh-release v3.0.3`；Linux CI 固定下载并校验 Sing-box `1.14.0`，使用真实内核检查 CA 与自签完整模板。

## v26.9.1 - 2026-09-01

- 一键安装器会自动安装或更新 Hysteria2 内核，减少首次部署步骤；后续面板和内核更新统一收纳到菜单 `(11)`。
- 节点默认端口调整为 `8443`，默认上下行带宽调整为 `50/200 Mbps`，证书模式直接回车时默认使用自签证书。
- 主菜单重新编号为 `1-11` 并统一精简名称，相关提示、README、生成版和回归测试同步更新。

## v26.8.31 - 2026-08-31

- 项目与 GitHub 仓库统一更名为 `hy2ctl`，同步更新主界面、安装器、诊断报告和客户端节点备注。
- 安装、自更新、速查与开发文档全部切换到 `LuoPoJunZi/hy2ctl`，避免继续依赖旧仓库地址。
- 保留 `hy2.sh` 发布文件和 `hy2` 快捷命令，确保现有 VPS 安装与升级方式继续兼容。

## v26.8.30 - 2026-08-30

- 引入 38 个职责清晰的模块化源码文件，通过确定性构建继续发布单文件 `hy2.sh`，现有安装和更新方式不变。
- 配置、证书、诊断、备份恢复、Sing-box 模板和客户端导出已按职责拆分，便于独立维护和回归。
- GitHub Actions 新增源码/生成版一致性检查、CA/自签配置回放、回滚验证与 Sing-box JSON 标准解析测试。

## v26.8.27 - 2026-08-27

- Hysteria2 内核诊断推荐版本更新到 v2.12.2，补充 IPv6 mimic 修复与 Stateless Reset 兼容开关说明，默认保留移动端快速重连能力。
- v2rayN 安全与 Hysteria2 兼容建议更新到 7.24.8+，继续保留 `pinSHA256`、`pcs` 与 Sing-box 公钥固定方案。
- GitHub Actions 依赖固定到审核过的完整提交 SHA，降低可移动标签带来的发布供应链风险。

## v26.8.11 - 2026-08-11

- Sing-box 自签配置新增 `certificate_public_key_sha256` 公钥固定，校验值缺失时拒绝导出，最低兼容版本调整为 Sing-box 1.13.0。
- Hysteria2 内核诊断增加版本检查，低于 v2.12.1 时提示更新，并在内核安装完成后显示实际版本。
- 更新 v2rayN 安全版本建议以及 GitHub Actions 的 checkout、Release 发布依赖。

## v26.8.3 - 2026-08-03

- 自签证书指纹缺失或读取失败时停止生成客户端分享链接，避免 v2rayN/Xray 退回使用已移除的 `allowInsecure` 路径。

## v26.7.31 - 2026-07-31

- Hysteria2 自签分享链接移除 `allowInsecure`，同时输出原生客户端使用的 `pinSHA256` 与 v2rayN/Xray 使用的 `pcs` 证书指纹参数。
- 强化配置变更、手动备份与恢复流程，完整处理配置、元数据、证书和私钥，并在失败时自动回滚。
- Hysteria2 内核安装与面板更新改为先下载、校验 Bash 语法，再执行或覆盖目标文件。
- 新增仓库文本规范检查，扩展 GitHub Actions、Smoke E2E、Bats 与交互配置回放测试。

## v26.7.15 - 2026-07-15

- README 删除 `hy2.evzzz.com` 域名安装方式，仅保留 GitHub 官方仓库的 `install.sh` 一键安装命令。

## v26.7.14 - 2026-07-14

- Hysteria2 分享链接按官方 URI 规范使用 `insecure=1/0`，并补充 v2rayN 兼容参数。
- 自签节点自动导出证书 SHA-256 指纹与 `pinSHA256`，v2rayN 使用 Xray 时可转换为 `pinnedPeerCertSha256`。
- 新生成的自签证书增加 SAN、`CA:FALSE` 和 serverAuth 扩展，现有证书不会因面板更新自动重签。
- 原生 Hysteria2 YAML 同步加入证书指纹，并补充链接、指纹、证书兼容性回归测试。
- 版本号切换为 `v年.月.日` 格式；本版本作为预发布版本供实际 VPS、v2rayN 和 Xray 联调验证。

## v1.4.6 - 2026-06-21

- 根据 v2rayN 7.22.7 的 allowInsecure 变更提醒，增加自签模式导出时的 v2rayN / Xray 风险提示。
- README 补充 v2rayN 自签模式建议：长期优先使用 CA 域名证书，自签模式优先使用 Sing-box 完整模板。
- 补充回归测试，确保 v2rayN 自签风险提示持续输出。

## v1.4.5 - 2026-06-10

- 修复 Sing-box Android 启动时报 `dns/udp[local]: detour to an empty direct outbound makes no sense` 的问题。
- 移除完整模板中本地 DNS server 的 `detour: direct` 写法。
- 远程 DNS 和远程规则集下载改为走 `proxy`，并设置 `route.default_domain_resolver`，降低安卓端 DNS 解析失败风险。
- 补充回归测试，防止完整模板再次把本地 DNS detour 到 direct outbound。

## v1.4.4 - 2026-06-06

- 更新菜单 `(8)` Sing-box 完整模板，兼容 sing-box 1.12+ / 1.14+ 新配置格式。
- 移除完整模板中的旧 `geosite`、`geoip`、`inet4_address` 和 DNS outbound 写法，改用 `rule_set` 与 route action。
- 补充回归测试，防止完整模板重新出现已移除的旧字段。

## v1.4.3 - 2026-06-05

- 重新发布恢复后的单文件主线，避免用户继续下载到已撤销 PR #2 的发布产物。
- 面板自更新增加旧脚本备份、下载版本校验和写入失败恢复。
- 发布流程增加产物校验，阻止本地记忆文件、临时检查目录和已撤销模块化文件进入 Release 包。

## v1.4.2 - 2026-05-28

- 主菜单新增 `(12) 更新管理面板脚本`，可直接更新 `/usr/local/bin/hy2`。
- 常用指令速查补充面板脚本更新命令，避免和 Hysteria2 内核更新混淆。
- 同步 README 菜单预览和菜单一致性检查到 `[0-12]`。

## v1.4.1 - 2026-05-24

- 发布页标题改为纯版本号，不再追加旧项目名前缀。
- 发布说明改为从当前版本的 `CHANGELOG.md` 小节生成，只展示“主要变化”。
- 发布前验证保持分阶段执行，便于快速定位 Actions 失败环节。
- 修复菜单同步检查中横线分隔符被 `grep` 误解析为选项的问题。

## v1.4.0 - 2026-04-20

- Added `bats` unit tests under `tests/unit` for core helper behavior.
- Extended `scripts/verify.sh` to run `bats tests/unit`.
- Upgraded CI lint workflow to verify on both Ubuntu and Debian container environments.
- Synced release verification dependencies with new bats-based test suite.
- Added interactive config flow replay test (`tests/e2e/config-flow.sh`) and wired it into `verify`.
- Enhanced diagnostics output with severity summary (`FAIL/WARN/建议项`) for faster triage.
- Moved release verification before release-skipping logic so Auto Release reflects script health even when no new tag is published.
- Included self-signed certificate files in automatic rollback backups.
- Hardened manual restore to stop on missing or failed critical config restoration.
- Added `.gitattributes` to keep scripts and workflows on LF line endings.

## v1.3.0 - 2026-04-05

- Added non-privileged smoke E2E checks and wired them into `verify`, lint, and release workflows.
- Added a library-only entry mode (`HY2_LIB_ONLY=1`) to make `hy2.sh` testable without entering the interactive menu.
- Hardened config/meta writes with atomic file replacement and explicit write-failure handling.
- Improved startup failure diagnosis with categorized hints (permission denied, port in use, ACME failure, parse error).
- Upgraded one-click diagnostics output to structured `结论 + 建议 + 命令` format with de-duplication.

## v1.2.1 - 2026-04-04

- Fixed Linux permission issue where `hysteria-server` could not read `/etc/hysteria/config.yaml`.
- Applied dynamic permission strategy based on real systemd service user.
- Added safer rollback behavior and better startup failure diagnostics.
- Synced menu consistency checks with the latest plain-text menu labels.

## v1.2.0 - 2026-04-04

- Added one-click environment diagnostics and report export/review.
- Added manual backup and restore menu.
- Added full Sing-box profile template output.
- Added self-signed SNI preset domain options.
- Standardized script structure, installer checks, and release quality gates.
