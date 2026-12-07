# estack 사용 가이드

estack 스킬은 Codex CLI용으로 만들어졌습니다. 같은 SKILL.md 형식이라 Claude Code에서도 쓸 수 있습니다.

## 1. 설치

설치 방법은 [README의 설치 절](../README.md#1-설치-maclinux)을 따르세요. 같은 이름의 기존 스킬은 덮어쓰지 않습니다. 심볼릭 링크로 설치(방법 A)하면 `git pull`만으로 업데이트됩니다.

Claude Code에서 쓰려면 설치 경로를 `~/.agents/skills/` 대신 `~/.claude/skills/`로 바꾸면 됩니다. 이때 두 가지가 다릅니다.

- **호출 방식:** `$x-how` 대신 `/x-how`로 부릅니다.
- **자동 호출:** Claude Code는 `agents/openai.yaml`을 읽지 않습니다. 그래서 명시적으로 부르지 않아도 스킬 설명이 맞으면 자동으로 호출될 수 있습니다.

### Claude Code에서 명시적 호출만 허용하기

Claude Code에서도 Codex처럼 직접 부를 때만 동작하게 하려면, 설치된 각 SKILL.md의 front matter에 `disable-model-invocation: true`를 추가하세요.

저장소 원본에는 이 줄을 넣지 않았습니다. Codex가 모르는 front matter 키를 어떻게 처리하는지 문서화되어 있지 않고, Agent Skills 표준 검증기(claude.ai 업로드 등)는 모르는 키를 거부하기 때문입니다.

이 줄은 **복사 설치(방법 B)** 에만 추가하세요. 심볼릭 링크 설치에 추가하면 클론한 저장소의 파일이 바뀌어 `git pull`에서 충돌이 날 수 있습니다. 아래 명령은 심볼릭 링크로 설치된 스킬은 건너뜁니다.

```bash
for f in "$HOME"/.claude/skills/x-*/SKILL.md; do
  [ -L "$(dirname "$f")" ] && { echo "SKIP (symlink): $f"; continue; }
  grep -q '^disable-model-invocation:' "$f" ||
    perl -0pi -e 's/\A---\n/---\ndisable-model-invocation: true\n/' "$f"
done
```

업데이트하면서 다시 복사하면 이 줄이 사라지므로, 업데이트 후 다시 실행하세요.

## 2. 기본 호출

```
$x-<스킬> <요청 내용>
```

새 세션에서 `$`만 입력하면 설치된 스킬 목록이 나옵니다. 요청은 한국어로 써도 되고, 한국어로 물으면 한국어로 답합니다.

## 3. 상황별 예시

### 이해하기: 처음 보는 시스템이나 저장소

```
$x-architecture 이 저장소의 Hive 관련 컴포넌트(HMS, HS2, YARN, HDFS) 구조를 정리해줘
$x-how HiveServer2에서 쿼리가 compile → Tez DAG → 결과 반환되는 경로를 설명해줘
$x-why 우리 클러스터가 doAs=false로 설정된 이유를 Git 기록으로 찾아줘
$x-learn YARN Capacity Scheduler를 2주 동안 실습 중심으로 배우고 싶어
```

### 장애 대응

```
$x-troubleshoot YARN 앱이 30분째 ACCEPTED 상태야. 큐는 root.etl
$x-troubleshoot HS2 접속이 간헐적으로 끊긴다. LB 뒤에 2대, Kerberos 인증
$x-investigate HMS 응답이 느려진 원인을 로그와 메트릭으로 좁혀줘 (지난 화요일 14~16시)
```

가장 안전한 다음 조치와 다음에 확인할 것 하나가 먼저 나옵니다. 재시작 같은 조치는 실행하지 않고 제안만 합니다.

### 변경 전 검토

```
$x-impact-analysis root.etl 큐 capacity를 40%에서 25%로 줄이는 영향 분석
$x-review 이 capacity-scheduler.xml diff를 리뷰해줘
$x-validate 큐 변경 후 정상인지 증명할 테스트를 설계해줘. 실행은 하지 마
```

`x-impact-analysis`는 `GO`, `GO-WITH-CONDITIONS`, `NO-GO`, `INSUFFICIENT-EVIDENCE` 중 하나로 판정합니다. `x-validate`는 실행하지 않은 테스트를 `NOT RUN`으로 표시합니다.

### 구축과 전환

```
$x-grill-me Hive 2 → 3 업그레이드 계획을 검증해줘
$x-migrate HMS를 MySQL 5.7에서 PostgreSQL로 옮기는 계획 세워줘
$x-build 이 Ansible role로 HS2 2대 + ZooKeeper discovery 구성을 구현해줘
$x-runbook HS2 무중단 재시작(드레인 포함) 절차서 작성
```

`x-build`는 "구현해줘"라고 요청한 경우에만 그 범위 안의 로컬 파일을 수정합니다. 배포는 하지 않습니다.

### 요청 정리 (대화형)

```
$x-in-your-own-words 내가 원하는 걸 네 말로 정리해줘: HMS 성능 개선 분석만, 수정은 안 함
```

내 요청을 다시 설명하고 확인을 기다립니다. `x-grill-me`도 한 번에 질문 하나만 하고 답을 기다립니다.

## 4. 스킬을 이어서 쓰는 흐름

| 상황 | 순서 |
|---|---|
| 장애 | `x-troubleshoot` → `x-investigate` → `x-validate` → `x-runbook` |
| 설정 변경 | `x-impact-analysis` → `x-review` → `x-validate` |
| 업그레이드/전환 | `x-grill-me` → `x-migrate` → `x-impact-analysis` → `x-validate` → `x-runbook` |
| 학습 | `x-architecture` → `x-how` → `x-why` → `x-learn` |

각 단계는 직접 호출해야 하며, 자동으로 다음 스킬로 넘어가지 않습니다.

## 5. 더 좋은 결과를 얻는 팁

- **환경 정보를 함께 주세요.** 버전(Hive 3.1, Hadoop 3.3 등), 배포판, 대상 큐나 서버를 알려주면 `Unknown` 판정이 줄어듭니다.
- **범위를 명시하세요.** "수정하지 마", "로컬 파일만"처럼 적으면 그대로 따릅니다.
- **로그와 출력은 붙여넣으세요.** 스킬은 기본적으로 운영 서버에 직접 명령을 실행하지 않습니다. 확인 명령을 제안하면 직접 실행해 결과를 붙여넣거나, 도구 접근이 있는 환경이라면 실행을 승인하면 됩니다. 민감한 값은 가리고 붙여넣으세요.
- **읽기 전용 조회는 한 번만 승인하면 됩니다.** 예를 들어 `yarn queue -status root.etl` 실행을 승인하면, 같은 대상에 대한 읽기 전용 조회는 세션 동안 다시 묻지 않습니다. 다른 대상, 범위가 넓은 조회, 상태를 바꾸는 명령은 다시 묻습니다. 승인은 언제든 취소할 수 있습니다.
- **외부 검색 전에는 확인을 받습니다.** 에러 메시지를 웹에서 찾아보는 게 도움이 될 때는, 호스트명이나 경로 같은 내부 정보를 지운 검색어를 먼저 보여 주고 승인을 받도록 지시되어 있습니다. 스킬은 지침일 뿐 보안 장치가 아니므로, 외부 전송 차단은 사내 정책과 도구 설정으로도 관리하세요.
- **답변의 증거 등급을 확인하세요.** 중요한 결정은 `Observed` 근거로 하세요.

  | 등급 | 의미 | 예 |
  |---|---|---|
  | `Observed` | 이번 작업에서 실제 런타임 출력, 로그, 메트릭을 확인함 | `yarn queue -status` 결과, 붙여넣은 로그 |
  | `Declared` | 저장소나 설정 파일에 적힌 의도된 상태. 실제 적용 여부는 미확인 | `capacity-scheduler.xml` 값, Ansible 변수 |
  | `Documented` | 사내 문서, ADR, 티켓, 커밋 메시지 | 운영 위키, PR 설명 |
  | `Upstream` | 버전이 맞는 공식 문서나 소스 | Hadoop 3.3 공식 문서 |
  | `Inference` | 위 근거로부터 추론한 것 | "큐 한도 때문으로 보임" |
  | `Unknown` | 확인할 근거가 없음 | 당시 의사결정 동기 |

  `Declared`는 설정 파일에 그렇게 적혀 있다는 뜻일 뿐, 실제로 그 값으로 돌고 있다는 증거는 아닙니다.
