## Day 2 - 2026.07.05

- 오늘 구현한 기능: Mux 2:1 설계 및 testbench 검증 완료
- 왜 그렇게 설계했는지: assign 문으로 조합논리 표현. sel 값에 따라 a 또는 b를 출력으로 선택하는 가장 기본적인 조합회로 구조
- 검증 결과: 파형으로 sel=0일 때 y=a, sel=1일 때 y=b로 정확히 동작하는 것 확인
- 막혔던 점: Vivado 라이선스 문제(WebPACK→Basic 라이선스 체계 변경, OneDrive/한글 경로 인식 문제)로 환경 세팅에 예상보다 시간 많이 소요됨
- 내일 개선할 점: Decoder, Priority Encoder 작성 예정
