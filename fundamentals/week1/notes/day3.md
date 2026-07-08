## Day 3 - 2026.07.06

- 오늘 구현한 기능: 2:4 Decoder, 4:2 Priority Encoder 설계 및 검증 완료
- 왜 그렇게 설계했는지: Decoder는 case문으로 원핫(one-hot) 출력 구현, Priority Encoder는 casez의 don't-care 비트(?)를 활용해 최상위 비트 우선순위 로직 구현
- 검증 결과: Decoder 4가지 sel 값 모두 정상 동작, en=0일 때 출력 비활성화 확인. Priority Encoder는 여러 비트가 동시에 1이어도 최상위 비트만 선택되는 우선순위 동작을 파형으로 확인 (in=0110→pos=2, in=1111→pos=3)
- 내일 개선할 점: D Flip-Flop, Register 작성 예정 (순차논리 첫 도전)

### 오늘 공부한 개념
- Decoder/Priority Encoder의 실제 활용 사례 (메모리 주소 디코딩, 인터럽트 컨트롤러)
- casez 문의 don't-care(?) 비트 활용법