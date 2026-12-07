# estack v1.0 — Engineering Stack

Infrastructure · SRE · Platform · Data Engineering · Distributed Systems

기술에 종속되지 않는 15개 Codex 스킬입니다. Hadoop 전용 v2에서 범용 방법론을 분리하고 architecture, investigate, review, impact-analysis, runbook, learn을 추가한 독립 설계입니다. pstack의 원본 복제나 공식 OpenAI 제품은 아닙니다.

## 1. 설치 (Mac/Linux)

회사에서 허용한 AI 및 파일 반입 정책을 먼저 확인하세요. 이 패키지는 Markdown과 YAML만 포함하며 설치 스크립트, 네트워크 의존성, MCP 요구사항은 없습니다.

```bash
git clone https://github.com/reiott/estack.git
cd estack
```

**방법 A: 심볼릭 링크 (권장).** 스킬 폴더를 클론한 저장소에 연결합니다. 이후 클론한 폴더에서 `git pull`만 하면 업데이트됩니다. 클론한 폴더를 옮기거나 지우면 스킬도 동작하지 않습니다.

```bash
mkdir -p "$HOME/.agents/skills"
for src in "$PWD"/skills/*; do
  [ -f "$src/SKILL.md" ] || continue
  name="${src##*/}"
  dest="$HOME/.agents/skills/$name"
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    printf 'SKIP (existing): %s\n' "$name"
  else
    ln -s "$src" "$dest" && printf 'Linked: %s\n' "$name"
  fi
done
```

**방법 B: 복사.** 클론한 폴더와 무관하게 동작하도록 파일을 복사합니다. 방법 A의 루프에서 `ln -s "$src" "$dest" && printf 'Linked: %s\n' "$name"` 줄을 `cp -R "$src" "$dest" && printf 'Installed: %s\n' "$name"`으로 바꿔 실행하세요.

업데이트: 방법 A는 `git pull`이면 끝납니다. 방법 B는 `git pull` 후 설치된 `$HOME/.agents/skills/x-*` 폴더를 지우고 다시 설치해야 합니다. 설치 루프는 이미 있는 스킬을 건너뛰므로, 지우지 않고 다시 실행하면 이전 버전이 그대로 남습니다. 방법 B에서 A로 바꿀 때도 기존 복사본을 먼저 지우세요.

모든 스킬 이름에 `x-` 접두사를 붙여 `build`, `review` 같은 일반적인 이름이나 이전 Hadoop 패키지의 `grill-me`, `in-your-own-words`와 충돌하지 않도록 했습니다. 동일 이름의 기존 스킬은 변경하지 않습니다. 이름을 바꾸려면 디렉터리 및 SKILL.md front matter의 name, 호출 예시를 함께 변경하세요. 기존 `hadoop-*` 스킬은 병존 가능합니다.

프로젝트 전용 설치: 위 루프의 목적지 경로를 `<project>/.agents/skills/`로 변경하고 해당 디렉터리를 먼저 생성합니다. 회사 Git 저장소에 스킬을 추가하거나 커밋하기 전에 팀 정책을 확인하세요. Codex CLI가 원격 서버에서 실행되면 그 서버의 사용자 홈이 기준입니다. Mac CLI에서 회사 Gateway를 사용한다면 일반적으로 Mac 사용자 홈이 기준이지만 사내 정책과 설정이 우선합니다.

새 Codex 세션을 열고 `$`를 입력하여 스킬을 선택하거나 `$x-how`처럼 명시적으로 호출합니다. `/skills` 명령이 지원되는 CLI 버전에서는 목록도 확인할 수 있습니다. 설치 검증:

```bash
find "$HOME/.agents/skills" -name SKILL.md -print
codex --version
```

공식 경로와 스킬 형식 참고: https://learn.chatgpt.com/docs/build-skills ; https://developers.openai.com/api/reference/cli ; https://developers.openai.com/plugins/build/skills

## 2. 스킬 목록 및 호출 예시

상황별 사용 예시와 팁은 [docs/usage.md](docs/usage.md)를 참고하세요.

| Skill | 역할 | 예시 |
|---|---|---|
| x-how | 동작 원리 | `$x-how HDFS Router의 요청 경로를 분석해줘` |
| x-why | 설계 배경 | `$x-why 이 Ansible role의 설계 이유를 Git 기록으로 조사해줘` |
| x-learn | 체계적인 학습 | `$x-learn YARN 운영을 실습 중심으로 학습하고 싶어` |
| x-architecture | 시스템 구조 | `$x-architecture 이 저장소의 컴포넌트와 의존 관계를 정리해줘` |
| x-investigate | 증거 기반 조사 | `$x-investigate JVM heap 설정이 어디서 생성되는지 추적해줘` |
| x-impact-analysis | 변경 영향 | `$x-impact-analysis YARN queue 용량 변경 영향 분석` |
| x-grill-me | 설계 검토 질문 | `$x-grill-me 무중단 마이그레이션 계획을 검토해줘` |
| x-in-your-own-words | 의도 확인 | `$x-in-your-own-words 내 요청을 네 말로 다시 설명해줘` |
| x-review | 코드/설정 리뷰 | `$x-review 이 Ansible diff의 운영 위험을 확인해줘` |
| x-build | 구축 및 자동화 | `$x-build 클러스터 구축 플랜과 검증을 작성해줘` |
| x-migrate | 전환 계획 | `$x-migrate Cloudera에서 OSS Hadoop으로 전환 계획` |
| x-validate | 검증 | `$x-validate 구축 성공을 증명할 테스트를 설계해줘` |
| x-troubleshoot | 장애 대응 | `$x-troubleshoot Spark job 실패 원인 가설을 세워줘` |
| x-performance | 성능 분석 | `$x-performance Spark shuffle 병목을 조사할 계획` |
| x-runbook | 운영 절차서 | `$x-runbook HA 서비스 점검 및 재시작 절차 초안` |

## 3. 기술별 레퍼런스

`domain-references/`가 유지보수용 원본입니다. 개별 스킬 설치 시 다른 스킬에 의존하지 않도록 13개 기술 스킬 각각에 같은 레퍼런스를 복사해 두었습니다. 필요한 파일만 읽도록 SKILL.md에서 안내합니다. 의도 확인 및 질의 중심 스킬 2개에는 기술 레퍼런스가 필요하지 않습니다. 원본을 수정한 뒤 `scripts/sync.sh`로 복사본을 갱신하고, `scripts/sync.sh --check`로 복사본 일치와 스킬 이름(front matter `name` = 폴더명)을 검증하세요.

- distributed-systems: quorum, replication, failure domains, SLO
- hadoop: HDFS, YARN, RBF, HA, config, validation
- yarn: RM/NM, Capacity/Fair scheduler, queues, container sizing, ACCEPTED 진단
- hive-metastore: HMS 구조, metastore DB, ACID/compaction, 스키마 업그레이드
- hiveserver2: 인증/doAs, 쿼리 경로, Tez, HA/드레인
- spark-sql: Spark, Hive, Trino, SQL gateway, correctness
- kafka: broker/partition/ISR, KRaft, 내구성 설정, consumer lag·rebalance, 파티션 변경 위험
- rdbms: PostgreSQL/MySQL 구조, vacuum/purge, 락·복제 지연, 온라인 DDL, 업그레이드·엔진 전환
- linux-network-jvm: OS resource, systemd, network, GC
- ansible: inventory, role, templates, handlers, idempotence, tests
- terraform-cloud: providers, state, plan, AWS, cloud safety
- kubernetes-docker: controllers, scheduling, containers, rollout
- observability-data: metrics/logs/traces, data correctness, experiments

자료는 버전별 공식 문서를 대체하지 않는 분석 체크리스트입니다. 로컬 시스템 동작은 코드/설정/실측으로 검증해야 합니다.

## 4. 권장 워크플로

- 학습: `$x-architecture` → `$x-how` → `$x-why` → `$x-learn`
- 구축: `$x-in-your-own-words` → `$x-grill-me` → `$x-build` → `$x-review` → `$x-validate`
- 장애: `$x-troubleshoot` → 필요 시 `$x-investigate` → `$x-validate` → `$x-runbook`
- 성능: `$x-performance` → `$x-impact-analysis` → 승인된 실험 → `$x-validate`
- 전환: `$x-grill-me` → `$x-migrate` → `$x-impact-analysis` → `$x-review` → `$x-validate` → `$x-runbook`

각 단계는 사용자 또는 에이전트가 명시적으로 호출합니다. 화살표는 추천 순서이지 자동 실행 체인이나 권한 부여가 아닙니다. `x-grill-me`, `x-in-your-own-words`는 사용자 답변을 기다리는 인터랙티브 스킬입니다.

## 5. 공통 정책과 한계

모든 스킬의 `agents/openai.yaml`에는 `allow_implicit_invocation: false`를 설정했습니다. 명시적 호출을 기본으로 하며 자동 선택을 원한다면 개별 설정을 true로 변경할 수 있습니다(지원 CLI 버전 기준).

영문 지침, 사용자 언어로 응답(한국어 요청에는 한국어)하도록 설계했습니다. `Observed / Declared / Documented / Upstream / Inference / Unknown`을 구분합니다. 특히 설정 파일에 적힌 값(`Declared`)과 실제 런타임에서 확인한 값(`Observed`)을 구분합니다. 운영 서버 명령, 변경, 비싼 조회, 외부 전송, 민감 데이터 접근은 기본적으로 허용하지 않으며 승인과 접근 정책이 우선합니다. 범위가 정해진 읽기 전용 조회는 한 번 승인하면 같은 범위 안에서 세션 동안 유지되고, 새 대상이나 상태를 바꾸는 작업은 다시 승인을 받습니다. 외부 전송은 지금 대화 밖으로 내부 내용을 보내는 것(웹 검색, 외부 API, 붙여넣기 사이트 등)을 뜻합니다. 스킬은 모델에 전달되는 지침일 뿐 sandbox, ACL 또는 회사 Gateway의 보안 기능을 대체하거나 강제하지 않습니다.

테스트 계획은 `TESTS.md`를 참고하세요. 정적 검증은 `scripts/sync.sh --check`(레퍼런스 복사본 일치, 스킬 이름)뿐입니다. 실제 Codex 모델의 행동 테스트와 사내 Gateway 호환성은 이 패키지의 제작 환경에서 검증하지 않았습니다.
