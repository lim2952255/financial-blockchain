# Financial Blockchain Lab

기존 금융 인프라와 허가형 블록체인을 비교하기 위한 새 프로젝트의 초기 구조입니다. 기존 Financial-Infrastructure 저장소의 코드는 복사하지 않았습니다.

## 구조

- `frontend/`: 추후 거래 흐름 시각화 화면
- `services/bank-service`: 시중은행 (설정으로 여러 은행 인스턴스 실행 가능)
- `services/broker-service`: 증권사
- `services/krx-service`: 한국거래소
- `services/ksd-service`: 한국예탁결제원
- `services/kftc-service`: 금융결제원
- `services/bok-service`: 한국은행
- `services/dashboard-service`: 화면에 필요한 기관별 정보를 모아 제공할 백엔드
- `libs/common`: 기관 경계를 넘는 최소 공통 타입용 빈 모듈

각 서비스는 독립 Spring Boot 애플리케이션입니다. 모든 서비스의 Java 패키지에는 `domain`, `service`, `controller`, `repository`, `config`, `client` 폴더만 미리 만들어 두었습니다. 대시보드 백엔드는 현재 데이터베이스를 사용하지 않습니다. 현재는 실행 뼈대만 있고 금융 거래 API, 엔티티, 스마트 계약은 아직 없습니다. Web3j 의존성은 온체인 연동을 나중에 추가할 수 있도록 설정했습니다.

## 개발 환경

Java 17 이상, Docker, Gradle Wrapper가 필요합니다. Spring Boot 4.1.1, JPA, MySQL Connector/J, Lombok, Web3j 4.12.0을 사용합니다.

```sh
cp .env.example .env
docker compose up -d mysql
./gradlew :services:bank-service:bootRun
```

다른 기관도 `:services:<기관>-service:bootRun`으로 별도 터미널에서 실행합니다. 기본 포트는 bank 8081, broker 8082, krx 8083, ksd 8084, kftc 8085, bok 8086, dashboard 8080입니다. 은행 인스턴스를 여러 개 실행할 때는 `SERVER_PORT`와 `DB_URL`을 각각 지정하세요.

개발용 MySQL 컨테이너는 서비스마다 별도 스키마를 만듭니다. 이는 논리적 분리이며 DB 서버 수준의 완전한 기관 격리는 아닙니다. DB 초기화 스크립트는 새 볼륨을 만들 때만 실행됩니다. 실제 자격 증명은 `.env`를 수정하고 저장소에 넣지 마세요.

```sh
./gradlew compileJava
```
