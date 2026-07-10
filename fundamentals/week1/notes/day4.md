# Day 4 - D Flip-Flop & Parameterized Register

- 오늘 구현한 기능: D Flip-Flop, WIDTH 파라미터화된 N비트 레지스터
- 왜 그렇게 설계했는지: 조합논리와 달리 posedge clk에서만 값을 저장해야
  하므로 always 블록 + non-blocking(<=) 사용. reset은 동기식으로 구현.
- 막힌 점: (실제로 막혔던 부분 적기 — 예: reg/wire 헷갈림, 파형에서
  d와 q 타이밍 차이가 안 보였던 문제 등)
- 내일 개선점: (예: 비동기 리셋과 동기 리셋 차이 알아보기, FIFO 논문 읽기 시작)