# Sosin App Design - Workspace Structure Guide

이 문서는 Sosin 앱 생태계 (Flutter 모노레포)의 전반적인 폴더 및 아키텍처 구조를 안내하는 하이레벨 가이드입니다. 
개별 파일의 상세 내용은 다루지 않으며, 크게 실제 서비스가 모여있는 `apps/`와 공통 UI 패키지가 모여있는 `packages/`로 나뉩니다.

---

## 🏗️ Workspace Structure

```text
📦 Workspace Root (SosinAppDesign)
 ├── 📂 apps/             # 배포되는 개별 앱들이 모여있는 디렉토리 (밥한끼, Aurora, storybook 등)
 ├── 📂 packages/         # 앱 간에 공유되는 공통 라이브러리/디자인 시스템 디렉토리
 │   └── 📂 sosin_ui/     # [Flutter 디자인 시스템] 공통 UI 위젯 패턴 (Atoms, Molecules, Templates)
 └── 📂 docs/             # 프로젝트 정책, 기획 명세, 아키텍처 문서 전역 저장소
```

---

## 📖 세부 가이드 라우팅

각 주요 영역별 세부적인 개발 컨벤션과 구조적 특징은 해당 폴더에 개별 작성된 `GUIDE.md` 문서를 참고해 주시기 바랍니다.

- **`apps/` 구조 및 페이지 플로우 가이드** ➡️ [docs/apps/GUIDE.md](./apps/GUIDE.md)
  - _화면 구성 방식(`pages/`) 에 대한 추가 안내는 `docs/apps/pages/GUIDE.md` 를 참조하세요._
- **`packages/sosin_ui/` 컴포넌트 시스템 가이드** ➡️ [docs/ui/GUIDE.md](./ui/GUIDE.md)
- **제품 기획 및 기능 명세서 (`bible/`)** ➡️ [docs/bible/PRD.md](./bible/PRD.md) 및 [FUNCTION.md](./bible/FUNCTION.md)
